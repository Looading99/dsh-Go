# 更新日志 · Changelog

> 本文件记录 **DSH Go Slim**（Android-only、remote-only 分支）的发版历史；完整删改边界见 [fork-changes.md](fork-changes.md)，上游 `dsh-Go` 原始更新日志见 [ccch1mneyyy/dsh-Go](https://github.com/ccch1mneyyy/dsh-Go/blob/main/docs/changelog.md)。

## 2.4.0-slim.2 · 2027-01-02

### 中文

- **远程外部 Agent / ACP 完整恢复与深度增强**：恢复 Claude Code、Codex、Antigravity（`agy acp`）、Gemini、Qwen、OpenCode、Pi 及自定义 ACP 远程托管（`runtime/agent-host` 自动部署），支持无原生 DSH 的「仅 Agent」SSH 主机；补齐 SSH 图形化目录浏览、常用目录、原生多页签 PTY 终端与工作区文件浏览。
- **外部 Agent 侧边栏与分享全链路**：侧边栏新增 `…` 管理菜单（本机文件夹、置顶、排序、多选、已隐藏与 `acp:agy`/`acp:dsh` 只读已归档）与 DSH 同款长按底部菜单；打通外部 Agent 分享图片加载与聊天页同款 `FileCard` 附件卡片。
- **`agy acp` 适配与 SSH 上传加固**：模型切换 / 用量 / 对话详情统一分组展示剩余 % 额度，上下文进度条按 512K 自动压缩线收口，补齐已归档过滤与 `session/load` 历史回放用户图片恢复；SSH 安装包上传改用非登录 shell。
- **后台状态悬浮胶囊与 Markdown 行号定位**：新增轻量原生 Android 后台状态悬浮胶囊（无缝滚动、秒表、急停、拖动记位与触摸穿透）；统一解析 Markdown 文件链接行号并支持深行号窗口化加载、柔高亮呼吸脉冲、CJK 行号对齐与源码/渲染切换。
- **自更新与构建优化**：Shizuku 自更新兼容 Root 模式启动的 Stellar（UID 0）与 Shell（UID 2000）；解耦 `versionCode` 与 Kotlin 编译、收紧 Gradle 内存与并发上限，显著缩短本地增量构建耗时。

### English

- **Remote external agents / ACP restored & enhanced**: Restored SSH-managed `runtime/agent-host` for Claude Code, Codex, Antigravity (`agy acp`), Gemini, Qwen, OpenCode, Pi and custom ACP, including agents-only SSH hosts with graphical directory browsing, saved folders, native multi-tab PTY terminal and workspace file browsing.
- **External-agent drawer & sharing parity**: Added `…` drawer management (local folders, pins, sorting, multi-select, Hidden sheet and read-only Archived sheet for `acp:agy`/`acp:dsh`), DSH-aligned long-press bottom sheet, and full external-agent sharing (image loading + chat-identical `FileCard` attachments).
- **`agy acp` adaptations & SSH upload hardening**: Added grouped remaining-% quota meters, 512K effective context ceiling, archived session filtering, `session/load` user image replay recovery, and non-login shell (`login: false`) for SSH `agent-host` archive uploads.
- **Background status pill & Markdown line jump**: Added draggable native Android background status overlay pill with marquee, stopwatch, stop button and touch-passthrough; added Markdown file-link line/range parsing, deep-line windowed preview, highlight pulse, CJK line-number alignment and Source/Rendered toggle.
- **Self-update & build pipeline**: Added Stellar / root-mode Shizuku (UID 0) self-update support alongside Shell (UID 2000), and tuned Gradle/Flutter caching for faster incremental builds.

## 2.4.0-slim.1 · 2027-01-01

### 中文

- 同步上游 `v2.4.0-run.1`（`#4644`）Android 远程客户端适用子集，面向 `DSH 0.4.0-rc.2`（新协议优先）。
- 新增 SSH Isolate 后台连接与 5 分钟保活租约、直连 DSH Web 服务器、DSH Remote「蜂窝网络仅用 Relay」、AES-GCM 加密离线对话备份与应用设置 JSON 备份、远程待处理收件箱、长消息折叠、上一条提问导航、默认排队发送、RC2 `turn-tail` 分叉门禁、Android 剪贴板图片粘贴、通知脱敏、最近任务隐私、壁纸/自定义字体与触感档位。

### English

- Synced Android remote-client changes from upstream `v2.4.0-run.1` (`#4644`), targeting `DSH 0.4.0-rc.2` (new-protocol first).
- Added background SSH Isolate transport with 5-minute retention, direct DSH Web host connections, cellular Relay-only option, AES-GCM encrypted offline chat backups and JSON app settings backups, remote attention inbox, foldable messages, jump-to-previous-prompt, default queue-on-busy sending, RC2 `turn-tail` fork gating, clipboard image paste, hidden notification details, Recents privacy, wallpapers/fonts and haptic levels.

## 2.3.4-slim.2 – 2.3.4-slim.5 · 2026-12-27 – 2026-12-30

### 中文

- 完成 Android-only、remote-only 精简主线建立：独立包名 `io.github.ccch1mneyyy.dsh_app.slim` 与独立 GitHub Releases 更新源、仅保留简中/英文与手写内置指南。
- 新增 SSH App 内生成 Ed25519 密钥与托管启动 URL 校验、直接 Root 自更新 + 精简更新面板、开屏动画开关、模型目录权威显示，以及 DSH Host `0.4.0-rc.1` / `rc.2` 10 项协议与功能适配（队列恢复、流式搜索、Gemini API 协议、辅助模型、定时任务增强等）。

### English

- Established the Android-only, remote-only slim fork with dedicated package ID `io.github.ccch1mneyyy.dsh_app.slim`, independent GitHub Releases update feed, zh/en-only l10n and bundled concise guide.
- Added in-app SSH Ed25519 key generation and managed URL validation, direct Root self-update with streamlined update sheet, launch animation toggle, authoritative model catalog display, and DSH Host `0.4.0-rc.1`/`rc.2` protocol adaptations.
