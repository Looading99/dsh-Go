# Engine and remote hosts

DSH can run right on this phone (this phone's engine), or on your computer or server with your phone connecting to it. Chats, workspaces and plugins belong to each host.

## This phone or remote

The first time you open the app, choose how to use it:

- **This phone**: installs the runtime on your phone; everything runs on this phone. The option shows the storage and memory it needs.
- **Remote host**: uses DSH on your computer or server, with nothing installed on the phone. Recommended when the phone is short on memory or storage.


## This phone's engine


- **Start**, **Stop**, **Restart**: stopping asks first; both stopping and restarting interrupt active chats.
- **Background running** and **Diagnostics**: see [FAQ](11-faq.md).

## Linux environment


Runs command-line tools such as gh and Python on this phone. This row exists only on HarmonyOS, in the Capabilities group of the settings home; it can be turned on only while the local engine runs.

- The switch is remembered: left on, Linux comes back on by itself each time the local engine starts.
- While Linux is on, the app uses roughly 100 MB more memory. Turning it off gives that back; turning it on again then needs the app reopened.

While it's on, `gh`, `python3`, `python`, `pip` and `pip3` run by the AI in chats on this phone's engine go to this Linux, and so do Python processes that plugins start; run anything else with `linux <command>`, for example `linux sh -c '…'`. `bash`, `git`, `rg` and `node` still run in the app's own command environment. While it's off, those commands report that the Linux environment is off; nothing is installed for you.

Commands in Linux see the chat's workspace at the same paths; when the chat's permission is **Read only**, the workspace is read-only in Linux too. Linux runs one command at a time, and `pip` is slow to start: it can take tens of seconds. Chats on remote hosts don't use this Linux.



Gitee, Huawei Cloud and other mirrors in China always connect directly. The proxy is saved only on this phone, and a change applies to the commands that follow.


## Resume after restart and account notices

If a host restarted while chats were running, an **After the restart** banner appears at the top once reconnected: tap **Resume all** or **Details** to pick which interrupted chats to continue (unselected ones are left stopped). Important DeepSeek account or host notices also appear in a notice card at the top of the shell.

## Workspace index recovery



## Reset the runtime


Deletes data on this phone and reinstalls the runtime, to fix a runtime that won't start. In the dialog:



## Uninstall the runtime



## Switch hosts

Open the chat list and tap the current host's name at the bottom to open **Switch host**, then choose **This phone** or a remote host. With no remote hosts yet, tap **Connect a computer or server**; otherwise tap **Manage remote hosts**.

Tap the icon to the left of the host name for details: remote hosts show their name, connection status and current network path, with an on-demand latency measurement where supported. For this phone, it opens **Local engine**. The host name and dropdown arrow still switch hosts.

<!-- nav: remoteSwitchHost,remoteManageHosts -->
`Switch host › Manage remote hosts` · [Open](dshgo://open/remote)

It's in Settings too:

<!-- nav: commonSettings,commonRemoteHost -->
`Settings › Remote host`

On launch, the app reconnects to the host you used last. To start on this phone every time, turn off **Connect to the last host** on the remote hosts page; saved hosts stay, and you can connect to them by hand any time.

## Add an SSH host

The host needs SSH enabled and DSH installed (`npm i -g @deepseek-ai/dsh`).

1. On the remote hosts page, tap **Add SSH host**.
2. Enter the **Host** and **Username**. **Port** defaults to 22. The name is optional.
3. Sign in with a **Password** or a **Private key**. You can **Import from file**, and add a **Private key passphrase (optional)**. Passwords and keys stay on this phone.
4. **Instance management** defaults to **Managed DSH**: **Start command** defaults to `dsh web`; if you installed DSH with nvm, enter its full path. For an instance you manage yourself, select **Existing DSH** and enter its **Remote DSH port** and **DSH launch token** from its launch URL. **Working directory (optional)** is where new chats start; use an absolute path in existing-DSH mode.
5. Tap **Test connection**. The first time, **Trust this host?** appears: check the fingerprint on the host, and tap **Trust and connect** if it matches.
6. Tap **Save**, then select the host in the list.

In managed mode, testing starts or reuses DSH on the host, and it keeps running afterwards. **Existing DSH** opens an SSH tunnel to the specified port on remote `127.0.0.1`. It never discovers instances, starts, stops or restarts DSH, or reads/writes managed state files. Start the instance yourself first and keep it running. If connection fails, check the port and token; the app never restarts it as a repair. The token stays on this phone, like the password and private key.

Managed mode refuses to replace a live instance whose start command differs or launch log is missing. A rejected token or refused reused port never authorizes a restart either. Check the settings or use **Existing DSH** first. If you really intend to replace the app-recorded instance, choose **Restart managed DSH** in the connection section of Edit host and confirm. This may interrupt other clients and active chats; normal **Test connection** never performs it. Confirmed dead managed processes can still be started automatically.

**SSH compression** is on by default, negotiating compression after authentication. Unsupported servers continue uncompressed. Turn it off in the host form if needed; save and establish a new SSH connection to apply.

To change or delete a host, tap **Edit** next to it to open **Edit host**; **Delete this host** is at the bottom. Deleting removes only the settings, password, key and launch token saved on this phone; DSH and chats on the host stay.

## DSH Remote

No network setup, end-to-end encrypted. Good for computers on another network.

1. Install the remote plugin in the host's DSH and sign in.
2. On the remote hosts page, choose the same sign-in provider you used on that host, for example “Continue with GitHub”, and sign in with the same account. If the page lists no providers and shows only **Sign in in browser**, tap that button.
3. Select an online host. On first connection, check that the identity fingerprint matches the one the host's remote plugin shows, then tap **Trust and connect**.


This version goes through the relay, end-to-end encrypted the whole way, not over LAN, P2P or TURN. Tap the route label on the connection card or beside a Host to see the actual route, connection time and available round-trip latency. Unmeasured values are not shown as zero.

<!-- nav: commonSettings,commonRemoteHost,remoteCompactHistory -->
`Settings › Remote host › Compact history`

**Compact history** is off by default. Supporting DSH Remote Hosts summarize historical tool arguments and output to reduce history transfer; message text, live replies, approvals and original Host records stay unchanged. Switch to another host (or this phone) and back, or restart the app, to apply. The current client and its automatic reconnects retain their original mode to avoid mixing cached history. After turning it off, select the host again and reopen the chat to load full history. Older Hosts continue sending full history; SSH is unaffected.

DSH Remote connects to one host at a time; switching disconnects the previous one. Over DSH Remote: older plugins accept images only while newer ones support chunked file uploads (see [Chat](01-chat.md)), DSH Web doesn't open in the app, plugins can only be turned on or off, and DS Bot and chat log export aren't available. Conversation backups use a separate session-transfer capability, not chat log export.

### Signed-in devices

<!-- nav: commonSettings,commonRemoteHost -->
`Settings › Remote host` · [Open](dshgo://open/remote)

On supported hosts, tap **Signed-in devices** to view phones, desktops, and browsers that have signed in to this host (including the current device, online status, and last sign-in time) and remotely **Sign out** any device you don't recognize.

## Conversation backups and restore

<!-- nav: commonSettings,commonRemoteHost,backupTitle -->
`Settings › Remote host › Conversation backups`

Connect the source Remote host, select a workspace and either one conversation or **Entire workspace**, then tap **Back up to phone**. Switch to the target host, reopen this page, choose an existing target workspace and tap a local backup to restore. Export and import are checked independently against each host; older plugins without the respective capability are identified.

Files and the catalog are encrypted in app-private storage, with the key protected by system secret storage. Uninstalling the app or clearing app data loses these backups. Only complete entries whose length and SHA-256 match are published; interrupting a batch keeps completed entries. Every restore creates a new full snapshot without merging later messages. Attachments, workspace source files and cross-session relationships are excluded.

If a commit disconnects or its outcome is unclear, **Restores to check** keeps the pending record. Connect to the original target with the original Remote device identity and tap **Check**. The server retains results for about five minutes; if unknown, inspect the target first. The app never automatically imports again. After checking, you can acknowledge and clear the pending record; another import may create a duplicate. If history was restored but not attached to the workspace, find the shown conversation ID instead of importing again. Deleting a local backup never deletes conversations on hosts.

Remote currently connects to one host at a time, so copying uses backup-to-phone followed by switching and restoring, rather than simultaneous host-to-host forwarding.

## DSH Web on a Remote host

On HarmonyOS, DSH Web can't open over DSH Remote yet; the web entries say so. Native conversations, workspaces and conversation backups are unaffected.
