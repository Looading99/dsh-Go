# R8 rules for the release build (Flutter adds its own on top).

# The one-attempt self-update UserService is loaded by Shizuku outside R8 references.
-keep class io.github.ccch1mneyyy.dsh_app.update.privileged.** { *; }
