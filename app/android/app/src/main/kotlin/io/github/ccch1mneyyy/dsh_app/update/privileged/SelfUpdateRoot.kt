package io.github.ccch1mneyyy.dsh_app.update.privileged

import io.github.ccch1mneyyy.dsh_app.phone.background.RootProcess
import java.io.ByteArrayOutputStream
import java.util.concurrent.Executors
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicBoolean
import kotlin.concurrent.thread

/**
 * Direct Root transport for [PrivilegedSelfUpdater] through the phone's root manager.
 *
 * Uses `su -c` strictly with fixed `id -u` and [SelfUpdatePolicy.rootInstallCommand]. Never sets
 * `redirectErrorStream(true)`: stderr is drained independently so root-manager banners never
 * corrupt `cmd package install`'s stdout `Success` / `Failure [...]` receipt.
 */
internal class SelfUpdateRoot private constructor(
    private val spawn: (List<String>) -> Process,
    private val initialProbeTimeoutMs: Long,
) : SelfUpdateTransport {
    private val closed = AtomicBoolean(false)
    private val worker = Executors.newSingleThreadExecutor { task ->
        Thread(task, "dsh-update-root").apply { isDaemon = true }
    }
    @Volatile private var activeProcess: Process? = null
    override var uid: Int = -1
        private set

    override fun verifyIdentity() {
        verifyIdentityWithTimeout(REVERIFY_TIMEOUT_MS)
    }

    private fun verifyIdentityWithTimeout(timeoutMs: Long) {
        if (closed.get()) throw SelfUpdateException("transportLost")
        try {
            val actual = timed(timeoutMs) {
                val process = spawn(PROBE_COMMAND)
                activeProcess = process
                if (closed.get()) {
                    destroy(process)
                    throw SelfUpdateException("transportLost")
                }
                drainStderr(process, "dsh-update-root-probe-err")
                try {
                    if (closed.get()) throw SelfUpdateException("transportLost")
                    val bytes = ByteArrayOutputStream()
                    val input = process.inputStream.buffered()
                    while (true) {
                        val b = input.read()
                        if (b < 0 || b == '\n'.code) break
                        if (bytes.size() >= 64 || b > 127) throw SelfUpdateException("identityChanged")
                        bytes.write(b)
                    }
                    val parsed = bytes.toString("US-ASCII").trim().toIntOrNull()
                        ?: throw SelfUpdateException("identityChanged")
                    if (!process.waitFor(2, TimeUnit.SECONDS) || process.exitValue() != 0) {
                        throw SelfUpdateException("connectFailed")
                    }
                    parsed
                } finally {
                    destroy(process)
                    activeProcess = null
                }
            }
            SelfUpdatePolicy.requireIdentity("root", actual)
            if (uid != -1 && uid != actual) throw SelfUpdateException("identityChanged")
            uid = actual
        } catch (error: Exception) {
            if (error is InterruptedException) Thread.currentThread().interrupt()
            val cause = error.cause
            throw when {
                error is SelfUpdateException -> error
                cause is SelfUpdateException -> cause
                else -> SelfUpdateException("connectFailed")
            }
        }
    }

    override fun install(prepared: PreparedSelfUpdate, userId: Int, requestId: String): SelfUpdateReceipt {
        prepared.snapshot.verifyPath()
        return installFile(prepared.snapshot.file.path, userId)
    }

    internal fun installFile(path: String, userId: Int): SelfUpdateReceipt {
        if (closed.get()) return SelfUpdatePolicy.unknown()
        val command = SelfUpdatePolicy.rootInstallCommand(userId, path)
        return try {
            timed(SelfUpdatePolicy.INSTALL_TIMEOUT_MS + 2_000L) {
                val process = spawn(command)
                activeProcess = process
                if (closed.get()) {
                    destroy(process)
                    throw SelfUpdateException("transportLost")
                }
                drainStderr(process, "dsh-update-root-install-err")
                try {
                    if (closed.get()) throw SelfUpdateException("transportLost")
                    val (text, complete) = readBounded(process.inputStream, SelfUpdatePolicy.MAX_OUTPUT_BYTES)
                    val exit = if (process.waitFor(5, TimeUnit.SECONDS)) process.exitValue() else null
                    SelfUpdatePolicy.interpretOutput(text, complete, exit)
                } finally {
                    destroy(process)
                    activeProcess = null
                }
            }
        } catch (error: Exception) {
            if (error is InterruptedException) Thread.currentThread().interrupt()
            SelfUpdatePolicy.unknown()
        }
    }

    private fun readBounded(input: java.io.InputStream, limit: Int): Pair<String, Boolean> {
        val bytes = java.io.ByteArrayOutputStream()
        val buffer = ByteArray(4096)
        var overflow = false
        while (true) {
            val n = input.read(buffer)
            if (n < 0) break
            val room = limit - bytes.size()
            if (n > room) overflow = true
            if (room > 0) bytes.write(buffer, 0, minOf(n, room))
        }
        return bytes.toString("UTF-8") to !overflow
    }

    override fun close() {
        if (!closed.compareAndSet(false, true)) return
        worker.shutdownNow()
        val proc = activeProcess
        activeProcess = null
        if (proc != null) {
            thread(isDaemon = true, name = "dsh-update-root-close") {
                destroy(proc)
            }
        }
    }

    private fun <T> timed(timeoutMs: Long, action: () -> T): T {
        if (closed.get()) throw SelfUpdateException("transportLost")
        val future = worker.submit<T> { action() }
        return try {
            future.get(timeoutMs.coerceAtLeast(1L), TimeUnit.MILLISECONDS)
        } catch (error: Exception) {
            future.cancel(true)
            close()
            if (error is InterruptedException) Thread.currentThread().interrupt()
            throw error
        }
    }

    private fun drainStderr(process: Process, name: String) {
        thread(isDaemon = true, name = name) {
            runCatching {
                val err = process.errorStream
                val buf = ByteArray(4096)
                while (err.read(buf) >= 0) {
                }
            }
        }
    }

    private fun destroy(process: Process) {
        runCatching { process.outputStream.close() }
        runCatching { process.destroyForcibly() }
        runCatching { process.inputStream.close() }
        runCatching { process.errorStream.close() }
    }

    companion object {
        const val INITIAL_PROBE_TIMEOUT_MS = 30_000L
        private const val REVERIFY_TIMEOUT_MS = 5_000L
        internal val PROBE_COMMAND = listOf("su", "-c", "exec /system/bin/id -u")

        fun connect(
            spawn: (List<String>) -> Process = RootProcess::startSu,
            initialProbeTimeoutMs: Long = INITIAL_PROBE_TIMEOUT_MS,
        ): SelfUpdateRoot {
            val transport = SelfUpdateRoot(spawn, initialProbeTimeoutMs)
            try {
                transport.verifyIdentityWithTimeout(initialProbeTimeoutMs)
                return transport
            } catch (error: Exception) {
                transport.close()
                if (error is InterruptedException) Thread.currentThread().interrupt()
                throw if (error is SelfUpdateException) error else SelfUpdateException("connectFailed")
            }
        }
    }
}
