# 相对上游的改动

本仓库是 `dsh-Go` 的 Android-only、remote-only 分支（主分支 `main`，已同步上游 `2.4.0` 系远程子集）。本文是**唯一**集中记录相对上游删改、新增与兼容残留的文档；其他文档不重复维护这份清单。

---

## 一、概述

一句话定位：**把 dsh-go 精简为只跑在 Android 上、只连远程主机的 DSH 客户端，并优先适配最新 DSH Host。**

### 一眼看懂差异

| 维度 | 当前状态 |
|---|---|
| **平台与连接** | 只支持 Android；只连接远程主机（SSH / 直连 DSH Web / DSH Relay / 已配对电脑），无本机引擎 |
| **保留的核心体验** | Flutter 原生 UI、DSH 对话、远程外部 Agent / ACP（Claude Code / Codex / `agy acp` / 自定义 ACP 等，含无 DSH 的独立 SSH `agent-host`）、子代理 / Agent 团队 / 预设、模型与辅助模型（含 Gemini API 协议）、加密离线对话与设置备份、插件市场、主题包、分享、通知、终端、工作区、自动化任务、自更新 |
| **语言与包名** | 仅保留简体中文 / English；独立包名 `io.github.ccch1mneyyy.dsh_app.slim`（「DSH Go Slim」），可与原版并装 |
| **主要裁剪** | 非 Android 平台、本机 PRoot/Ubuntu、社区/工坊/宠物/酒馆、Hive 蜂巢、模型渠道互转网关与 App 内 Agent 登录/安装向导、生图生视频、语音、手机操控与 Skydive、Android Shell / ADB 自连、移动端统计、Codex / Claude Code MCP 导入、新对话建议卡、上游 `docs/guide/` 与已删功能设计稿、上游 `.github/workflows/` |
| **新增与强化** | SSH App 内生成 Ed25519 密钥与托管 URL 校验、仅 Agent SSH 主机增强（目录浏览 / 常用目录 / 原生 PTY 终端 / 工作区文件 / 侧边栏 `…` 与 DSH 同款长按菜单 / 分享全链路）、`agy acp` 专项适配（剩余 % 额度 / 512K 上下文上限 / 归档过滤 / 回放补图）、后台状态悬浮胶囊、Markdown 文件链接行号跳转与预览定位、Stellar/Root 自更新 + 独立 GitHub Releases 更新源、开屏动画开关、模型目录权威显示、本地构建提速、精简双语内置指南 |
| **协议策略** | **优先支持最新 DSH Host**（当前面向 `0.4.0-rc.2`）；兼容路径优先走新协议，仅在旧 Host 明确不支持时回退 |

> Shizuku / Root 在本分支**仅作为自更新权限通道**（`设置 › 通用 › 系统权限 › 自更新`），不提供任何命令执行能力。

---

## 二、详述

### 1. 平台、包名与入口

- **仅维护 Android**：iOS、鸿蒙、桌面端与 Web 的平台工程、runtime 实现、平台专属 Dart 模块、桌面窗口 / 托盘依赖以及对应指南与设计稿已删除。共享 UI 中仍保留少量按 OS 名称取文案或降级的旧判断，不再构成可构建平台。
- **独立包名**：默认 `applicationId` 为 `io.github.ccch1mneyyy.dsh_app.slim`（「DSH Go Slim」），可与上游 DSH Go（`io.github.ccch1mneyyy.dsh_app`）并装；Kotlin `namespace` 仍沿用上游的 `io.github.ccch1mneyyy.dsh_app`。`--side` 测试包为 `.slim.test`（「DSH Go Slim 测试」），`--run` 为 `.slim.run`（「DSH Run」）。Flutter `MaterialApp.title` 同步读取 `AppInfo.appLabel`（`--dart-define=DSH_APP_LABEL`，由 `tooling/build-apk.sh` 按轨道注入），使 Android 多任务界面标题与桌面图标名称一致。
- **主分支与 CI**：`slim/android-only` 已扶正为 `main`；上游 `.github/workflows/`（`ci.yml`、`goldens.yml`、`pr-gate.yml`、`release-apk.yml`）已移除，构建入口不再接受 `--no-companion` / `--no-star`。非 Android 或已删功能对应的旧 runtime 测试已清理。
- **首启直达**：不再显示 Welcome 或 Official channels 页面，新装直接进入「远程主机」，相关已读状态不再保存。

