package io.github.ccch1mneyyy.dsh_app.update.privileged

import org.junit.Assert.*
import org.junit.Test
import java.io.ByteArrayInputStream
import java.io.ByteArrayOutputStream
import java.io.InputStream
import java.io.OutputStream
import java.io.PipedInputStream
import java.io.PipedOutputStream
import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicReference

class SelfUpdateRootTest {
    private fun fakeSimpleProcess(
        stdoutText: String,
        stderrBytes: ByteArray = ByteArray(0),
        exitCode: Int = 0,
        stderrDrained: CountDownLatch? = null,
    ): Process = object : Process() {
        private val outStream = ByteArrayOutputStream()
        private val inStream = ByteArrayInputStream(stdoutText.toByteArray(Charsets.UTF_8))
        private val errStream = object : ByteArrayInputStream(stderrBytes) {
            override fun read(b: ByteArray, off: Int, len: Int): Int {
                val n = super.read(b, off, len)
                if (n < 0) stderrDrained?.countDown()
                return n
            }
        }
        override fun getOutputStream(): OutputStream = outStream
        override fun getInputStream(): InputStream = inStream
        override fun getErrorStream(): InputStream = errStream
        override fun waitFor(): Int = exitCode
        override fun waitFor(timeout: Long, unit: TimeUnit): Boolean = true
        override fun exitValue(): Int = exitCode
        override fun destroy() = Unit
        override fun destroyForcibly(): Process = this
        override fun isAlive(): Boolean = false
    }

    @Test fun rejectsNonZeroUidAndAcceptsUidZeroWithNoisyStderr() {
        try {
            SelfUpdateRoot.connect(spawn = { fakeSimpleProcess("2000\n") })
            fail("Expected unsupportedIdentity")
        } catch (e: SelfUpdateException) {
            assertEquals("unsupportedIdentity", e.code)
        }

        val drained = CountDownLatch(1)
        val capturedCmd = AtomicReference<List<String>>()
        val transport = SelfUpdateRoot.connect(
            spawn = { cmd ->
                capturedCmd.set(cmd)
                fakeSimpleProcess("0\n", ByteArray(64 * 1024) { 'M'.code.toByte() }, exitCode = 0, stderrDrained = drained)
            },
        )
        try {
            assertEquals(0, transport.uid)
            assertEquals(SelfUpdateRoot.PROBE_COMMAND, capturedCmd.get())
            assertTrue(drained.await(2, TimeUnit.SECONDS))
        } finally {
            transport.close()
        }
    }

    @Test fun installsVerifiedSnapshotByPathAndDrainsStderr() {
        val capturedInstallCmd = AtomicReference<List<String>>()
        val stderrDrained = CountDownLatch(1)
        val transport = SelfUpdateRoot.connect(
            spawn = { cmd ->
                if (cmd == SelfUpdateRoot.PROBE_COMMAND) fakeSimpleProcess("0\n")
                else {
                    capturedInstallCmd.set(cmd)
                    fakeSimpleProcess("Success\n", ByteArray(64 * 1024) { 'W'.code.toByte() }, 0, stderrDrained)
                }
            },
        )
        val path = "/data/user/0/io.github.ccch1mneyyy.dsh_app.test/files/self-update-v1/01234567-89ab-cdef-0123-456789abcdef.apk"
        try {
            val receipt = transport.installFile(path, userId = 0)
            assertEquals("success", receipt.status)
            assertTrue(receipt.submitted)
            assertFalse(receipt.outcomeUnknown)
            assertEquals(
                listOf("su", "-c", "exec /system/bin/cmd package install -r --user 0 '$path'"),
                capturedInstallCmd.get(),
            )
            assertTrue(stderrDrained.await(2, TimeUnit.SECONDS))
        } finally {
            transport.close()
        }
    }
    @Test fun hangingSuProbeTimesOutAndDestroysTheProcess() {
        val spawned = CountDownLatch(1)
        val destroyed = CountDownLatch(1)
        val closed = CountDownLatch(1)
        val hangingProbe = object : Process() {
            private val out = ByteArrayOutputStream()
            private val err = ByteArrayInputStream(ByteArray(0))
            private val input = object : InputStream() {
                override fun read(): Int { closed.await(10, TimeUnit.SECONDS); return -1 }
            }
            override fun getOutputStream(): OutputStream = out
            override fun getInputStream(): InputStream = input
            override fun getErrorStream(): InputStream = err
            override fun waitFor(): Int = 1
            override fun waitFor(timeout: Long, unit: TimeUnit): Boolean = true
            override fun exitValue(): Int = 1
            override fun destroy() { closed.countDown(); destroyed.countDown() }
            override fun destroyForcibly(): Process { destroy(); return this }
            override fun isAlive(): Boolean = closed.count > 0
        }
        val started = System.nanoTime()
        try {
            SelfUpdateRoot.connect(spawn = { spawned.countDown(); hangingProbe }, initialProbeTimeoutMs = 150L)
            fail("Expected connectFailed")
        } catch (e: SelfUpdateException) {
            assertEquals("connectFailed", e.code)
        }
        assertTrue(spawned.await(2, TimeUnit.SECONDS))
        assertTrue(destroyed.await(2, TimeUnit.SECONDS))
        assertTrue(TimeUnit.NANOSECONDS.toMillis(System.nanoTime() - started) < 2_500L)
    }
}
