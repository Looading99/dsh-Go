# app

DSH Go Slim 的 Flutter Android 客户端：`lib/` 是 Dart 界面与 Riverpod 状态，`android/` 是 Kotlin 原生宿主（仅 Android、只连远程主机）。

- 全局架构与代码地图：[docs/architecture.md](../docs/architecture.md)
- 相对上游的改动：[docs/fork-changes.md](../docs/fork-changes.md)
- 构建、验证与贡献契约：[README.md](../README.md)、[CONTRIBUTING.md](../CONTRIBUTING.md)

## 常用检查与构建

```sh
source ../tooling/env.sh
(cd app && flutter pub get && flutter analyze && flutter test)
python3 app/tool/l10n_merge.py --check
```

- 正式 `.slim` 包：`bash tooling/build-apk.sh -f arm64`
- 日常真机调试 `.slim.test` 旁路包：`bash tooling/build-apk.sh --side --debug -f arm64`（或 `bash tooling/dev-run.sh --side` 热重载）