### 2. 已移除的功能

- **社区与娱乐**：社区中心、社区论坛、创意工坊；伙伴小屋、门廊与社交、桌面宠物、3D 鲸屿与求 Star 弹窗；酒馆（SillyTavern 兼容）。
- **Hive 蜂巢与外部 Agent 外围模块**：永久移除 Hive / 蜂巢群聊（含 SSH 主机表单「自动加入蜂巢」开关、`joinHive` 字段、主机列表「蜂巢」标签与 `hive.yml` 启动补丁分支；旧配置中的 `joinHive` 会被忽略）、外部 Agent 模型渠道（本地回环协议互转网关）、App 内登录向导与 API Key 管理页、App 内一键安装远端 CLI。**远程外部 Agent / ACP 核心能力保留**（Claude Code、Codex、Antigravity `agy acp`、Gemini/Qwen/OpenCode/Pi 及自定义 ACP，经 SSH 自动托管 `runtime/agent-host` 并支持 `SshDshMode.none` 纯外部 Agent 主机）；DSH 自带的子代理、Agent 团队和 Agent 预设保留。
- **多媒体与语音**：生图、生视频；语音朗读、语音通话、语音输入入口。
- **手机操控与 Skydive**：无障碍服务、悬浮岛与确认界面、手机技能学习、phone MCP、不打扰模式虚拟屏与特权通道、手机操控 operator、相关设置/权限页、评测工具与只服务手机操控的系统输入法诊断（IME 证据采集）；Skydive 原生剩余代码（实时画面、悬浮窗、WebRTC/H.264、投影 Activity/Service 等）一并移除。
- **MCP 配置导入**：移除原有的「从 Codex / Claude Code 导入 MCP」入口、界面（`mcp_import_sheet.dart`）、`dsh_client` API/模型（`mcp_import.dart`、`scanMcpImports`、`importMcpServers`）、`mcp_trace.dart` 与 Relay 端点（`connectors/scanImports`、`connectors/importServers`）、21 个 `mcpImport*`/`mcpBlocked*` 文案及对应测试。
- **起始页建议卡**：移除新对话页四张建议卡（看看工作区、写个小脚本、新建项目、讲讲 Git）、下方灯泡 tip 行及「设置 → 界面 → 起始页 → 聊天建议」开关与保存值。
- **移动端匿名统计**：Dart 采集 / 账本 / 上报、隐私页开关、首启和升级提示中的统计说明、Android `UsagePlugin`、已删平台的 usage channel，以及 bridge 的 token / 插件计数和 `/dsh-go/v1/usage/collect` 路由。
- **多语言精简**：仅保留简体中文和 English。删除日语、俄语、西班牙语、韩语的 Flutter 文案与多平台本地化资源；设置只提供「跟随系统 / 简体中文 / English」，旧选择回落到「跟随系统」，不支持的系统语言回退到 English。

### 3. 本机运行环境与原生设施

- **移除本机引擎**：PRoot / Ubuntu 运行环境、内置 DSH 引擎、本机 Web、安全模式、引擎管理页与 root 终端已删除。`HostKind.local` 仅作为「尚未选择远程主机」的占位，不是可切换模式；依赖本机运行环境的入口与旧数据不做迁移。
- **移除 Android Shell 与 ADB 自连**：Android Shell 页面、开关、风险提示、Shizuku / Root 命令执行链和 `android_shell` 工具已删除；ADB 后端与配对 UI、自更新本机 ADB 路线与端口输入、后台 ADB starter / 配对通知 / 密钥存储，以及 `libadb-android`、Conscrypt、BouncyCastle 依赖与对应清单项一并移除。
- **Android 原生与 bridge 裁剪**：Android 原生删除 companion、pet、speech、voice 代码及测试与 `DshService`（保留更新、分享、通知）；bridge 删除 companion、speech、agents、hive 和 usage 路由 / 计数，保留 inventory、exec-hosts、terminals、native protocol、plugin-config、session-deletion 等路由。
- **死路径与资源清理**：删除 Android SAF 文档提供者（`DshDocumentsProvider`、`files/saf` 及测试、Manifest provider、FileProvider rootfs 映射）；删除「增强保活」设置段、`BackgroundProtection` 模型及对应 `dsh/runtime` 通道（`AndroidBackgroundProtection` 仅保留远程后台定位权限查询）；清理大量无引用 Android 字符串资源和 Flutter l10n key。

