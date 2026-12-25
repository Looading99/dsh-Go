# Settings

Tap the gear at the bottom of the chat list to open Settings; touch and hold it to search right away. The round button beside it opens All features, which ends with shortcuts to common settings. In Web mode, tap the app logo and choose **App settings**.

<!-- nav: commonSettings -->
`Settings` · [Open](dshgo://open/settings)

Settings are grouped into six areas: AI, Capabilities, Appearance, General, Hosts, and Help and about. Rows that open a page show their current state on the right.

## Search

Tap **Search settings** at the top and type a name or everyday phrase in English or Chinese ("dark", "keep alive", "don't ask", "api key"). Renamed settings match their old names too. Tap a result to jump straight to that row; when nothing matches, you can send the question to the AI in a new chat.

## Top card and Whale Island

The top card shows your DeepSeek account or API key and balance; tap it to open your account ([Open](dshgo://open/account)). The bottom line shows the local engine state and opens its page. If no local runtime is installed, you aren't signed in, and a remote host is active, the card shows that host instead.


## AI

- **Models** ([Open](dshgo://open/models)): manage providers and default models; see [Models and providers](02-models.md).
- **Permissions** ([Open](dshgo://open/permission)): control how chats run commands and edit files; see Permissions below.
- **Personalization** ([Open](dshgo://open/personalization)):
  - **Personal preferences** (local engine only): standing instructions for new chats; clear and save to remove them.
  - **Agent presets** ([Open](dshgo://open/agent-presets)): pick the default working preset for new chats, or create, copy and edit presets. Coding presets such as **Standard mode** and **PTC mode** include `bash`, `run_code` and other command tools; pure persona presets may carry no tools at all.

## Capabilities

- **Web search** ([Open](dshgo://open/web-search)): set the current host's search API key or switch to **New search API**.
- **Plugins** ([Open](dshgo://open/plugins)): see [Plugins](08-plugins.md); some plugins add rows below.

## Appearance

- **Theme** ([Open](dshgo://open/appearance)), **Chat text size** and **Collapse steps when done**: see [Appearance](09-appearance.md).

## General

- **Interface** ([Open](dshgo://open/interface)):
  - Chat and shortcuts: toggle new-chat **Chat suggestions**, **Send with hardware Enter**, **Table tint**, and configure **Swipe-left shortcuts** (see [Chat](01-chat.md)).
  - **Sounds & haptics**: **Haptic feedback** and **Haptics while replying** are on by default (completion, approval prompts, questions and errors each have their own rhythm). HarmonyOS has no UI sounds or launch sound yet.
- **Language**: **System**, **简体中文** or **English**.
- **Notifications** ([Open](dshgo://open/notifications)): turn on **Allow notifications**, then choose **Turn complete**, **Error or stopped**, **Needs approval**, **Questions for you** and **Show a progress notification** (a plain notification that stops updating once the system suspends the app). Alerts require the app running (and connected for remote hosts); sound, banners and lock-screen display live in system settings, with banners off by default.
- **Performance** ([Open](dshgo://open/performance)): choose **Auto**, **Full** or **Light**, adjust glass blur, interface motion, fluid motion and **Motion details** (when animations are on, toggle **Progressive edge blur**, **Thinking text shimmer**, **Text scramble reveal** and **Dynamic toolbar motion** individually), plus **Refresh rate** (Auto / Max / System) and **Frame cache**.
- **Background running** ([Open](dshgo://open/background)): see [Troubleshooting](11-faq.md).
- **System permissions** ([Open](dshgo://open/system-permissions)): review what each feature needs from HarmonyOS.
- **Privacy and sharing** ([Open](dshgo://open/privacy)):
  - **My shared links** ([Open](dshgo://open/shared-links)): see [Sharing and replay](07-sharing.md).
  - **Share configuration**: select the current host's settings, plugins, Workshop items, skills and personal preferences to share as a link, QR code or file (installed Workshop items on this phone can also be shared as a setup even when no host is connected).
  - **Send anonymous usage stats** ([Open](dshgo://open/usage-stats)): usage statistics aren't sent on HarmonyOS for now, so this switch stays off and locked.
  - **Upload chat logs to DeepSeek**: shown when the current host provides it.

## Simple mode



- With both the Companion room and the Tavern put away, the drawer drops its Mode button and Web is switched on the Interface page; if the mode you open on launch is put away, the app opens in Work.

## Hosts

- **Engine parameters** ([Open](dshgo://open/engine-settings)): **Runtime** (**Subagent**, **Agent loop**, **Command execution**) and **Plugins** (**Plugin inventory** and plugin-specific settings).

## Help and about

- **Help**: starts a new chat asking what the app can do so the AI answers from this guide (hidden in Web mode).
- **About DSH Go** ([Open](dshgo://open/about)):
  - **Version**: current version and build number in parentheses, e.g. `1.8.1 (10251234)`. Shows **Update available** on the Settings hub when a release is ready.
  - **Check for updates**: checks online and shows **What’s new**. HarmonyOS cannot install updates inside the app; follow the release page to get a package (a HarmonyOS build may not be posted yet), or tap **Skip this version**.
  - **Check automatically**: on by default, checking on launch or resume at most once per 24 hours after a successful check; skipped versions aren't offered again and nothing downloads or installs.
  - **Star DSH Go on GitHub** and **Open-source licenses**.

## Permissions

<!-- nav: commonSettings,featuresPermissions -->
`Settings › Permissions` · [Open](dshgo://open/permission)

- **Current chat**: shown when a chat is open; changes that chat only.
- **Default for new chats**: **Read only**, **Workspace write** or **Full access**. Selecting **Full access** asks **Turn on Full access?** first; on the local engine, native new chats and automations run commands and edit files without asking (remote hosts, Web mode, Safe mode and existing chats aren't affected). Switching back leaves already-created chats unchanged.
- System actions follow these permissions too: no asking under full access, otherwise it asks each time. See [System actions](04-phone-control.md).
