package io.github.ccch1mneyyy.dsh_app.runtime

import android.content.Context

/**
 * The location permission facts that remote background protection still needs: coarse/background
 * grants and whether system location is on. The old local-engine audio/location protections and
 * their persisted switches went with the local runtime.
 */
internal class AndroidBackgroundProtection private constructor(context: Context) {
    private val location = ApproximateBackgroundLocation(context.applicationContext, { false }, {})
    val locationEnabledInSystem get() = location.enabledInSystem
    fun hasCoarseLocation(): Boolean = location.hasCoarseLocation()
    fun hasBackgroundLocation(): Boolean = location.hasBackgroundLocation()

    companion object {
        @Volatile private var instance: AndroidBackgroundProtection? = null
        fun get(context: Context): AndroidBackgroundProtection = instance
            ?: AndroidBackgroundProtection(context.applicationContext).also { instance = it }
    }
}
