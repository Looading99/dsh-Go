# DSH Go Slim guide (Android remote client)

This guide covers the current Android build of DSH Go Slim only. This build connects to remote hosts (SSH, direct DSH Web, DSH Remote, paired computers) and does not run a DSH engine on this phone. Chats, workspaces, terminals, external agents, plugins and automations live on the selected host; the phone provides the interface and connection. This build has no phone control, voice calls, media generation, desktop pets or Agent Hive; Settings → General → System permissions → Self-update only inspects and requests Root / Shizuku permission for app updates. Do not promise features this guide does not cover.

## Connecting a remote host

- First launch opens Remote host. Add an SSH host, connect directly to a DSH Web server (or paste its launch link), or sign in / pair via DSH Remote. Once connected, tap the host name at the bottom of the drawer to Switch host.
- Settings → Remote host manages saved hosts, auto-reconnect to the last host, and DSH Remote transport preferences (including Relay-only on cellular).
- Add SSH host: enter host, user name and port (default 22), and choose password, private key, Generate key or no credential.
  - Passwords and private keys stay on this phone. Generate key creates an Ed25519 key in secure storage; the private key cannot be shown or exported. Add the displayed public key to `~/.ssh/authorized_keys` on the host (`.ssh` 700, `authorized_keys` 600). Regenerating invalidates the old key; deleting the host removes the stored private key without touching remote data.
  - Instance management supports Managed DSH (starts or reuses remote `dsh web` with loopback HTTP URL validation), Existing DSH (remote port + token), and External agents only (no DSH required; manages `agent-host` over SSH automatically).
  - Tap Test connection, verify the host fingerprint on first connect, then Trust and connect.
- If a connection fails, check remote SSH / DSH status, port, credentials or DSH Remote online status.

## Models, chats and permissions

- Settings → Models shows the models, providers and auxiliary models offered by the current host. Available models are determined by the host catalog; tap the model chip in a chat to switch model and thinking effort when supported.
- The model chip always shows the model that will actually be used: "No models available" means the catalog has no usable model; "Model name · unavailable" means the previous choice is no longer in the catalog.
- Sending while a turn is running queues by default; long-press send to steer or interrupt-and-send. An empty composer turns send into stop. Long messages can fold, a shortcut jumps to the previous prompt, and replies can be forked where the host allows (`turn-tail` rules).
- Permission presets (Settings → Permissions) offer Read only, Workspace write, Full access and Auto review where supported. Approval cards offer Allow once, Deny and Allow for chat (displays an "Auto-allow" chip above the composer; tap to turn off, or restart the app to reset).

## Remote external agents / ACP

- Supports remote Claude Code, Codex, Antigravity (`agy acp`), Gemini, Qwen, OpenCode, Pi and custom ACP backends via SSH-managed `runtime/agent-host`.
- Switch engines at the top of the drawer. Tap `…` next to All chats to organize local folders and pins per host/backend, sort when `createdAt` is available, multi-select for bulk actions, restore Hidden chats, or browse read-only Archived chats (`acp:agy` / `acp:dsh`).
- Long-pressing an external-agent chat opens a DSH-aligned bottom sheet (Pin, Rename, Move to folder, Share, Multi-select, Archive, Hide from list, Delete permanently), with unsupported or unavailable items disabled and explained inline.
- Model picker, usage sheet and chat details display remaining quota percentages and context progress (`acp:agy` caps the context bar at its 512K auto-compact ceiling).
- External-agents-only SSH hosts also include a graphical SSH directory browser with saved folders, a native multi-tab SSH PTY terminal, and workspace file browsing in chat details.

## Workspaces, terminals and file preview

- Workspaces are directories on the selected host; new chats and terminals operate in the active directory on the host.
- The `+` tray supports gallery, camera, files and clipboard image paste. Opening files or line-numbered Markdown file links (e.g. `foo.dart:42`, `file.md#L10-L20`) jumps to and highlights the target line; Markdown previews keep rendered view by default with a Source / Rendered toggle in the top bar.
- Long-press a reply to copy, quote, share, regenerate or fork. The share panel exports links, long images (including user pictures and file cards), offline files and plain text.

## Plugins, automations, subagents and backups

- Settings → Plugins manages plugins on the active DSH host and opens the Plugin market. Plugins run on the host; verify source and permissions before installing third-party plugins. Use the bundled `dsh-go-plugin` skill for native plugins and `dsh-go-ui` for static UI tweaks.
- Automations, subagents, agent teams and Agent presets are provided by the host's DSH under chat or All features.
- Supports AES-GCM encrypted offline conversation backups (read-only viewer and search) and app settings JSON backups (excluding keys and launch commands).

## Appearance, notifications, overlay pill and background

- Settings → Theme configures accent colors, theme packs, wallpapers, custom fonts and launch screens (with a Launch animation toggle to hold the first frame and dismiss as soon as ready). Settings → Interface sets language (System / 简体中文 / English), text size, haptics and Recents privacy.
- Settings → Notifications manages alerts, hidden notification details, and the optional **Background status pill** (requires overlay permission): automatically shows live status, a stopwatch and a stop button when the app moves to the background during an active DSH or external-agent turn, with draggable position memory and touch-passthrough mode.
- Settings → General → Background running provides per-brand battery guidance and Remote connection keep-alive options; Settings → Performance offers a Light preset that disables blur and motion.

## Updates and diagnostics

- Settings → About DSH Go → Check for updates fetches releases from this fork's GitHub Releases and installs directly after checksum verification without extra native confirmation dialogs. Supported routes include normal install, Shizuku (both Shell UID 2000 and root-mode Stellar / Shizuku UID 0) and direct Root, with APK export on failure.
- Settings → General → System permissions → Self-update checks and requests Root / Shizuku access for updates only.
- Settings → Diagnostics inspects local diagnostics, shares them with AI only after confirmation, or exports a diagnostics bundle. Keys, passwords and private keys stay on this phone and must be re-entered if app data is cleared or uninstalled.
