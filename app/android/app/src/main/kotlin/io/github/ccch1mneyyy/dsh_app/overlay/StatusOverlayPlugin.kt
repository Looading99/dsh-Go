package io.github.ccch1mneyyy.dsh_app.overlay

import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Handler
import android.os.Looper
import android.provider.Settings
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

/** Flutter plugin exposing the lightweight background status pill overlay. */
class StatusOverlayPlugin : FlutterPlugin, MethodChannel.MethodCallHandler {
    private var appContext: Context? = null
    private var channel: MethodChannel? = null
    private var window: StatusOverlayWindow? = null
    private val mainHandler = Handler(Looper.getMainLooper())

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        val context = binding.applicationContext
        appContext = context
        val ch = MethodChannel(binding.binaryMessenger, CHANNEL)
        channel = ch
        ch.setMethodCallHandler(this)
        window = StatusOverlayWindow(
            appContext = context,
            onStopPressed = { mainHandler.post { channel?.invokeMethod("onStopPressed", null) } },
            onOpenApp = { mainHandler.post { channel?.invokeMethod("onOpenApp", null) } },
        )
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        window?.hide()
        window = null
        channel?.setMethodCallHandler(null)
        channel = null
        appContext = null
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        val context = appContext
        if (context == null) {
            result.error("detached", "StatusOverlayPlugin is detached", null)
            return
        }
        when (call.method) {
            "canDrawOverlays" -> result.success(Settings.canDrawOverlays(context))
            "openOverlaySettings" -> {
                val intent = Intent(
                    Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                    Uri.parse("package:${context.packageName}"),
                ).apply { addFlags(Intent.FLAG_ACTIVITY_NEW_TASK) }
                val opened = runCatching {
                    context.startActivity(intent)
                    true
                }.getOrDefault(false)
                result.success(opened)
            }
            "update" -> {
                val map = call.arguments as? Map<*, *>
                if (map == null) {
                    result.error("bad_args", "Expected map arguments", null)
                    return
                }
                val visible = map["visible"] as? Boolean ?: false
                val phase = map["phase"] as? String ?: "thinking"
                val text = map["text"] as? String ?: ""
                val startedAtMs = (map["startedAtMs"] as? Number)?.toLong()
                val canStop = map["canStop"] as? Boolean ?: false
                val passthrough = map["passthrough"] as? Boolean ?: false
                window?.update(
                    StatusOverlayState(
                        visible = visible,
                        phase = phase,
                        text = text,
                        startedAtMs = startedAtMs,
                        canStop = canStop,
                        passthrough = passthrough,
                    ),
                )
                result.success(null)
            }
            "hide" -> {
                window?.hide()
                result.success(null)
            }
            else -> result.notImplemented()
        }
    }

    companion object {
        const val CHANNEL = "io.github.ccch1mneyyy.dsh_app/status_overlay"
    }
}
