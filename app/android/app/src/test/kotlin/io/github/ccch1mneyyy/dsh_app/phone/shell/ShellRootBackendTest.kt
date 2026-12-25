package io.github.ccch1mneyyy.dsh_app.phone.shell

import android.content.Context
import android.content.ContextWrapper
import io.github.ccch1mneyyy.dsh_app.phone.background.PrivilegedCommands
import io.github.ccch1mneyyy.dsh_app.phone.background.RootCommands
import org.junit.Assert.*
import org.junit.Test
import java.io.ByteArrayInputStream
import java.io.ByteArrayOutputStream
import java.io.IOException
import java.io.InputStream
import java.io.OutputStream
import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicBoolean
import java.util.concurrent.atomic.AtomicInteger

class ShellRootBackendTest {
    @Test fun privilegedCommandsBuildTheShellHelperSafely() {
        val shellCmd = RootCommands.appProcessFor(AndroidShellMain::class.java.name, "/data/app/base.apk")
        assertEquals(3, shellCmd.size)
        assertEquals(listOf("su", "-c"), shellCmd.take(2))
        assertEquals(
            "CLASSPATH='/data/app/base.apk' exec /system/bin/app_process /system/bin ${AndroidShellMain::class.java.name}",
            shellCmd[2],
        )
        val hostCmd = RootCommands.appProcessFor(AndroidShellMain::class.java.name, "/data/app/base.apk", listOf("/data/app/split.apk"))
        assertEquals(
            "CLASSPATH='/data/app/base.apk:/data/app/split.apk' exec /system/bin/app_process /system/bin ${AndroidShellMain::class.java.name}",
            hostCmd[2],
        )
        try {
            PrivilegedCommands.appProcessFor("bad;rm -rf /", "/data/app/base.apk")
            fail("Expected IllegalArgumentException for unsafe class name")
        } catch (_: IllegalArgumentException) {
        }
    }

    @Test fun statusNeverInvokesSuAndUnavailableRefusesConnect() {
        val ctx = object : ContextWrapper(null) {}
        val available = AtomicBoolean(false)
        val spawns = AtomicInteger(0)
        val backend = ShellRootBackend(
            context = ctx,
            onChanged = {},
            suAvailable = { available.get() },
            spawn = { spawns.incrementAndGet(); throw IOException("should not spawn") },
            commandProvider = { listOf("su", "-c", "noop") },
        )

        assertEquals(mapOf("available" to false, "connected" to false, "starting" to false), backend.status())
        val unavailable = backend.connect { true }
        assertNull(unavailable.link)
        assertEquals("rootUnavailable", unavailable.errorCode)
        assertEquals(0, spawns.get())

        available.set(true)
        assertEquals(mapOf("available" to true, "connected" to false, "starting" to false), backend.status())
        assertEquals(0, spawns.get())

        val failed = backend.connect { true }
        assertNull(failed.link)
        assertEquals("rootStartFailed", failed.errorCode)
        assertEquals(1, spawns.get())
    }

    @Test fun rootShellLinkRespectsInitialProbeTimeoutAndDrainsNoisyStderr() {
        val stderrDrained = CountDownLatch(1)
        val destroyed = CountDownLatch(1)
        val noisyStderr = ByteArray(128 * 1024) { 'W'.code.toByte() }
        val hangingProcess = object : Process() {
            private val outStream = ByteArrayOutputStream()
            private val inStream = object : InputStream() {
                override fun read(): Int {
                    Thread.sleep(5_000)
                    return -1
                }
            }
            private val errStream = object : ByteArrayInputStream(noisyStderr) {
                override fun read(b: ByteArray, off: Int, len: Int): Int {
                    val n = super.read(b, off, len)
                    if (n < 0) stderrDrained.countDown()
                    return n
                }
            }
            override fun getOutputStream(): OutputStream = outStream
            override fun getInputStream(): InputStream = inStream
            override fun getErrorStream(): InputStream = errStream
            override fun waitFor(): Int = 0
            override fun exitValue(): Int = 0
            override fun destroy() { destroyed.countDown() }
            override fun destroyForcibly(): Process { destroy(); return this }
            override fun isAlive(): Boolean = destroyed.count > 0
        }
        val backend = ShellRootBackend(
            context = object : ContextWrapper(null) {},
            onChanged = {},
            suAvailable = { true },
            spawn = { hangingProcess },
            initialProbeTimeoutMs = 150L,
            commandProvider = { listOf("su", "-c", "hang") },
        )
        val started = System.nanoTime()
        val conn = backend.connect { true }
        val elapsedMs = TimeUnit.NANOSECONDS.toMillis(System.nanoTime() - started)

        assertNull(conn.link)
        assertEquals("rootTimeout", conn.errorCode)
        assertTrue("Timeout should return boundedly, took ${elapsedMs}ms", elapsedMs < 2_500L)
        assertTrue("Noisy stderr must be drained independently", stderrDrained.await(2, TimeUnit.SECONDS))
        assertTrue("Timed-out root process must be destroyed", destroyed.await(2, TimeUnit.SECONDS))
    }
}
