# dsh-go-slim

dsh-go 的精简个人分支：**仅 Android、仅连接远程主机**，基于 dsh-go 2.3.3。

完整的裁剪范围和相对上游的行为变化见 [docs/fork-changes.md](docs/fork-changes.md)；其他文档不再重复维护这份清单。

## 保留范围

- Android 上的 Flutter 原生界面与 DSH 对话。
- 子代理、Agent 团队与 Agent 预设。
- 远程主机连接（SSH、DSH Relay、已配对电脑）。
- 插件市场、主题包、分享、通知、终端、工作区、自动化任务与更新。

## 文档

- [相对上游的改动](docs/fork-changes.md)
- [架构与代码地图](docs/architecture.md)
- [使用指南](docs/guide/README.md)

使用指南与设计稿中保留了部分上游页面；当前可用范围和删除项以 [docs/fork-changes.md](docs/fork-changes.md) 及源码为准。

## 构建

在 WSL / Linux 中准备好 Flutter Android 工具链后：

```bash
source tooling/env.sh
bash tooling/build-apk.sh -f arm64
```

默认构建使用分支自己的 Android 包名 `io.github.ccch1mneyyy.dsh_app.slim`（桌面名称「DSH Go Slim」），可与原版 DSH Go 并装。本机开发测试可用 `bash tooling/build-apk.sh --side -f arm64` 构建「DSH Go Slim 测试」旁路包（`.slim.test`）。

## 发布与更新

应用内更新读取本 fork 的 GitHub Releases：<https://github.com/Looading99/dsh-Go/releases>。发版时先改 `app/pubspec.yaml` 的版本名，运行 `bash tooling/build-apk.sh -f arm64` 和 `python3 tooling/release_assets.py --version <版本> --notes <notes.md> --delta-from 0`，再推送 tag `v<版本>` 并用 `gh release create` 上传 `dist/` 中的 `update.json`、`SHA256SUMS`、`dsh-go-<版本>-arm64.apk`。Release 必须是正式发布（不能 draft 或 pre-release）。发布前需在 `app/android/key.properties` 配置专用 release keystore（未入库，切勿提交）；没有它构建会回退到 debug 签名。

## 许可

许可证与上游一致，详见 [LICENSE](LICENSE)。