### 4. 新增功能与行为调整

- **SSH 网络详情精简**：`RemoteNetworkDetailsSheet` 对 SSH 主机隐藏无意义的「当前路径 / 连接耗时 / 往返延迟（RTT）」占位项与说明文案，改为展示 SSH 地址（`user@host:port`）、实例管理模式与 SSH 压缩状态；DSH Remote 路径检测与测量保持不变。
- **设置概览卡精简**：移除 `SettingsOverview` 中重复的底部 `OverviewFooter` 与分割线（不再双显「远程主机 · 已连接」）；已连接时主体副标题按 `carrier.hostVersion` → `webBootProvider` → `bridgeInventoryProvider` 顺序附加 `· DSH <版本号>`（无额外请求，未连接或版本未知时不显示）。
- **SSH 托管启动 URL 校验**：托管模式解析启动与复用日志中的 URL 时仅放行 `http://` 且 host 为 `127.0.0.1` / `localhost` / `::1`；遇 `https://` 或非回环地址（如远端 `web` profile 配了 `publicUrl`）时直接拦截并给出排查提示（不泄露 token），不再误转发到错误端口报 `Connection reset by peer`。
- **SSH 生成 Ed25519 密钥**：SSH 主机新增「生成密钥」登录方式（与密码、导入私钥、免凭据共 4 态）；私钥仅写入手机安全存储，不显示、不导出，页面只提供可复制 / 分享的公钥，App 不改主机文件；并保留远程主机页无本机引擎语义的简洁文案（「只需远端开启 SSH 并安装 DSH」、「关闭后启动时不自动连接」）。
- **仅 Agent SSH 主机增强（`SshDshMode.none` / `hasDsh == false`）**：
  - 顶部状态胶囊接入 `watchHostStatus`，与侧边栏 SSH 链路状态实时一致，断线时展示名回退 `knownAgentsProvider`（不裸露 `acp:agy`）；`activeHostHasNativeDshProvider` 对 `SshDshMode.none` 恒返回 `false`，修复无原生 DSH 时侧边栏 DSH（`acp:dsh`）引擎切换与胶囊高亮。
  - **SSH 图形化目录浏览与常用目录**：新增 `SshDirectoryBrowser` 复用已认证 SSH 连接列目录/新建文件夹，直接复用现有 `DirectoryBrowserPage`，并通过 `agentSavedFoldersProvider` 按主机持久化保存常用目录，与外部 Agent 历史目录共同用于新对话 `cwd`。
  - **SSH 原生 PTY 终端**：给 `SshTransport` / `IsolatedSshTransport` 补齐 `dartssh2` `xterm-256color` 交互式 PTY 通道，新增 `SshTerminalBackend` 接入 `TerminalPage`（支持多页签、自动落位当前对话目录与 128 KB 回放缓存），并在「全部功能」放开「终端」入口。
  - **外部 Agent 工作区文件与无 DSH 门禁收口**：接通 `workspaceSourceProvider` / `workspaceRootProvider` / `artifactFilesFor` 对 `agent-workspace:` 的路由（`_WorkspaceCarrier` 兼容 `workspace_wire.dart` 的 0.4.0-rc.1 `location: {path}` 参数形状）；`runtime/agent-host/lib/agents/workspace-files.js` 区分目录浏览/搜索（`list`/`search` 仍严格限 `cwd` 内并过滤隐藏/敏感项）与显式单文件预览（`stat`/`read`/`readBytes` 允许预览工作区外与普通点目录文件，如 `.github/`、`.agents/`、`/tmp/`、各 Agent 产物目录，同时仍按真实路径禁止 `hostOwned`、`.ssh`/`.gnupg`/`.aws`/`.kube` 及 `.env*`/私钥/证书/凭据文件名）；客户端 `ArtifactErrorKind` 穷举映射全部文件错误码，未覆盖错误回退为明确的「出现未知错误（含安全错误码）」而非模糊的「没能完成，再试一次」。`engineSettingsProvider` / `pluginInventoryProvider` / `dsBotProvider` / `timeline_actions` 对 `!hasDsh` 短路避免静默请求占位地址；设置页隐藏纯 DSH 引擎入口（模型提供商、权限、个性化、联网搜索、插件、引擎参数），各子页与 `FeatureOffline` / `dshWebAccessProvider` 补齐 `hasDsh` 门禁与明确提示。
