# 相对上游的改动

本仓库是 dsh-go 2.3.3 的 Android-only、remote-only fork。本文集中记录相对上游删除的功能、改变的行为和有意留下的兼容残留；其他文档只说明当前功能，并引用本文。

## 当前保留范围

- 只做 Android，只连接远程主机（SSH、DSH Relay、已配对电脑）；没有本机 DSH 引擎。
- 保留 Flutter 原生界面、DSH 聊天、子代理 / Agent 团队 / 预设、插件市场、主题包、远程主机、分享、通知、终端、工作区、自动化任务和更新。
- Shizuku / Root 只作为自更新的权限通道；设置 › 通用 › 系统权限 的「自更新」分组只查看授权状态、请求授权，不提供命令能力。

## 平台与入口

- 只构建和维护 Android。iOS、鸿蒙、桌面端和 Web 的平台工程、runtime 实现、平台专属 Dart 模块、桌面窗口 / 托盘依赖以及对应指南与设计稿已删除。共享 UI 中仍保留少量按 OS 名称取文案或降级的旧判断，但它们不再形成可构建或发布的平台。
- Android applicationId 改为分支自己的 `io.github.ccch1mneyyy.dsh_app.slim`，桌面名称「DSH Go Slim」，可与上游 DSH Go（`io.github.ccch1mneyyy.dsh_app`）并装；Kotlin namespace 仍是上游的 `io.github.ccch1mneyyy.dsh_app`。`--side` 测试包为 `.slim.test`（「DSH Go Slim 测试」），`--run` 为 `.slim.run`（「DSH Run」）。
- 首启不再显示 Welcome 或 Official channels 页面，新装直接进入「远程主机」；相关已读状态不再保存。
- SSH 主机新增 App 内生成 Ed25519 密钥（「生成密钥」登录方式）：私钥只进手机安全存储，不显示、不导出，页面只给可复制 / 分享的公钥；密码和导入私钥保留，App 不改主机文件。

## 已移除的功能

- 社区中心、社区论坛和创意工坊。
- 伙伴小屋、门廊和社交，桌面宠物，3D 鲸屿与求 Star 弹窗。
- 酒馆（SillyTavern 兼容）。
- 外部 Agent 后端（Claude Agent、Codex、Antigravity、OpenCode、Qwen 等）、模型渠道与 Hive / 蜂巢；DSH 自带的子代理、Agent 团队和 Agent 预设保留。SSH 主机表单的「自动加入蜂巢」开关、`joinHive` 配置字段、主机列表的「蜂巢」标签和 `hive.yml` 启动补丁分支也已删除；旧配置里的 `joinHive` 会被忽略。
- 生图、生视频。
- 语音朗读、语音通话、语音输入入口。
- 手机操控整体移除：无障碍服务、悬浮岛与确认界面、手机技能学习、phone MCP、不打扰模式虚拟屏与特权通道、手机操控 operator、相关设置/权限页与评测工具全部删除。只服务手机操控的系统输入法诊断（IME 证据采集）也一并移除。
- Skydive 原生剩余代码（实时画面、悬浮窗、WebRTC/H.264、投影 Activity/Service 等）一并移除，不再保留与手机操控耦合的 native 部分。
- 新对话页的四张建议卡（看看工作区、写个小脚本、新建项目、讲讲 Git）、下方灯泡 tip 行，以及「设置 → 界面 → 起始页 → 聊天建议」开关及其保存值。
- 移动端的匿名使用统计：Dart 采集 / 账本 / 上报、隐私页开关、首启和升级提示中的统计内容、Android `UsagePlugin`、已删除平台的 usage channel，以及 bridge 的 token / 插件计数和 `/dsh-go/v1/usage/collect` 路由。
- 界面语言只保留简体中文和 English：删除日语、俄语、西班牙语、韩语的 Flutter 文案和 Android / iOS / 鸿蒙 / macOS 本地化资源；设置只提供跟随系统、简体中文、English，已保存的这四种旧选择回到跟随系统，不支持的系统语言回退 English。

## 本机运行与原生设施

