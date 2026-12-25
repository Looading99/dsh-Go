# 相对上游的改动

本仓库是 dsh-go 2.3.3 的 Android-only、remote-only fork。本文是「删除了什么、改变了什么、哪些只是兼容保留」的唯一清单；其他文档只说明当前功能，并引用本文。

## 平台和连接

- 只构建和维护 Android；iOS、鸿蒙、桌面端和 Web 的平台工程、runtime 实现、平台专属 Dart 模块、桌面窗口/托盘依赖以及对应指南与设计稿已删除。共享 UI 中仍保留少量按 OS 名称取文案或降级的旧判断，但它们不再形成可构建或发布的平台。
- 只连接远程主机：SSH、DSH Relay、已配对电脑。没有本机 DSH 引擎。
- 首启不再显示 Welcome 或 Official channels 页面，新装直接进入「远程主机」；相关已读状态不再保存。
- SSH 主机新增 App 内生成 Ed25519 密钥（「生成密钥」登录方式）：私钥只进手机安全存储，不显示、不导出，页面只给可复制/分享的公钥；密码和导入私钥保留，App 不改主机文件。

## 已移除的本地运行能力

- 手机上的 PRoot/Ubuntu 运行环境、内置 DSH 引擎、本机 Web、安全模式、引擎管理页和 root 终端。
- `HostKind.local` 只是尚未选择远程主机时的占位，不是可切换的本机模式。
- 依赖本机运行环境的入口与旧数据不做迁移。

## 已移除的功能

- 社区中心、社区论坛和创意工坊。
- 伙伴小屋、门廊和社交，桌面宠物，3D 鲸屿与求 Star 弹窗。
- 酒馆（SillyTavern 兼容）。
- 外部 Agent 后端（Claude Agent、Codex、Antigravity、OpenCode、Qwen 等）、模型渠道与 Hive/蜂巢；DSH 自带的子代理、Agent 团队和 Agent 预设保留。
- 生图、生视频。
- 语音朗读、语音通话、语音输入入口；原生 Skydive 仍因与保留的手机操控代码耦合而暂留，不代表这些语音入口还在。
- 新对话页的四张建议卡（看看工作区、写个小脚本、新建项目、讲讲 Git）、下方灯泡 tip 行，以及「设置 → 界面 → 起始页 → 聊天建议」开关及其保存值。
- 移动端的匿名使用统计：Dart 采集/账本/上报、隐私页开关、首启和升级提示中的统计内容、Android `UsagePlugin`、iOS/OHOS usage channel，以及 bridge 的 token/插件计数和 `/dsh-go/v1/usage/collect` 路由。
- 界面语言只保留简体中文和 English：删除日语、俄语、西班牙语、韩语的 Flutter 文案和 Android / iOS / 鸿蒙 / macOS 本地化资源；设置只提供跟随系统、简体中文、English，已保存的这四种旧选择回到跟随系统，不支持的系统语言回退 English。

## 原生、桥接与兼容

- Android 原生删除了 companion、pet、speech、voice 代码及对应测试；`DshService` 删除，`PhoneSkillRuntime` 是「不可用」占位。`AndroidShellPage` 的授权与 Shizuku、Root、更新、分享、通知等设施仍保留。
- ADB 自连已整体删除：Android Shell 的 ADB 后端与配对 UI、自更新的本机 ADB 路线与端口输入、不打扰模式的后台 ADB starter/配对通知/密钥存储都已移除；同时移除 libadb-android、Conscrypt、BouncyCastle 依赖和对应清单项。
- 新增直接 Root 支持（需手机已 root，`su` 由 KernelSU / Magisk / APatch 提供）：Android Shell 与自更新安装均可用 Root 通道（实际 UID 0，逐次确认，自更新仅安装校验通过、位于 App 私有目录的本应用 APK 快照）。Root 自更新按快照路径调用 `cmd package install`：Android 16 的该命令不再接受旧代码使用的 `-S <大小> -` 标准输入写法。原依赖本机引擎 `host-root` 插件的 `RootAccessGate` 门禁已删除；后台不打扰模式原有的 Root 通道保留，`su` 通过 Root 管理器授权。
- `android_shell` 工具已删除。
- bridge 删除 companion、speech、agents、hive 和 usage 相关路由/计数；保留 inventory、exec-hosts、terminals、native protocol、plugin-config、session-deletion 等路由。
- 手机操控代码与子页保留，但入口固定显示「不可用」、开关禁用，不提供切回本机路径。
- 版本号改由轻量 `AppDetailsPlugin`（`dsh/app_info`）提供，不再借用 `UsagePlugin`。
- `services/share-worker` 的 `/api/usage/*` 接收端保留，只用于兼容仍在上报的上游客户端；本 fork 不上报。
- 部分上游主题/插件字段与 `ui.json` 的旧条目仍可解析，但界面不再消费的部分不会再产生可见效果；它们只是兼容残留，不代表功能仍可用。插件的 `emptyState.starters` 协议字段仍在，客户端不再渲染建议卡。
- 构建入口不再接受 `--no-companion` / `--no-star`；非 Android 或已删功能对应的 CI 与旧 runtime 测试已清理。
- 会话历史兼容 Host 0.3.0-rc.3 起对 `session/page` 的移除：`dsh_client.history()` 优先读 `session/events`，接口不存在时回退旧 `session/page` 并记住结果；DSH Relay 的端点允许列表同时保留两者。修复在 0.4.0-alpha.1 Host 上「一轮完成」通知因历史读取 404 不出现的问题。

## 当前保留范围

保留 Flutter 原生界面、DSH 聊天、子代理/Agent 团队/预设、插件市场、主题包、远程主机、分享、通知、终端、工作区、自动化任务和更新。手机操控仅保留代码与权限设施，入口不可用。特权通道保留 Shizuku 与直接 Root，ADB 自连已删除。

## 文档边界

- 架构和代码位置见 [architecture.md](architecture.md)，使用指南入口见 [guide/README.md](guide/README.md)。
- 使用指南和 `docs/design/` 中仍有上游原文；它们描述到本文已移除的功能时只作历史参考，当前行为以本文和源码为准。
- 工作区交接只记录进度、验证与待办，不再复制本清单。
