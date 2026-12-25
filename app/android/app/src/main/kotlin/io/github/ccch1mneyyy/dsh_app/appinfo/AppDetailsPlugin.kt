package io.github.ccch1mneyyy.dsh_app.appinfo

import android.content.Context
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.github.ccch1mneyyy.dsh_app.update.ApkInstaller

/** Installed app version facts for the update notice path. */
class AppDetailsPlugin : FlutterPlugin, MethodChannel.MethodCallHandler {

    private var methods: MethodChannel? = null
    private lateinit var context: Context

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        context = binding.applicationContext
        methods = MethodChannel(binding.binaryMessenger, CHANNEL).also { it.setMethodCallHandler(this) }
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        methods?.setMethodCallHandler(null)
        methods = null
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "version" -> result.success(version())
            else -> result.notImplemented()
        }
    }

    private fun version(): Map<String, Any?> {
        val pkg = runCatching { context.packageManager.getPackageInfo(context.packageName, 0) }.getOrNull()
        return mapOf(
            "versionName" to pkg?.versionName,
            "versionCode" to pkg?.let { ApkInstaller.versionCodeOf(it) },
        )
    }

    companion object {
        const val CHANNEL = "dsh/app_info"
    }
}
