package io.github.ccch1mneyyy.dsh_app.runtime

import java.io.File

/**
 * The tawcroot link store layout, shared by the native-files resolver and the root-access gate.
 * The conversion pass that turned emulated hard links back into real files ran only before a
 * local PRoot launch; that runtime is gone, so only the layout helpers remain.
 */
object TawcrootLinks {
    const val PREFIX = "tawcroot:link:"

    /** The store lives beside the rootfs (filesDir/runtime/tawcroot). */
    fun storeOf(rootfs: File): File = File(rootfs.canonicalFile.parentFile, "tawcroot")
}