- **移动端界面细节优化**：聊天 `+` 面板在 Android 端将「粘贴图片」并入顶部 4 列圆角瓷砖（`相册 / 拍照 / 文件 / 粘贴图片`），消除孤立小芯片；「备份与恢复应用设置」与「插件市场免责声明」已随 `#4728` 分别统一为 `FieldSheetFrame` 底部弹层与 `showConfirm` 双按钮确认框，窄屏排版与全 App 保持一致。
- **已同步上游 `#4644` 精选能力（Android 远程子集，P0 + P1 + P2）**：
  - 协议与远程连接：SSH Isolate 后台连接与 5 分钟后台保活租约、共享登录 Cookie 复用、直连 DSH Web 服务器与启动链接粘贴、DSH Remote 传输偏好与「蜂窝网络仅用 Relay」、AES-GCM 加密离线对话备份与只读阅读/搜索、应用设置 JSON 备份（不含密钥与启动命令）、DSH 远程待处理收件箱、WebView 登录 Cookie 落盘与导出/健康诊断。
  - 聊天与交互：长消息折叠、上一条提问快捷导航、生成中默认排队发送、消息分叉 UI（保留 RC2 `turn-tail` 门禁）、Android 剪贴板图片粘贴、无 Companion 轨迹搜索、DSH Bot 附件与审批、DSH-UI 柱状图标签与单值滑块弹窗输入、终端文本选择复制与输入法归属修正。
  - 插件、外观与设置：插件配置 `visibleWhen` 与原子模型绑定、官方市场缓存回退、插件 SDK `draft.replace` 与 60 字分段/环形状态条、通知 `hideDetails` 脱敏、最近任务隐私与隐藏开关、壁纸 25 MB / 主题字体 32 MB 预算、会话图片快捷方式（`pinChat`）、触感强度档位、紧凑列布局与设置搜索历史清理、本机账号昵称/头像外观编辑。
  - 明确跳过：上游明文 SAF 备份、外部 ACP 会话别名、`googleVertex` 协议、本地引擎与 `DSH_REMOTE_ONLY`/`DSH_REMOTE_CHAT` 开关架构、创意工坊/社区/宠物/酒馆/语音/手机操控与非 Android 平台代码。
- **已同步上游 `f23b35dda..641c17b2d` 适用子集（`#4709` / `#4714` / `#4728` C1–C5 / `#4736` / `#4749` / `#4751` / `#4754`）**：
  - 远程与外部 Agent 稳定性：`agent-host` 远程大会话边界分页（`fitWindow`）与 512 KB 分块传输防无限重连（`#4749`）；禁止工作区/指令/图片接口越权读写主机数据目录（`host-owned.js`）、DSH 凭据补 `version: 1` 自动修复与快速切换主机防竞态（`#4736` 子集）；外部 Agent 连接态显示「正在打开对话」防误报休眠、30 秒接入超时可重试（流式历史持续到达不误判超时）与空闲回收新增「永不」（`#4751`）。
  - 文件预览与原生样式：共用预览增强（`PreviewOrigin` / `PreviewArrival`、`table_view` 按行数收高、HTML 源码语言标为 `html`，保留本分支行号定位与 Markdown 源码切换）+ 草稿/DSH/外部 Agent 文件卡片点开即预览（放行 `.dsh-go/uploads/<file>` 单文件只读）与配对电脑运行中 DSH 自动补连（`#4709` 非 Hive 子集 + `#4714`）；`ActionCapsule` 统一远程待处理收件箱（支持点开在线外部 Agent）、轨迹搜索与会话详情工具行（保留本分支 `+` 面板顶部 4 列粘贴图片瓷砖，`#4754`）；列表滚动中横滑宽表格/代码块防误拉出侧栏（`SidewaysFirst`）与宽表格首列收窄/卡片表格右侧渐隐（`#4728` 独立阅读修复）。
  - 全 App 弹窗、提示条、弹层化与双语文案精修（`#4728` C1–C5）：引入 `AppMessenger` 毛玻璃悬浮提示条（含 `ClearOfNotices` 避让输入框）、`showConfirm` / `ConfirmDialog` 统一确认框、`LiquidPop` 弹入/退场动效、`ActionDialog` / `TextSheet`、`DiscardGuard` 未保存离开拦截与全 App 弹层点纱罩取消；重构聊天/抽屉/会话/远程主机（含 `EditComputerSheet` 与 `SessionBackupPage`）/插件/模型/账号（`AccountAppearanceSheet` 替代旧 `AlertDialog`）/设置备份（`FieldSheetFrame`）等交互，同时三方合并中英文 l10n 并完整保留本分支 `usage_sheet` 权威模型显示、`agent_session_list` / `agent_drawer_actions` 侧边栏 `…` 与长按管理、`ssh_host_form` 4 态认证/Ed25519 生成密钥、`network_details_sheet` SSH 隐藏 RTT、`settings_screen` `hasDsh` 门禁及所有 slim 文案定制。
  - 明确跳过：`#4691`/`#4696`/`#4708`/`#4713`（CI 与非 Android）、`#4709` Hive 产出协议、`#4736` 桌面互控与 Hive 模型菜单、`#4728` C6（上游自更新面板与版本号/Kotlin 更新弹窗改动，保留本分支精简 `update_sheet` 与 Root / Stellar Shizuku 路线）。