- 手机上的 PRoot / Ubuntu 运行环境、内置 DSH 引擎、本机 Web、安全模式、引擎管理页和 root 终端已移除。`HostKind.local` 只是尚未选择远程主机时的占位，不是可切换的本机模式；依赖本机运行环境的入口与旧数据不做迁移。
- Android Shell 整体移除：页面、开关、风险提示、Shizuku / Root 命令执行链路和 `android_shell` 工具都已删除。Root / Shizuku 只保留为自更新的权限通道，归入 设置 › 通用 › 系统权限 的「自更新」分组（不再有独立页面）。
- ADB 自连整体删除：Android Shell 的 ADB 后端与配对 UI、自更新的本机 ADB 路线与端口输入、不打扰模式的后台 ADB starter / 配对通知 / 密钥存储都已移除；同时移除 libadb-android、Conscrypt、BouncyCastle 依赖和对应清单项。
- 新增直接 Root 支持（需手机已 root，`su` 由 KernelSU / Magisk / APatch 提供）：自更新安装可用 Root 通道（实际 UID 0，安装校验通过、位于 App 私有目录的本应用 APK 快照）；Root 自更新按快照路径调用 `cmd package install`，因为 Android 16 的该命令不再接受旧代码使用的 `-S <大小> -` 标准输入写法。原依赖本机引擎 `host-root` 插件的 `RootAccessGate` 门禁已删除。
- 本机运行环境相关的死路径/死文案已清理：Android SAF 文档提供者（`DshDocumentsProvider`、`files/saf` 及测试、Manifest 的 provider、FileProvider 的 rootfs 映射）删除；「增强保活」设置段、`BackgroundProtection` 模型和 `dsh/runtime` 的 backgroundProtection / setBackgroundProtection / openBackgroundProtectionSettings 通道删除，`AndroidBackgroundProtection` 只保留远程后台定位的权限查询。Android 中英字符串资源首轮删除 158 个无引用 name，本轮手机操控 / Skydive 移除后再删 166 个；Flutter l10n 首轮删除 265 个无引用 key，本轮再删 645 个，收尾清理后再删 57 个不可达 key，现为 71 parts / 5611 keys；另有只属于已删平台或旧运行时的内容一并清掉。

## 行为变化与兼容残留

