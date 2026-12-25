package io.github.ccch1mneyyy.dsh_app.runtime

import android.Manifest
import android.app.Activity
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.PowerManager
import android.provider.Settings
import io.github.ccch1mneyyy.dsh_app.MainActivity
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.PluginRegistry

/**
 * Flutter bridge for the phone's background keep-alive on channel "dsh/runtime": battery
 * exemption, the optional native protection switches and the maker's own settings pages.
 * The local PRoot runtime that used to share this channel is gone; only these calls remain.
 */
class RuntimePlugin :
    FlutterPlugin,
    ActivityAware,
    MethodChannel.MethodCallHandler,
    PluginRegistry.RequestPermissionsResultListener {

    private lateinit var methods: MethodChannel
    private lateinit var appContext: Context
    private var activity: ActivityPluginBinding? = null
    private var pendingLocationResult: (() -> Unit)? = null
    private var remoteCoarseRequested = false
    private val protection get() = AndroidBackgroundProtection.get(appContext)

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        appContext = binding.applicationContext
        methods = MethodChannel(binding.binaryMessenger, "dsh/runtime").also { it.setMethodCallHandler(this) }
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        if (::methods.isInitialized) methods.setMethodCallHandler(null)
    }

    // ActivityAware

    override fun onAttachedToActivity(binding: ActivityPluginBinding) {
        activity = binding
        binding.addRequestPermissionsResultListener(this)
    }

    override fun onDetachedFromActivityForConfigChanges() = onDetachedFromActivity()

    override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) = onAttachedToActivity(binding)

    override fun onDetachedFromActivity() {
        activity?.removeRequestPermissionsResultListener(this)
        activity = null
        finishLocationRequest()
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "batteryExempt" -> {
                val pm = appContext.getSystemService(Context.POWER_SERVICE) as PowerManager
                result.success(pm.isIgnoringBatteryOptimizations(appContext.packageName))
            }
            "requestBatteryExempt" -> result.success(requestBatteryExempt())
            "backgroundProtection" -> result.success(protection.status())
            "setBackgroundProtection" -> setBackgroundProtection(call, result)
            "openBackgroundProtectionSettings" -> result.success(openBackgroundProtectionSettings())
            "backgroundSettings" -> result.success(
                mapOf(
                    "vendor" to VendorSettings.vendorOf(Build.MANUFACTURER, Build.BRAND),
                    "label" to appContext.applicationInfo.loadLabel(appContext.packageManager).toString(),
                ),
            )
            "openBackgroundSettings" -> result.success(openVendorSettings(VendorSettings.Switch.BACKGROUND))
            "openVendorSettings" -> result.success(
                openVendorSettings(VendorSettings.Switch.parse(call.argument<String>("switch")) ?: VendorSettings.Switch.BACKGROUND),
            )
            "networkMetered" -> result.success(networkMetered())
            else -> result.notImplemented()
        }
    }

    /** The system's "ignore battery optimizations" dialog, else the closest settings page that opens. */
    private fun requestBatteryExempt(): Boolean {
        val packageUri = Uri.parse("package:${appContext.packageName}")
        val host = activity?.activity
        for (intent in listOf(
            Intent(Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS, packageUri),
            Intent(Settings.ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS),
            Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, packageUri),
        )) {
            val started = runCatching {
                if (host != null) host.startActivity(intent)
                else appContext.startActivity(intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
            }.isSuccess
            if (started) return true
        }
        return false
    }

    /**
     * The vendor's own page for [switch] when one resolves, else this app's system details page:
     * "vendor", "details", or null when neither opened.
     */
    private fun openVendorSettings(switch: VendorSettings.Switch): String? {
        val pm = appContext.packageManager
        val packageName = appContext.packageName
        val host = activity?.activity
        fun launch(intent: Intent): Boolean = runCatching {
            if (host != null) host.startActivity(intent)
            else appContext.startActivity(intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
        }.isSuccess
        val vendor = VendorSettings.vendorOf(Build.MANUFACTURER, Build.BRAND)
        for (page in VendorSettings.pages(vendor, switch)) {
            val cls = page.cls
            val intent = if (cls != null) {
                Intent().setComponent(ComponentName(page.pkg, cls))
            } else {
                Intent(page.action ?: continue).setPackage(page.pkg)
            }
            page.packageExtra?.let { intent.putExtra(it, packageName) }
            page.labelExtra?.let { intent.putExtra(it, appContext.applicationInfo.loadLabel(pm).toString()) }
            val info = runCatching { intent.resolveActivityInfo(pm, 0) }.getOrNull()
            if (info?.exported != true) continue
            if (cls == null) intent.setClassName(info.packageName, info.name)
            if (launch(intent)) return "vendor"
        }
        val details = Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.parse("package:$packageName"))
        return if (launch(details)) "details" else null
    }

    /** Whether the active network is metered (mobile data, a metered hotspot); null when unknown. */
    private fun networkMetered(): Boolean? = runCatching {
        val cm = appContext.getSystemService(Context.CONNECTIVITY_SERVICE) as android.net.ConnectivityManager
        if (cm.activeNetwork == null) null else cm.isActiveNetworkMetered
    }.getOrNull()

    private fun setBackgroundProtection(call: MethodCall, result: MethodChannel.Result) {
        val locationEnabled = call.argument<Boolean>("locationEnabled")
        protection.setEnabled(call.argument<Boolean>("audioEnabled"), locationEnabled)
        val host = activity?.activity
        if (locationEnabled != true || protection.hasCoarseLocation() || host == null) {
            result.success(protection.status())
            return
        }
        requestCoarseLocation(host, { result.success(protection.status()) }, { result.error(it, null, null) })
    }

    /** Called by a foreground settings action, never by a preference update or a service. */
    internal fun requestRemoteLocation(result: MethodChannel.Result) {
        val host = activity?.activity ?: return result.success(false)
        if (!MainActivity.inForeground || pendingLocationResult != null) return result.success(false)

        fun isReady() = protection.hasBackgroundLocation() && protection.locationEnabledInSystem
        val hasCoarse = protection.hasCoarseLocation()
        val hasBackground = protection.hasBackgroundLocation()
        if (isReady()) return result.success(true)
        if (hasCoarse || remoteCoarseRequested && !host.shouldShowRequestPermissionRationale(Manifest.permission.ACCESS_COARSE_LOCATION)) {
            // Launching settings does not mean permission has already been granted.
            openLocationSettings(host, locationDisabled = hasBackground)
            return result.success(false)
        }
        requestCoarseLocation(host, {
            remoteCoarseRequested = true
            result.success(isReady())
        }, { result.success(false) })
    }

    private fun requestCoarseLocation(host: Activity, onFinished: () -> Unit, onError: (String) -> Unit) {
        // With target 28, the system may offer background access as part of the coarse request.
        // Otherwise the user can grant it separately in the app's system settings.
        if (pendingLocationResult != null) return onError("location_request_pending")
        pendingLocationResult = onFinished
        try {
            host.requestPermissions(arrayOf(Manifest.permission.ACCESS_COARSE_LOCATION), LOCATION_REQUEST)
        } catch (_: RuntimeException) {
            pendingLocationResult = null
            onError("location_request_failed")
        }
    }

    private fun finishLocationRequest() {
        val pending = pendingLocationResult ?: return
        pendingLocationResult = null
        protection.refresh()
        pending()
    }

    private fun openBackgroundProtectionSettings(): Boolean {
        val host = activity?.activity ?: return false
        return openLocationSettings(host, protection.status()["error"] == AndroidBackgroundProtection.LOCATION_DISABLED)
    }

    private fun openLocationSettings(host: Activity, locationDisabled: Boolean): Boolean {
        val intent = if (locationDisabled) {
            Intent(Settings.ACTION_LOCATION_SOURCE_SETTINGS)
        } else Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.parse("package:${appContext.packageName}"))
        return runCatching { host.startActivity(intent) }.isSuccess
    }

    override fun onRequestPermissionsResult(requestCode: Int, permissions: Array<out String>, grantResults: IntArray): Boolean {
        if (requestCode != LOCATION_REQUEST) return false
        finishLocationRequest()
        return true
    }

    companion object {
        private const val LOCATION_REQUEST = 0x5d9
    }
}
