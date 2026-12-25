package io.github.ccch1mneyyy.dsh_app.root

import java.io.File

/** Direct UID 0 access through the phone's root manager (KernelSU, Magisk, APatch). */
object RootAccess {
    private val suPaths = listOf(
        "/system/bin/su", "/system/xbin/su", "/sbin/su",
        "/debug_ramdisk/su", "/data/adb/ksu/bin/su", "/data/adb/ap/bin/su", "/data/adb/magisk/su",
    )

    /** The concrete su path when the app namespace happens to expose it. */
    fun suPath(): String? = suPaths.firstOrNull { path ->
        runCatching { File(path).canExecute() }.getOrDefault(false)
    }

    /**
     * Root managers may hide su from an app's mount namespace until the app is allowed, and
     * whitelist/ask modes show no su file before the first request. Never gate the user's
     * choice on that file: attempt [su] only after an explicit action and report its failure.
     */
    fun available(): Boolean = true
}
