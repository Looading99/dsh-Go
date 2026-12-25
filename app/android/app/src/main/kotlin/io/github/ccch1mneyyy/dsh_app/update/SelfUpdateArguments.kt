package io.github.ccch1mneyyy.dsh_app.update

/** A self-update request has no command, target package, install flags or source identity. */
internal data class SelfUpdateArguments(
    val path: String,
    val sha256: String,
    val versionCode: Long,
    val backend: String,
) {
    companion object {
        fun parse(value: Any?): SelfUpdateArguments? {
            val map = value as? Map<*, *> ?: return null
            if (map.keys.any { it !in setOf("path", "sha256", "versionCode", "backend") }) return null
            val path = map["path"] as? String ?: return null
            if (path.isEmpty() || path.length > 4096 || path.any { it.isISOControl() }) return null
            val hash = map["sha256"] as? String ?: return null
            if (!hash.matches(Regex("[a-fA-F0-9]{64}"))) return null
            val version = integer(map["versionCode"])?.takeIf { it > 0 } ?: return null
            val backend = map["backend"] as? String ?: return null
            if (backend !in setOf("shizuku", "root")) return null
            return SelfUpdateArguments(path, hash.lowercase(java.util.Locale.ROOT), version, backend)
        }

        private fun integer(value: Any?): Long? = when (value) {
            is Int -> value.toLong()
            is Long -> value
            else -> null
        }
    }
}