- **外部 Agent / ACP 增强与 `agy acp` 适配（需持续留意上游与 `agy` 改动）**：
  - **额度与 512K 上下文上限**：`agent-backends.mjs` 放宽 `agy usage --json` 超时（`10s → 25s`）并改用 `args.indexOf("acp")`；`AgentChatController` 新增 45s 节流/并发去重 `refreshRateLimits`（会话挂载、回合结束、打开模型/用量弹窗自动刷新）；修复 `AgentConversationPanel` `hasUsage` 漏判 `capabilities.rateLimits`；共享组件 `AgentRateLimitsGroup` 在「选择模型 / 用量 / 对话详情」统一按分组展示**剩余 %**、重置时间与进度条；针对 `agy acp`（实测 `1.6.7`）上报物理 1M（`1048576`）但约 512K 自动压缩的限制，客户端 `effectiveAgentContextMax`（`agyAutoCompactContextCeiling = 512000`）按 `512K` 计算 `acp:agy` 进度条。
  - **已归档过滤、历史回放补图/用量与 ACP 真实耗时记录**：针对 `agy acp` `session/list` 不过滤归档、`session/load` 丢弃用户图片与步数/token 用量、且 ACP 回放本身不含时间戳导致 `AcpTranslator` 统一打成当前时刻（显示 `<0.1 秒` / `0:00`）等问题：
    - `runtime/agent-host/lib/agents/catalog-filter.js` 读取本机 `~/.gemini/antigravity-cli/annotations/<id>.pbtxt` 过滤 `archived:true` 会话；
    - `runtime/agent-host/lib/agents/agy-replay-images.js`（`enrichAgyReplay`，由 `hub.js` 在 `acp:agy` resume 时调用）从 `transcript_full.jsonl` 与 `.user_uploaded/` 严格限目录安全补齐缺失的用户图片 `ImageRef`，并还原准确的逐 `PLANNER_RESPONSE` 步数、token 用量及 `context.usage` 回退（不基于 `created_at` 捏造耗时；若未来原生下发则自动跳过）；
    - `runtime/agent-host/lib/agents/acp-turn-timings.js`（`<dataRoot>/acp-turn-timings.json`）在 Host 侧持久化经由 `agent-host` 实时跑过的 ACP 回合真实起止毫秒，后续 `session/load` 回放优先还原准确耗时，未命中的历史回放回合则诚实标记 `untimed: true`（客户端 `TurnTrace.timed = false`，脚注显示「耗时未知」、概览用时显示 `—`、分享统计跳过虚假耗时）。以上均属临时本地适配，需持续留意上游 `ccch1mneyyy/dsh-Go` 与 `agy acp` 新版原生支持。
  - **侧边栏「…」管理、DSH 同款长按菜单与分享全链路**：补齐外部 Agent「全部对话」右侧 `…` 菜单——按 `(host, sshTarget, backendId)` 持久化本机文件夹与置顶、按后端能力动态展示多选底栏（移到文件夹 / 置顶 / 归档或隐藏 / 仅 Claude 删除）、有 `createdAt` 时提供排序、「已隐藏」收进管理页、`acp:agy`/`acp:dsh` 提供只读「已归档」列表（`agent-host` 支持 `?archived=1`）。单行长按由旧 `AlertDialog` 升级为 DSH 同款底部菜单（`置顶 / 重命名 / 移到(其他)文件夹 / 分享 / 多选 / 归档 / 从列表隐藏 / 永久删除`，不可用项置灰并说明原因）。同步打通外部 Agent 分享链路：`AgentShareScope` / `shareAgentConversation` 补全 `AgentTranscript` 图片并接通 `agentImageProvider`（预览卡片、导出图片、链接与文件全链路可用），`ShareQuestion` / `ShareCard` / `SharePicker` / `ConversationExport` 剥离 `Attached file: <path>` 并复用聊天页 `FileCard` 渲染附件卡片。
  - **SSH 上传加固**：`AgentHostLink._upload` 上传 `agent-host` 压缩包改用非登录 shell（`login: false`），避免远端登录 profile（如 WSL `/etc/profile.d` 调用未重定向 stdin 的 Windows `.exe`）吞掉标准输入导致 `.tgz` 损坏。
