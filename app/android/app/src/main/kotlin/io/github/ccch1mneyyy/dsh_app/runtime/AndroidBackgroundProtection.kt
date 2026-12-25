package io.github.ccch1mneyyy.dsh_app.runtime

import android.content.Context

/**
 * The optional audio/location protections belonged to a live local engine turn. The local
 * runtime is gone, so nothing can trigger them any more: the persisted switches and the
 * permission/settings helpers stay (the settings page and the remote location request read
 * them), but they report unsupported and never start background resources.
 */
internal class AndroidBackgroundProtection private constructor(private val app: Context) {
    private val prefs by lazy { app.getSharedPreferences("dsh_background_protection", Context.MODE_PRIVATE) }
    private val location = ApproximateBackgroundLocation(app, { false }, ::refresh)
    private val audioEnabled get() = prefs.getBoolean("audio", false)
    private val locationEnabled get() = prefs.getBoolean("location", false)
    val locationEnabledInSystem get() = location.enabledInSystem
    fun hasCoarseLocation(): Boolean = location.hasCoarseLocation()
    fun hasBackgroundLocation(): Boolean = location.hasBackgroundLocation()

    fun status(): Map<String, Any?> = mapOf(
        "supported" to false,
        "audioEnabled" to audioEnabled,
        "locationEnabled" to locationEnabled,
        "audioActive" to false,
        "locationActive" to false,
        "locationAuthorization" to when {
            hasBackgroundLocation() -> "authorizedAlways"
            hasCoarseLocation() -> "authorizedWhenInUse"
            else -> "notDetermined"
        },
        "error" to when {
            locationEnabled && !locationEnabledInSystem -> LOCATION_DISABLED
            else -> null
        },
    )

    fun setEnabled(audioEnabled: Boolean?, locationEnabled: Boolean?) {
        prefs.edit().also { edit ->
            audioEnabled?.let { edit.putBoolean("audio", it) }
            locationEnabled?.let { edit.putBoolean("location", it) }
        }.apply()
        refresh()
    }

    fun setAppVisible(@Suppress("UNUSED_PARAMETER") visible: Boolean) = Unit

    fun refresh() = Unit

    companion object {
        const val LOCATION_DISABLED = "android_background_location_services_disabled"
        @Volatile private var instance: AndroidBackgroundProtection? = null
        fun get(context: Context): AndroidBackgroundProtection = instance
            ?: AndroidBackgroundProtection(context.applicationContext).also { instance = it }
    }
}
