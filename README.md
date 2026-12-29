# dsh-go-slim

**dsh-go 的精简 Android 分支：只连接远程主机，不内置本机运行环境。**

基于 `dsh-go 2.3.3`（主分支 `main`），去掉了移动端本机引擎、非 Android 平台与周边娱乐功能，保留核心对话和工作流，并优先跟进最新 DSH Host 协议。

> 完整删改清单见 [docs/fork-changes.md](docs/fork-changes.md)。

## 主要特点

- **轻量纯粹**：只保留 Android 端与远程主机连接（SSH / DSH Relay / 已配对电脑），无 PRoot / Ubuntu；如需在手机本机运行 DSH，可在 Termux 中搭配 [dsh-termux](https://github.com/ErEbusE/dsh-termux)（或自行配置 PRoot / chroot）通过本机 SSH 连接，避免内置重复环境浪费空间与性能。
- **核心能力齐全**：DSH 对话、子代理 / Agent 团队 / 预设、模型与辅助模型、插件市场、主题包、分享、通知、终端、工作区、自动化任务。
- **本分支专属增强**：SSH App 内生成 Ed25519 密钥与托管启动 URL 校验、直接 Root 自更新 + 精简更新面板、独立 GitHub Releases 更新源、开屏动画开关、设置页显示远程 DSH 版本号、模型目录权威显示、精简手写内置指南。
- **可与原版并装**：独立包名 `io.github.ccch1mneyyy.dsh_app.slim`（「DSH Go Slim」），不影响原版 DSH Go。
- **优先支持新协议**：适配 DSH Host `0.4.0-rc.2`，协议兼容路径优先走新版本。

## 安装与更新

- 从 [GitHub Releases](https://github.com/Looading99/dsh-Go/releases) 下载最新 `arm64` APK 安装即可。
- 首次打开直接进入「远程主机」，支持密码、导入私钥，或 App 内**生成 Ed25519 密钥**登录 SSH。
- 应用内检查更新同样读取本仓库的 GitHub Releases，支持普通安装、Shizuku 和 Root（仅作为自更新通道，不提供命令控制台）。

## 文档

- [相对上游的改动](docs/fork-changes.md)：概述 + 详细删改与兼容性说明
- [架构与代码地图](docs/architecture.md)：目录结构、启动链与功能文件索引
- [当前版使用说明（中文）](app/assets/skills/dsh-go-guide/zh.md) / [English](app/assets/skills/dsh-go-guide/en.md)：App 内置精简指南
- [上游使用指南](docs/guide/README.md)：部分页面仍描述上游功能，冲突时以 [docs/fork-changes.md](docs/fork-changes.md) 与源码为准

## 本地构建

在 WSL / Linux 准备好 Flutter Android 工具链后：

```bash
source tooling/env.sh
bash tooling/build-apk.sh -f arm64
```

- 默认构建 `.slim` 正式包；开发测试可用 `bash tooling/build-apk.sh --side -f arm64` 构建 `.slim.test` 旁路包。
- 发版步骤：更新 `app/pubspec.yaml` 版本号 → 构建 arm64 APK → 运行 `python3 tooling/release_assets.py --version <版本> --notes <notes.md> --delta-from 0` → 推送 tag `v<版本>` → 发布正式 GitHub Release（非 draft / pre-release）并上传 `dist/` 下的 `update.json`、`SHA256SUMS` 与 APK。
- 正式签名需提前配置未入库的 `app/android/key.properties`（缺失时会静默回退到 debug 签名，**切勿提交密钥或配置**）。

## 许可

与上游一致，详见 [LICENSE](LICENSE)。