- **后台状态悬浮胶囊**：在「设置 → 通知 → 悬浮状态胶囊」新增轻量原生 Android 悬浮状态胶囊（默认关闭，需 `SYSTEM_ALERT_WINDOW` 权限），仅在 App 退到后台且 DSH 或外部 Agent / ACP 有活跃回合时自动显示（`StatusOverlayPlugin` / `StatusOverlayWindow` + `status_overlay.dart` / `status_overlay_host.dart`）；采用 `224dp` 固定宽度、`Choreographer` 驱动的无缝首尾循环滚动（`SeamlessMarqueeView`，拖动不停滚）、实时秒表与右侧一键急停按钮，支持长按拖动记忆位置、点击切回 App、以及「触摸穿透模式」（`FLAG_NOT_TOUCHABLE`，隐藏急停按钮且不挡控屏）与 8 秒预览。
- **Markdown 文件链接行号解析与预览定位**：
  - 链接解析层（`resolveWorkspaceLinkTarget` / `splitWorkspaceLinkLocationSuffix`，参考 Codex / VS Code / Zed）统一支持 `:line`、`:line:col`、`:line-endLine`、`:line–endLine`（en-dash）、`:Lline[-LendLine]`、尾随 `:`、`.ext(line[,col])` 与 `#L...` / `#line,col` 锚点，兼容相对/绝对路径（含 `./foo.dart:42`、`foo.dart:42`、`Makefile:5`）、`file://`（含 `file:///C:/...` 盘符还原）与 Windows 反斜杠路径（`windows_markdown_paths.dart` 保留 `\.` 转义保护），并保留字面 `%3A`、时间戳文件名及 URI scheme 安全拦截。
  - 预览页（`ArtifactPreviewPage` + `preview/line_target.dart` + `CodeBlock`）：代码/纯文本支持深行号窗口化加载（`>350` 行从目标行前 80 行起读，顶部按需「加载前面内容」，越界自动回退第 1 行）、路由转场与滚动停稳后的持续柔高亮 + 左侧 3dp 主色竖条 + 1400ms 柔亮呼吸脉冲（遵循减少动效），并以 `StrutStyle(forceStrutHeight: true)` 锁定中英文混排行高解决左侧行号累积错位；Markdown 文件默认保持渲染态，按顶层块与单条无序/有序列表项精准定位高亮（含 YAML front matter 卡片），右上角新增「源码 / 渲染」一键切换。
