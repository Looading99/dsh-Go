package io.github.ccch1mneyyy.dsh_app.root

/** Launches a fixed `su -c <command>` child via Java's fd-closing [ProcessBuilder]. */
internal object RootProcess {
    fun startSu(command: List<String>): Process {
        require(command.size == 3 && command[0] == "su" && command[1] == "-c" && command[2].isNotBlank()) {
            "Only fixed `su -c <command>` argv may launch through RootProcess"
        }
        return ProcessBuilder(listOf(RootAccess.suPath() ?: "su") + command.drop(1)).start()
    }
}
