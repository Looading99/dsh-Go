package io.github.ccch1mneyyy.dsh_app.phone.background

import android.os.Bundle

/**
 * One live link to the privileged engine. Two implementations (Shizuku/Sui and Root), one
 * contract: the driver sends a request Bundle and gets a response Bundle. Agent calls have
 * priority over optional preview polls on each live channel; [execute] blocks, [tryExecute]
 * skips a busy channel.
 */
interface PrivilegedChannel {
    /** Slots this live link carries ([backgroundRequestLimit]); 0 once it is closed. No IPC here. */
    val backgroundLimit: Int
    fun execute(request: Bundle): Bundle = execute(request) {}
    /** Actual admission commits the original resource pin before any transport write. */
    fun execute(request: Bundle, beforeSend: () -> Unit): Bundle
    fun tryExecute(request: Bundle): Bundle? = null
    fun alive(): Boolean
    /** Positive evidence that this peer no longer holds displays. A lost transport alone cannot establish that. */
    val resourcesGone: Boolean get() = false
    fun close()
}

class ShizukuChannel(private val remote: IPrivilegedDisplay, private val peer: String?,
                     @Volatile private var supportedBackgroundLimit: Int) : PrivilegedChannel {
    private val calls = PrivilegedCalls(if (peer == null) 1 else 3)
    override val backgroundLimit: Int get() = if (calls.alive()) supportedBackgroundLimit else 0
    private val ids = java.util.concurrent.atomic.AtomicLong(1)
    override fun execute(request: Bundle, beforeSend: () -> Unit): Bundle =
        calls.execute(MuxProtocol.global(request), beforeSend, { MuxProtocol.destroyed(request, it) }) { exchange(request) }
    override fun tryExecute(request: Bundle): Bundle? = calls.tryPreview { exchange(request) }
    override fun alive(): Boolean = calls.alive() && runCatching { remote.asBinder().pingBinder() }.getOrDefault(false)
    override val resourcesGone: Boolean get() = calls.destroyConfirmed || !remote.asBinder().isBinderAlive
    override fun close() { calls.retire() }
    private fun exchange(request: Bundle): Bundle = try {
        val response = if (peer == null) remote.execute(request) else {
            val id = ids.getAndIncrement()
            if (id <= 0 || id == Long.MAX_VALUE) throw java.io.IOException("identityChanged")
            val response = MuxProtocol.unwrap(remote.execute(MuxProtocol.request(request, peer, id)), peer)
            if (response.id != id) throw java.io.IOException("identityChanged")
            response.value
        }
        if (request.get(Proto.OP) == Proto.OP_PROBE)
            supportedBackgroundLimit = backgroundRequestLimit(response.get(Proto.OK), peer != null)
        response
    } catch (error: Exception) { close(); throw error }
}

/**
 * Slots one connected link can carry: the multiplexed protocol carries three, a plain one one.
 * Optional PROBE fields never zero this: the service is this same APK (the starters refuse
 * another revision), and a device that cannot do something fails the real operation instead.
 */
internal fun backgroundRequestLimit(ok: Any?, multiplexed: Boolean): Int =
    if (ok != true) 0 else if (multiplexed) 3 else 1
