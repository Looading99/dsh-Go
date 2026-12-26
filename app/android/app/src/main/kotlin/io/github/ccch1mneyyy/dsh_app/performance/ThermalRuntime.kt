package io.github.ccch1mneyyy.dsh_app.performance

/** Shared only within this process. The listener's recovery hysteresis applies to later launches too. */
internal object ThermalRuntime {
    @Volatile var lightweight: Boolean? = null
}