- 版本号改由轻量 `AppDetailsPlugin`（`dsh/app_info`）提供，不再借用 `UsagePlugin`。
- 模型选择显示以当前权威目录为准：宿主默认模型或会话选过的模型不在可用目录中时，不再以模型名冒充当前模型。新对话在目录没有可用模型时显示「暂无可用模型」；已有会话或显式选择缺失时显示「模型名 · 不可用」并隐藏思考深度；目录尚未确认时只保留会话记录的选择名。首页与输入栏的模型胶囊、会话概览和自动化任务编辑页共用这套状态。
- 会话历史兼容 Host 0.3.0-rc.3 起对 `session/page` 的移除：`dsh_client.history()` 优先读 `session/events`，接口不存在时回退旧 `session/page` 并记住结果；DSH Relay 的端点允许列表同时保留两者。这修复了在 0.4.0-alpha.1 Host 上「一轮完成」通知因历史读取 404 不出现的问题。
- 适配 DSH Host 0.4.0-rc.1 的 `workspaceFiles` 参数变更：`list` / `read` / `readBytes` / `stat` / `changes` 的顶层 `path` 改为 `location: { path, hostId? }`，且 `location.path` 必须为绝对路径。客户端**优先按新 `location` 形状请求**（相对路径按会话 `cwd` 解析），仅在旧 Host 以 `gateway/arguments-invalid` 明确拒绝该参数形状时回退旧形状并按连接缓存；`changes` 流遇到同样的形状拒绝会在当前连接内重开。文件浏览的错误提示不再把所有 `gateway/*` 都显示成“这个连接不支持浏览文件”（仅真正的方法不可用才这样提示）。
- 补齐 DSH Host 0.4.0-rc.1 兼容（本项目优先支持 DSH 最新版本，新增兼容路径优先走新协议再回退旧协议）：`JobInfo` 增加 `description`/`attached` 并在 `watchJobs` 过滤前台 `attached: true` 任务（任务页标题优先显示 `description`）；`SessionProjections` 增加 `executionDirectory`（优先取 `workingDirectoryHost.cwd`）；文件搜索 `ClientWorkspaceSource.search` 改用 `workspaceFiles/search`（优先传 `location: {path, hostId?}`，旧 Host 拒绝 `unexpected "location"` 时回退无 `location` 形参，接口不存在时才回退 `fileReferences/list`）；DSH Relay 端点允许列表补齐 RC1 读/流/写端点；bridge 的 `subprocess.js` 放行 DSH 0.4 的 `-o ConnectTimeout=<n>`。
- 移植 DSH Host 0.4.0-rc.1 选定功能：队列恢复（`session/resumeQueue`，`cancel()` 在 0.4+ 保留队列、`sendNow()` 与输入栏播放键原样唤醒队列）；可续写子代理单独切换模型（`subagents/selectModelByUser`，不改全局默认）；根会话模型菜单新增「团队模式」入口；会话搜索优先走 `session/searchStream` 并支持「更多」续页（仅在流端点缺失时回退 `session/search`）；提问卡片支持阻塞倒计时与「暂停倒计时」（`userQuestions/watchTimeout` / `holdTimeout`）；插件详情按需查看本地化说明/README（`pluginManager/readBundleDetail`）；新增「辅助模型」设置页（`ModelCatalog.auxiliarySlots`）；定时任务支持 `schedule/create` 新建（仅缺失时回退旧会话创建流程）、每次新建对话目标与最小间隔提示、暂停/继续、清除已结束任务及 `executionActive`/`deliveryFloorEndsAt` 状态展示。未移植 Gemini API 协议、MCP 多工具扫描导入、Git Worktree 与远端多目录执行环境；同时已移除原有的「从 Codex / Claude Code 导入 MCP」入口、界面、`dsh_client` API/模型、Relay 端点及对应文案。
- Android 原生删除了 companion、pet、speech、voice 代码及对应测试；`DshService` 删除。更新、分享、通知等设施保留。
- bridge 删除 companion、speech、agents、hive 和 usage 相关路由 / 计数；保留 inventory、exec-hosts、terminals、native protocol、plugin-config、session-deletion 等路由。
- `services/share-worker` 的 `/api/usage/*` 接收端保留，只用于兼容仍在上报的上游客户端；本 fork 不上报。
- 部分上游主题 / 插件字段与 `ui.json` 的旧条目仍可解析，但界面不再消费的部分不会再产生可见效果；它们只是兼容残留，不代表功能仍可用。插件的 `emptyState.starters` 协议字段仍在，客户端不再渲染建议卡。
- 构建入口不再接受 `--no-companion` / `--no-star`；已清理 `.github/workflows/`（原上游 CI / goldens / pr-gate / release-apk）与非 Android 或已删功能对应的旧 runtime 测试。
- 通知标题与按钮不再带原手机操控用于无障碍归属判定的 `[DSH] ` 前缀。
- 启动画面新增「开屏动画」开关（默认开）。关掉后冷启动不播动画：默认画面停在图标，自定义画面停在第一帧，App 就绪即收起。
- 自更新：Shizuku 与 Root 路线都按已校验的 APK 快照路径调用 `cmd package install`（Android 16 不再接受旧的 `-S <大小> -` 标准输入写法）；更新面板已精简——更新内容可折叠、Shizuku 状态只留一行、授权/刷新/错误码只在需要时出现、「导出安装包」只在失败后出现、「跳过这个版本」收进「更多」；在更新面板点「安装」后不再弹原生确认弹窗（Shizuku / Root 直接准备并安装）。
- 应用内更新源改为分支自己的 GitHub Releases（`Looading99/dsh-Go`）：先读 release 附带的 `update.json`，失败再走 GitHub API，公开加速镜像（ghfast.top、gh-proxy.com）兜底；默认不再读上游 `dl.chimneys.ai` 的自托管副本（仍可用 `DSH_UPDATE_MIRROR`/`DSH_UPDATE_FEED` 覆盖）。发版时在 GitHub Release 里带上 `update.json`、`SHA256SUMS`、`dsh-go-<version>-arm64.apk`，tag 用 `v<version>`，版本号需高于已装版本。
- 内置指南不再同步上游：`dsh-go-guide` 换成 App 内手写的精简指南（`SKILL.md` + `zh.md` / `en.md`，只覆盖当前 Android 远程客户端），「问 AI」改为附对应语言的这一份指南。`dsh-go-support` 已删除；`dsh-go-plugin` / `dsh-go-ui` 中旧运行时和建议卡的说明已清理；`guide_sync.py` 及其门禁随旧的 `docs/guide` 同步流程移除（`docs/guide` 仅作上游历史参考）。后台运行页的步骤文案由「引擎运行中」通知改为「远程连接」通知。

## 文档边界

- 架构和代码位置见 [architecture.md](architecture.md)，使用指南入口见 [guide/README.md](guide/README.md)。
- 使用指南和 `docs/design/` 中仍有上游原文；它们描述到本文已移除的功能时只作历史参考，当前行为以本文和源码为准。
- 已删除没有当前功能对应的上游文档：`docs/release.md`、`docs/testing/device-probes.md`、`docs/pets/`、`docs/live2d/`、`docs/forum/`、`docs/ops/`。
- 工作区交接只记录进度、验证与待办，不再复制本清单。