- **本地构建与内存优化**：关闭 `BuildConfig` 改由 `AppIdentity`（仅依赖 `applicationId`）提供自更新包名常量，避免 `versionCode` 变更击穿 Kotlin/Java 编译；`--dart-define=DSH_APP_VERSION` 仅传版本名（`versionCode` 由 `AppDetailsChannel` 运行期读取）；`--side` 放开 `--debug` / `--profile`、默认使用稳定 dev build number `1900000000`（可用 `-n auto` 恢复分钟号）并关闭 V1 JAR 签名以保活 Flutter/R8 增量缓存，`dev-run.sh` 新增 `--side` 热重载；Gradle 调整为 `-Xmx2048m` + G1GC、`workers.max=4`、`kotlin.compiler.execution.strategy=in-process` 与 5 分钟空闲自动退出（本地默认保留 warm daemon，CI 或 `--stop-daemon` 立即停用）。
- **轻量化版本号通道**：版本号改由 `AppDetailsPlugin`（`dsh/app_info`）提供，不再借用 `UsagePlugin`。
- **模型权威显示**：首页与输入栏模型胶囊、会话概览和自动化任务编辑页共用 `ModelChoice / resolveModelChoice`——目录无可用模型时显示「暂无可用模型」；显式选择不在目录时显示「模型名 · 不可用」并隐藏思考深度；目录未确认时保留会话记录的选择名；模型胶囊、选择弹层、回复时间行、分享卡片与 Bots 页统一按目录显示模型名，内置渠道继续短写，自定义渠道按目录原名显示（不改大小写、不剥前缀），回复时间行目录未命中时回退原名。
- **直接 Root 与自更新**：新增直接 Root 自更新通道（需已 root，`su` 由 KernelSU / Magisk / APatch 提供，实际 UID 0）；Shizuku 与 Root 都按已校验的 App 私有目录 APK 快照路径调用 `cmd package install`（兼容 Android 16，不再使用 `-S <size> -` 标准输入）；Shizuku 路线改按存活 Binder + 已知管理器包名（含原版 Shizuku、Stellar `roro.stellar.manager`、Sui）识别可用状态，并同时接受 `uid 2000`（Shell）与 `uid 0`（Root 启动的 Stellar/Shizuku）；原依赖本机 `host-root` 的 `RootAccessGate` 已删除。更新面板已精简（更新内容可折叠、Shizuku 状态单行、错误码/授权/刷新按需出现、「导出安装包」仅失败后出现、「跳过此版本」收进「更多」），点「安装」后不再弹原生确认弹窗。
- **独立更新源**：应用内更新改为读取本 fork 的 GitHub Releases（`Looading99/dsh-Go`），顺序为 release 附件 `update.json` → GitHub API → 公共加速镜像（`ghfast.top` / `gh-proxy.com`），不再默认读取上游 `dl.chimneys.ai`（仍可通过 `DSH_UPDATE_MIRROR` / `DSH_UPDATE_FEED` 覆盖）。
- **开屏动画开关**：启动画面新增「开屏动画」开关（默认开）；关闭后冷启动停在图标或自定义画面第一帧，App 就绪即收起。
- **通知与文案**：通知标题与按钮去掉原手机操控无障碍归属用的 `[DSH] ` 前缀；后台运行页步骤文案由「引擎运行中」通知改为「远程连接」通知。
- **内置精简指南**：`dsh-go-guide` 改为 App 内手写（`app/assets/skills/dsh-go-guide/` 的 `SKILL.md` + `zh.md` / `en.md`），仅覆盖当前 Android 远程客户端；「问 AI」直接发送对应语言的这份指南。`dsh-go-support` 及旧 `guide_sync.py` 同步流程已移除，`dsh-go-plugin` / `dsh-go-ui` 已清理旧运行时和建议卡说明。

### 5. DSH Host 兼容性与 0.4.0-rc.2 适配

本项目采用**新协议优先**策略：兼容路径优先按最新 DSH Host 协议请求，仅在旧 Host 明确拒绝或接口不存在时回退。

- **`0.4.0-rc.2` 核验**：相对 `0.4.0-rc.1` 无服务端 API / 事件 / 投影 / Relay 协议变化，客户端直接兼容；已移植 RC2 `turn-tail` 的分支门禁规则（`forkPointAfterReply`：尾部 tool/retry 与 error 结束的回复仍可分支，仅缺少收尾文本、运行中回合或 `interrupted` 回合结束禁用分支）。

