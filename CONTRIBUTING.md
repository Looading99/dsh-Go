# 参与贡献

[English](CONTRIBUTING.en.md) · [项目首页](README.md)

欢迎通过 [Issue](https://github.com/Looading99/dsh-Go/issues/new/choose) 或 Pull Request 参与改进，包括问题反馈、Bug 修复、功能完善、文档整理、测试补充与插件开发。

> 本分支定位为 **Android-only、remote-only** 的精简客户端，界面语言仅维护**简体中文与 English**（暂不引入其他语种）；能力边界与裁剪清单见 [docs/fork-changes.md](docs/fork-changes.md)。涉及协议、数据格式、权限行为或跨模块改动时，建议先开 Issue 对齐方案。

## 提交问题

请说明 App 版本、Android 版本与 ABI、远程连接方式（SSH / 直连 DSH Web / DSH Remote）以及最小复现步骤；界面问题可附脱敏后的截图或录屏。

涉及凭据泄漏、越权访问、审批绕过或其他安全问题，请按 [SECURITY.md](SECURITY.md) 私密报告。

## 开发环境

架构索引见 [docs/architecture.md](docs/architecture.md)。普通开发不需要正式签名密钥或发版凭据。

- **Flutter / Dart**：匹配仓库配置的 Flutter 与 Dart SDK 版本。
- **Android**：JDK 17、Android SDK / NDK（ABI 与构建 flavor 对应）。
- **桥 / Agent Host / 插件 SDK**：Node.js 22.19 或更新版本。

## 修改原则

- 每个 PR 尽量聚焦一个独立可审阅的问题，避免夹带无关重命名、全局格式化或目录调整。
- 界面文案仅维护 `app/lib/l10n/parts/` 下的中英文分片（`*_zh.arb` / `*_en.arb`），不要手改生成文件。
- 行为改动补充相应单测；改动客户端、桥或外部 Agent 协议时同步核对对端兼容。
- 保持文档与注释精简：不提交过程日记或单补丁合同文档；注释写清原因、边界与坑点。
- 引入或移植第三方代码时注明来源、版本与许可证，确认与本仓库许可兼容。

## 常用本地检查

本分支已移除 `.github/workflows/`，以下检查在仓库根目录按需本地运行：

**Flutter 应用：**

```bash
(cd app && flutter pub get && flutter analyze && flutter test)
```

**真机调试与旁路构建：** 推荐使用 `bash tooling/build-apk.sh --side --debug -f arm64` 构建 `.slim.test` 旁路包，或 `bash tooling/dev-run.sh --side` 热重载（不影响手机上的 `.slim` 正式包）；判断动画流畅度请用 release 包。

**Dart 包：**

```bash
(cd packages/dsh_client && dart pub get && dart analyze && dart test)
(cd packages/dsh_remote && dart pub get && dart analyze && dart test)
```

**桥与插件 SDK：**

```bash
node --test runtime/tests/bridge-*.test.mjs runtime/tests/session-deletion-route.test.mjs
(cd sdk/plugin-kit && npm install && npm test)
```

**界面文案（l10n）：** 修改 `app/lib/l10n/parts/*_{zh,en}.arb` 后生成并检查：

```bash
python3 app/tool/l10n_merge.py
python3 app/tool/l10n_merge.py --check
```

**内置用户指南：** 直接维护 `app/assets/skills/dsh-go-guide/`（`SKILL.md` 与 `zh.md` / `en.md`），保持中英同步。

**插件教学技能与文档卫生：**

```bash
node sdk/plugin-kit/scripts/sync-skill.mjs --check
python3 tooling/check_docs_hygiene.py
```

## 提交 PR 检查项

1. 说明问题背景、改动方案与前后行为变化；
2. 写明实际运行的检查命令与结果（未在真机验证的部分如实注明）；
3. 涉及 UI 改动时附脱敏后的截图；
4. 提交前复核 diff，确认不含密钥、个人路径、真实对话、设备序列号或构建缓存。
