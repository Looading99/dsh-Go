package io.github.ccch1mneyyy.dsh_app.runtime

internal class DemandWakeLock(
    private val idleGraceMs: Long,
    private val acquire: () -> Boolean,
    private val release: () -> Unit,
    private val schedule: (Long, Runnable) -> Unit,
    private val cancel: (Runnable) -> Unit,
) {
    private var held = false
    private var releasePending = false
    private var lastActive = false
    private val releaseTask = Runnable {
        releasePending = false
        if (!lastActive && held) {
            held = false
            release()
        }
    }

    val isHeld: Boolean get() = held
    val isGracePending: Boolean get() = releasePending

    fun update(active: Boolean) {
        lastActive = active
        if (active) {
            if (releasePending) {
                cancel(releaseTask)
                releasePending = false
            }
            if (!held && acquire()) {
                held = true
            }
            return
        }
        if (!held) return
        if (idleGraceMs <= 0L) {
            if (releasePending) {
                cancel(releaseTask)
                releasePending = false
            }
            held = false
            release()
            return
        }
        if (!releasePending) {
            releasePending = true
            schedule(idleGraceMs, releaseTask)
        }
    }

    fun releaseNow() {
        lastActive = false
        if (releasePending) {
            cancel(releaseTask)
            releasePending = false
        }
        if (held) {
            held = false
            release()
        }
    }
}
