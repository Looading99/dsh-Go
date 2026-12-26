# dsh-go guide (Android remote client)

This guide covers the current Android dsh-go only. This build connects to remote hosts (SSH, DSH Remote, paired computers) and does not run DSH on this phone. Chats, workspaces, terminals, plugins and automations live on the selected host; the phone provides the interface and the connection. This build has no phone control; the Self-update section under Settings → General → System permissions only shows Root & Shizuku authorization status and requests access. Do not promise features this guide does not cover.

## Connecting a remote host

- On first launch you land on Remote host. Add an SSH host or sign in with DSH Remote. Once connected, tap the current host name at the bottom of the chat list to Switch host.
- Settings → Remote host manages hosts. Keep connection to last host decides whether the next launch reconnects automatically.
- Add SSH host: enter the host, user name and port (22 by default), and choose password, private key or Generate key.
  - Passwords and private keys stay on this phone. A private key can be imported from a file; fill in its passphrase if it has one.
  - Generate key creates an Ed25519 key on this phone. The private key stays in secure storage and cannot be shown or exported. Add the public key shown on the page to ~/.ssh/authorized_keys on the host (.ssh 700, authorized_keys 600). Regenerating invalidates the old key; Delete this host also removes the stored private key.
  - With Managed DSH, the app starts or reuses the host-side DSH (the start command defaults to dsh web). With Existing DSH, enter the remote DSH port and the DSH sign-in token from that instance's launch link; the app does not start it.
  - Tap Test connection. On the first connection, compare the host fingerprint and then tap Trust and connect. Save, then select the host in the list.
  - Delete this host removes only the phone-side settings, password and key; the DSH and chats on the host are untouched.
- DSH Remote: install and sign in to the DSH remote plugin on the host first. On the Remote host page sign in with the same account (use Sign in with browser if no provider is listed), or pair a computer by QR code. Select an online host, verify its identity fingerprint, then connect.
- If a connection fails, check that DSH is running on the host, the host/port/account or key, and whether the host is online in DSH Remote.

## Models, chats and permissions

- Settings → Models shows the models and providers available from the current host. Which models are usable is decided by the catalog the host returns. When the host supports it, tap the model chip in a chat to change the model and thinking effort.
- The model chip shows the model this send will actually use. No models available means the current host has no usable model or credential configured. "Model name · unavailable" means the chat's previous choice is no longer in the catalog; tap to choose again.
- Type in the composer and send. While the agent is working, a normal send steers it; long-press send for other send modes, including interrupt-and-send and queue. With an empty composer the send key becomes a stop key.
- Permission presets: Settings → Permissions offers Read only, Workspace write, Full access and Auto review where the host supports them. Full access stops asking before commands and file changes; use it only for work you really trust.
- An approval card lists the command, files and reason, with Allow once and Deny. Allow for chat lets later and pending ordinary tool approvals through for this chat. Auto-allow appears above the composer while it is on; tap it to turn it off. Restarting the app returns to asking. Full access and Auto review also keep a permission chip above the composer; tap it to switch.

## Workspaces, terminals and files

- A workspace is a directory on the selected host. Switch workspaces in a chat; a new chat reads and writes in the selected workspace.
- Terminals run on the host, in the same workspace the agent uses. Commands and generated files stay on the host, not on this phone.
- Add images or files to a message; view generated files, preview them, share them, or save them to Downloads.
- Long-press a reply to copy, quote, share, regenerate, or fork from here. Chat history, archiving and similar actions are in the chat list.

## Plugins

- Settings → Plugins manages plugins on the current host, and opens the Plugin market for browsing, installing and updating. Plugins are installed and run on the host, not on this phone.
- Third-party plugins may read and write workspace files, run commands or use the network. Check the name, version and source, and install only what you trust.
- Some connection types (for example DSH Remote) only allow enabling or disabling plugins. Install or remove them by running the command the app gives you on the host; the page explains what is possible.
- For native UI elements in the app or small local plugins, use the bundled dsh-go-plugin skill. For fixed buttons, header buttons, themes and similar static changes, use dsh-go-ui.

## Automations, subagents and teams

- Automations live under All features. Scheduled and recurring tasks are stored on the current host and run on its schedule. Creating or editing one may ask for a separate authorization.
- Subagents, agent teams and Agent presets come from the host's DSH. Their entries are in a chat or under All features, and do not appear when the host lacks support. Agent presets are under Settings → Personalization → Agent presets.
- A chat can be shared as a link or exported as ZIP; a shared link can be replayed and continued.

## Appearance, notifications and background

- Settings → Theme changes colors, theme packs or a custom theme. Settings → Interface changes the interface mode, language (System, 简体中文, English), chat text size and more.
- Settings → Theme → Launch screen chooses the default screen or your own picture or video, and has a Launch animation switch: off holds the first frame and dismisses the screen as soon as the app is ready.
- Settings → Notifications controls alerts. If one does not arrive, follow the page's prompt to allow notifications in the system's app settings.
- Settings → General → Background running shows phone-brand battery steps and how to lock the app in Recents. Remote connection protection has optional silent-audio and background-location switches. Keep the system notification "Remote connection" enabled, and keep long work in the foreground when possible.
- Settings → Performance has a Light preset that turns off blur and animations if the interface feels slow.

## Updates and diagnostics

- Settings → About DSH Go → Check for updates: read the update notes, download the update, then tap Install after verification. There is no extra native confirmation dialog. The update sheet offers the available install routes, such as normal, Shizuku or Root. If installation fails, follow the prompt to export the APK. Shizuku accepts only the shell identity (UID 2000); an unauthorized channel shows its own message.
- Settings → General → System permissions → Self-update shows Root & Shizuku authorization status and requests access. They are only permission channels for self-update; there is no command console.
- Settings → Diagnostics can show this phone's diagnostics, let AI read them (only after you confirm), or export a diagnostics bundle.
- Credentials such as API keys, passwords and private keys stay on this phone. Clearing app data or uninstalling loses them; enter them again.
