# app

DSH Go 的 Flutter Android 客户端：`lib/` 是共享 Dart 界面与 Riverpod 状态，`android/` 是 Kotlin 宿主（仅 Android）。

- 全局架构与代码地图：[docs/architecture.md](../docs/architecture.md)
- 构建、验证与贡献契约：[README.md](../README.md)、[CONTRIBUTING.md](../CONTRIBUTING.md)

## 常用检查

```sh
(cd app && flutter pub get && flutter analyze && flutter test)
python3 app/tool/l10n_merge.py --check
```

构建 `.test` 旁路包：`bash tooling/build-apk.sh --side -f arm64`。
