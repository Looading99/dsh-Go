package io.github.ccch1mneyyy.dsh_app.root

import java.io.File
import java.util.concurrent.TimeUnit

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

    private const val PROBE_TIMEOUT_MS = 30_000L

    /**
     * Fixed `id -u` probe only: after an explicit tap, triggers the root manager's prompt and reports
     * whether this app can obtain UID 0. Never runs user-supplied text and never keeps a shell open.
     */
    fun requestPermission(): Boolean = try {
        val process = ProcessBuilder(suPath() ?: "su", "-c", "id -u").start()
        // Root managers may print banners before answering; drain stderr so it cannot block us.
        Thread({ runCatching { process.errorStream.readBytes() } }, "dsh-root-probe-err").apply {
            isDaemon = true
            start()
        }
        try {
            if (!process.waitFor(PROBE_TIMEOUT_MS, TimeUnit.MILLISECONDS)) {
                process.destroyForcibly()
                false
            } else {
                accepted(process.exitValue(), process.inputStream.bufferedReader().use { it.readLine() })
            }
        } finally {
            runCatching { process.inputStream.close() }
            runCatching { process.errorStream.close() }
            runCatching { process.outputStream.close() }
            if (process.isAlive) process.destroyForcibly()
        }
    } catch (_: Exception) {
        false
    }

    internal fun accepted(exitCode: Int, uidLine: String?): Boolean = exitCode == 0 && uidLine?.trim() == "0"
}
