package io.github.ccch1mneyyy.dsh_app.phone.runtime

import android.content.Context
import android.os.Handler
import android.os.Looper
import io.github.ccch1mneyyy.dsh_app.phone.DiagnosticsTool
import io.github.ccch1mneyyy.dsh_app.phone.skills.PhoneSkillProblem
import io.github.ccch1mneyyy.dsh_app.phone.skills.PhoneSkillRoute
import io.github.ccch1mneyyy.dsh_app.phone.skills.PhoneSkillStore
import io.github.ccch1mneyyy.dsh_app.runtime.PhoneSkillBundleReader
import java.io.File
import java.util.concurrent.CompletableFuture

/**
 * Learned phone skills used to run on the local PRoot runtime's rootfs worker. That runtime is
 * gone, so this answers "unavailable" only: PhoneControl/PhonePlugin keep their skill UI code,
 * but no skill is read from or written to a deleted local rootfs.
 */
internal class PhoneSkillRuntime private constructor() {
    private val main = Handler(Looper.getMainLooper())

    internal class PhoneSkillOrigin internal constructor(
        internal val runtime: PhoneSkillRuntime,
        internal val generation: Int,
        internal val root: File,
    )

    internal fun capturePhoneSkillOrigin(): PhoneSkillOrigin? = null

    internal fun phoneSkillOriginCurrent(origin: PhoneSkillOrigin): Boolean = false

    internal fun <T> phoneSkills(origin: PhoneSkillOrigin?, work: (PhoneSkillStore) -> T): CompletableFuture<T> =
        CompletableFuture<T>().also {
            it.completeExceptionally(PhoneSkillProblem("unavailable", "Phone control is unavailable."))
        }

    internal fun <T> completePhoneSkill(origin: PhoneSkillOrigin, work: (Boolean) -> T): CompletableFuture<T> =
        CompletableFuture<T>().also { it.complete(work(false)) }

    internal fun readPhoneSkillBundle(
        origin: PhoneSkillOrigin,
        name: String,
        revision: String?,
        descriptors: Map<String, PhoneSkillRoute.Descriptor>,
        onDone: (PhoneSkillBundleReader.Read) -> Unit,
    ) {
        main.post { onDone(PhoneSkillBundleReader.Read.Rejected(PhoneSkillBundleReader.Reason.UNAVAILABLE)) }
    }

    val diagnosticsTool = DiagnosticsTool { false }

    companion object {
        @Volatile private var instance: PhoneSkillRuntime? = null
        fun get(@Suppress("UNUSED_PARAMETER") context: Context): PhoneSkillRuntime = instance ?: synchronized(this) {
            instance ?: PhoneSkillRuntime().also { instance = it }
        }
    }
}
