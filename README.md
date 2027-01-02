# dsh-go-slim

**dsh-Go 的精简 Android 分支：只连接远程主机，不内置本机运行环境。**

同步上游 `dsh-Go 2.4.0` 系远程客户端子集（主分支 `main`），去掉了移动端本机引擎、非 Android 平台与周边娱乐功能，保留核心对话、远程外部 Agent / ACP 与完整工作流，并优先适配最新 DSH Host 协议。

> 完整删改与增强清单见 [docs/fork-changes.md](docs/fork-changes.md)，版本记录见 [docs/changelog.md](docs/changelog.md)。

## 主要特点

- **轻量纯粹**：只保留 Android 端与远程主机连接（SSH / 直连 DSH Web / DSH Relay / 已配对电脑），无 PRoot / Ubuntu。如需在手机本机运行 DSH，可在 Termux 中搭配 [dsh-termux](https://github.com/ErEbusE/dsh-termux)（或自行配置 PRoot / chroot）通过本机 SSH 连接，避免内置重复环境浪费空间与性能。
- **DSH + 远程外部 Agent / ACP 双轨**：支持 DSH 对话、子代理 / 智能体团队 / 预设、模型与辅助模型、插件市场、主题包、分享、通知、终端、工作区与自动化任务；同时完整支持远程外部 Agent / ACP（Claude Code、Codex、Antigravity `agy acp`、Gemini、Qwen、OpenCode、Pi 及自定义 ACP），经 SSH 自动托管 `runtime/agent-host`，并支持无原生 DSH 的「仅 Agent」SSH 主机。
- **本分支专属增强**：
  - **SSH 与仅 Agent 主机增强**：App 内生成 Ed25519 密钥与托管启动 URL 校验、SSH 图形化目录浏览与常用目录、SSH 原生交互式 PTY 终端、外部 Agent 侧边栏 `…` 文件夹/置顶/多选/只读已归档与 DSH 同款长按菜单、外部 Agent 分享图片与文件卡片全链路，以及 `agy acp` 剩余 % 额度、512K 上下文上限、已归档过滤与历史回放补图适配。
  - **移动交互与阅读**：原生后台状态悬浮胶囊（无缝滚动、实时秒表、急停与触摸穿透）、Markdown 文件链接行号跳转与预览精准定位（含 CJK 行号对齐与源码/渲染切换）、AES-GCM 加密离线对话与设置 JSON 备份、开屏动画开关、模型目录权威显示。
  - **独立自更新与构建**：独立 GitHub Releases 更新源、支持普通安装 / Shizuku（含 Root 模式 Stellar UID 0）/ 直接 Root 自更新（仅作自更新通道，不提供命令控制台）、增量缓存友好的本地构建管线。
- **可与原版并装**：独立包名 `io.github.ccch1mneyyy.dsh_app.slim`（「DSH Go Slim」），不影响原版 DSH Go。
- **优先支持新协议**：适配 DSH Host `0.4.0-rc.2`，协议兼容路径优先走新版本。

## 安装与更新

- 从 [GitHub Releases](https://github.com/Looading99/dsh-Go/releases) 下载最新 `arm64` APK 安装即可。
- 首次打开直接进入「远程主机」，支持 SSH（密码 / 导入私钥 / App 内**生成 Ed25519 密钥** / 免凭据）、直连 DSH Web 与 DSH Remote 登录或扫码配对。
- 应用内检查更新同样读取本仓库的 GitHub Releases，支持普通安装、Shizuku（Shell / Root 模式 Stellar）与直接 Root。

## 文档

- [相对上游的改动](docs/fork-changes.md)：概述 + 详细删改、本分支增强与协议兼容说明
- [架构与代码地图](docs/architecture.md)：目录结构、启动链与功能文件索引
- [使用指南（中文）](app/assets/skills/dsh-go-guide/zh.md) / [English](app/assets/skills/dsh-go-guide/en.md)：当前 Android 远程客户端内置指南
- [版本日志](docs/changelog.md)：本分支各版本改动摘要

## 本地构建

在 WSL / Linux 准备好 Flutter Android 工具链后：

```bash
source tooling/env.sh
bash tooling/build-apk.sh -f arm64
```

- 默认构建 `.slim` 正式包；日常开发与真机验证优先使用 `bash tooling/build-apk.sh --side --debug -f arm64`（`.slim.test` 旁路包，固定 dev build number 保活缓存）或 `bash tooling/dev-run.sh --side` 热重载。
- 发版步骤：更新 `app/pubspec.yaml` 版本号 → 构建 arm64 正式包并校验签名 → 运行 `python3 tooling/release_assets.py --version <版本> --notes <notes.md> --delta-from 0` → 推送 `origin main` 与 tag `v<版本>` → 发布正式 GitHub Release（非 draft / pre-release）并上传 `dist/` 下的 `update.json`、`SHA256SUMS` 与 APK。
- 正式签名需提前配置未入库的 `app/android/key.properties`（缺失时会静默回退到 debug 签名，**切勿提交密钥或配置**）。

## 许可

与上游一致，详见 [LICENSE](LICENSE)。品牌与图标素材说明见 [ASSETS.md](ASSETS.md)。