- **会话历史**：兼容 Host `0.3.0-rc.3` 移除 `session/page`。`dsh_client.history()` 优先读 `session/events`，不存在时回退 `session/page` 并缓存结果；Relay 允许列表同时保留两者。
- **`workspaceFiles` `location` 优先**：Host `0.4.0-rc.1` 将 `list` / `read` / `readBytes` / `stat` / `changes` 的顶层 `path` 改为 `location: { path, hostId? }`（要求绝对路径）。`workspace_wire.dart` 优先使用 `location` 形状（相对路径按会话 `cwd` 解析），仅在旧 Host 以 `gateway/arguments-invalid` 明确拒绝时回退平铺 `path` 并按连接缓存；`changes` 流遇拒绝会自动重开。文件浏览错误提示仅在真正的方法不可用时提示“不支持浏览文件”。
- **RC1 低风险 API 对齐**：`JobInfo` 增加 `description` / `attached` 并在 `watchJobs` 过滤前台 `attached: true` 任务（任务页优先显示 `description`）；`SessionProjections` 增加 `executionDirectory`（优先取 `workingDirectoryHost.cwd`）；`ClientWorkspaceSource.search` 优先走 `workspaceFiles/search`（`location` 优先，拒绝时回退无 `location`，缺失时再回退 `fileReferences/list`）；DSH Relay 端点允许列表补齐 RC1 读/流/写端点；bridge `subprocess.js` 放行 `-o ConnectTimeout=<n>`。
- **已移植的 10 项 RC1 功能**：
  1. 队列恢复（`session/resumeQueue`：`cancel()` 在 0.4+ 保留队列，`sendNow()` 与输入栏播放键原样唤醒队列）。
  2. 可续聊子代理单独选模型（`subagents/selectModelByUser`，不改全局默认）。
  3. 后台任务标题优先显示 `job.description`。
  4. 会话内容流式搜索（优先 `session/searchStream` + 续页，仅流端点缺失时回退 `session/search`）。
  5. 提问卡片阻塞超时倒计时与挂起（`userQuestions/watchTimeout` / `holdTimeout`）。
  6. 插件详情按需查看本地化说明 / README（`pluginManager/readBundleDetail`）。
  7. 根会话模型菜单「团队模式」开关（`model_team_option.dart`）。
  8. 「辅助模型」设置页与目录刷新事件（`auxiliary_models_page.dart`、`ModelCatalog.auxiliarySlots`）。
  9. 定时任务增强（`schedule/create` 新优先、每次新建对话与最小间隔 `deliveryLimits`、编辑前 `viewSchedule`、暂停/恢复、`deleteInactive`、`executionActive`/`deliveryFloorEndsAt` 保护与倒计时）。
  10. Gemini API 协议（`ProviderApi.googleGenerativeAi` / `google-generative-ai`：按 Host `llm-pi-ai` schema 宣告动态显示 `Gemini` 协议，发现模型不回退 `/v1`，`normalizeBaseUrl` 剥离 `/models`，模型配置页仅提供 `minimal`/`low`/`medium`/`high`/`xhigh` 五档且隐藏 `off`/`max`，编辑时无 `apiKeyEnv` 强制填 Key，保留 `compat` 等未知字段）。
- **明确未移植**：MCP 多工具扫描导入、Git Worktree UI、远端多目录与远程执行主机 UI（Gemini 本机 runtime / 外部 Agent 通道随本机引擎一并移除，仅移植远程 Host 客户端适配）。

### 6. 兼容残留与文档边界

- `services/share-worker` 保留 `/api/usage/*` 接收端，仅用于兼容仍在报送的上游客户端；本 fork 不上报。
- 部分上游主题 / 插件字段与 `ui.json` 旧条目仍可解析，但未消费部分不再产生可见效果；插件 `emptyState.starters` 协议字段仍在，客户端不再渲染建议卡。
- 架构与代码位置见 [architecture.md](architecture.md)；用户使用说明以 App 内置双语指南（`app/assets/skills/dsh-go-guide/{zh,en}.md`）为准，上游 `docs/guide/` 已整体移除。
- `docs/design/` 仅保留仍对应当前源码的 16 篇设计稿（见 [architecture.md](architecture.md) §5）；已永久删除功能对应的上游设计稿与目录均已清理（`docs/release.md`、`docs/testing/device-probes.md`、`docs/pets/`、`docs/live2d/`、`docs/forum/`、`docs/ops/`、`docs/guide/` 以及 `docs/design/` 中的 `agent-hive` / `companion*` / `pets` / `whale-island` / `workshop` / `roleplay` / `voice-speech` / `usage-metrics`）。
