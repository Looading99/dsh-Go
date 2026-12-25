# dsh-go-slim 架构与代码地图

> 本仓库是 dsh-Go 2.3.3 的 Android-only 瘦身 fork（分支 slim/android-only）。
> Phase A/B 裁剪后：无本机 PRoot 引擎，只走远程主机（SSH / DSH Relay / paired computer）；
> 酒馆、伙伴小屋/社交、宠物、创意工坊、鲸屿/Star、外部 Agent/Hive、语音通话/朗读、生图生视频、社区/论坛已删除。
> 源码与测试是唯一事实源；本文若与源码冲突，以源码为准。
> Welcome / Official channels 首启页已移除，新装直接进入远程主机选择；匿名使用统计（Dart 采集/账本、Android 原生上报、桥接端计数）也已完整移除。

## 0. 一页全景

- App：Flutter（`app/lib`）— DSH 自带聊天、子代理/Agent 团队、Agent 预设、插件市场、主题包、分享、手机操控、通知。
- 远程主机：`app/lib/remote/`（SSH / Relay / Computer link）、`app/lib/state/connection_state.dart`、`hosts_state.dart`。
- 桥：`runtime/bridge/`（`dsh-go-bridge`，挂到 DSH 引擎的 `/dsh-go/v1/*` 路由）。
- 引擎补丁：`runtime/patches/`、`runtime/locks/`、`runtime/session-deletion/`。
- Dart 包：`packages/dsh_client`、`packages/dsh_remote`、`packages/dartssh2`。
- 插件 SDK：`sdk/plugin-kit`；市场：`market/`；工具链：`tooling/`。
- 文档：`docs/architecture.md`（本文）、`docs/guide/`（使用指南，`zh/` `en/` `harmony/`）、`docs/design/`（设计稿）。

## 1. 仓库顶层地图

| 目录 | 作用 |
|---|---|
| `app/` | Flutter App（`lib/` 源码、`test/`、`android/` 原生；ios/ohos 等平台目录未删） |
| `packages/` | `dsh_client`（Host API 客户端）、`dsh_remote`（Relay/P2P）、`dartssh2`（带压缩的 SSH） |
| `runtime/` | `bridge/`（DSH 桥）、`patches/`、`locks/`、`session-deletion/`、`ios/`、`ohos/`、`tools/`、`tests/` |
| `sdk/` | 插件 SDK（`plugin-kit`） |
| `market/` | 插件市场数据 |
| `tooling/` | 构建、发布、文档门禁工具箱 |
| `docs/` | 架构/指南/设计稿 |

## 2. App 启动链（remote-only）

```text
app/lib/main.dart
  → app.dart（唯一 MaterialApp；主题/语言/刷新率）
  → app/lib/ui/shell/root_gate.dart (initialOnboardingStep)
      initialOnboardingStep → remoteHost（打开 `app/lib/ui/remote/remote_screen.dart`）→ ModeHome
  → app/lib/ui/web/mode_home.dart：原生 HomeShell（`app/lib/ui/shell/home_shell.dart`）或 DSH Web（`app/lib/ui/web/web_home.dart`）
      └─ ChatScreen：`app/lib/ui/chat/chat_screen.dart`
```

- 没有本机引擎：`runtime_state.dart`/`runtime_bridge.dart`/engine 控制/安全模式/root 终端都已在 Phase B 删除；`HostKind.local` 只是「尚未选择远程主机」的占位。
- 首启与 onboarding：`app/lib/ui/onboarding/onboarding_flow.dart`、`app/lib/ui/shell/root_gate.dart`；只保留 remoteHost 一步，不再保存欢迎页/官方渠道已读标记。
- 远程连接：`app/lib/state/connection_state.dart`、`app/lib/remote/ssh/`、`app/lib/remote/relay/`、`app/lib/remote/computer/`。
- 后台保活：`app/lib/runtime/background_keepalive.dart`。
- 匿名使用统计：客户端采集/账本、隐私页开关/升级提示与 Android 原生 UsagePlugin 已删除；桥接端不再收集 token/功能计数，也不再暴露 usage 路由。`services/share-worker` 的接收路由保留为上游兼容，本 fork 客户端不上报。

## 3. 按功能找文件（速查）

| 功能 | 入口 / 状态 / 适配 |
|---|---|
| DSH 聊天 | `app/lib/ui/chat/chat_screen.dart`、`app/lib/ui/chat/chat_list.dart`、`app/lib/state/chat_state.dart` |
| 子代理 / Agent 团队 | `app/lib/ui/agents/team_page.dart`、`app/lib/state/agents_state.dart` |
| Agent 预设 | `app/lib/ui/features/agent_presets_page.dart`、`app/lib/state/preset_editor_state.dart` |
| 模型供应商 | `app/lib/ui/providers/`、`app/lib/state/providers_state.dart` |
| 引擎参数 | `app/lib/ui/engine_settings/`、`app/lib/state/engine_settings_state.dart` |
| 插件市场 | `app/lib/ui/plugins/`、`app/lib/state/plugins_state.dart` |
| 主题包 | `app/lib/themes/`、`app/lib/state/appearance_state.dart` |
| 分享 | `app/lib/share_code/`、`app/lib/share_hosted/`、`app/lib/ui/share_code/` |
| 手机操控 | `app/lib/ui/phone/`、`app/lib/state/phone_state.dart`、`app/lib/phone/` |
| Android Shell | `app/lib/ui/phone/android_shell_page.dart`（`android_shell` 工具已删） |
| 通知 | `app/lib/notify/`、`app/lib/state/notify_state.dart` |
| 更新 | `app/lib/ui/update/`、`app/lib/state/update_state.dart` |
| 终端 | `app/lib/ui/terminal/`、`app/lib/state/terminal_state.dart` |
| 设置索引 | `app/lib/ui/settings/index/spots.dart`、`app/lib/ui/settings/settings_screen.dart` |
| 全部功能 | `app/lib/ui/features/feature_catalog.dart` |
| 本地化 | `app/lib/l10n/parts/`（`tool/l10n_merge.py` 生成 `lib/l10n/gen/`） |

## 4. 架构护栏与验证

- `flutter analyze`、`flutter test`（需 `NO_PROXY=localhost,127.0.0.1` 与 `DSH_TEST_FONT_DIR` 指向 Noto CJK 字体）。
- `node --test runtime/tests/bridge-*.test.mjs runtime/tests/session-deletion-route.test.mjs`（Node 22；保留的 bridge/会话删除测试）。
- `python3 app/tool/l10n_merge.py --check`、`python3 app/tool/guide_sync.py --check`、`python3 tooling/check_docs_hygiene.py`。
- 构建：`bash tooling/build-apk.sh --debug -f arm64`（已无 `--no-companion` / `--no-star` 参数）。
- 禁手改生成物：`app/lib/l10n/gen/`、`app/assets/skills/*`、`sdk/plugin-kit/types/`。

## 5. Phase B 后已知遗留（可选，非阻塞）

- 成果已提交并推送到 `fork/slim/android-only`（`cc0f724`）；最终验证与详细交接见工作区 `C:\App\dsh-go-slim\HANDOFF.md`。
- `packages/dsh_client` 仍有 `companion_*` / `agent_backends_*` API；`runtime/ohos`、`runtime/ios` 及部分旧 runtime 测试仍在仓库。
- `services/share-worker` 仍有 workshop 引用；README/docs 正文仍有部分上游功能描述（顶部已加 fork 声明；文档门禁通过）。
- Skydive native 与手机操控耦合，暂保留；是否整体删除待用户确认。
- `gateway_p2p_test` 的 5 项失败在干净上游 HEAD 同样存在，属于既有环境问题；真机/模拟器验证按用户口径留待以后。

## 6. 设计稿登记（docs/design/）

- `docs/design/agent-hive.md`
- `docs/design/agent-host.md`
- `docs/design/bridge-contract.md`
- `docs/design/companion-social.md`
- `docs/design/companion.md`
- `docs/design/delta-update.md`
- `docs/design/desktop.md`
- `docs/design/dsh-ui-live-cards.md`
- `docs/design/dsh-ui-rich-replies.md`
- `docs/design/gateway-relay.md`
- `docs/design/harmonyos/README.md`
- `docs/design/harmonyos/device-validation.md`
- `docs/design/harmonyos/distribution-builds.md`
- `docs/design/harmonyos/first-device.md`
- `docs/design/harmonyos/platform-channels.md`
- `docs/design/harmonyos/runtime-architecture.md`
- `docs/design/harmonyos/speech-pcm.md`
- `docs/design/harmonyos/voice-and-speech.md`
- `docs/design/libraries-fx.md`
- `docs/design/media-generation.md`
- `docs/design/multi-backend-agents.md`
- `docs/design/native-plugins-protocol.md`
- `docs/design/native-plugins-views.md`
- `docs/design/pets.md`
- `docs/design/phone-control.md`
- `docs/design/phone-runtime.md`
- `docs/design/plugin-config.md`
- `docs/design/plugin-seams.md`
- `docs/design/polish-guide.md`
- `docs/design/roleplay.md`
- `docs/design/sharing.md`
- `docs/design/theme-packs.md`
- `docs/design/usage-metrics.md`
- `docs/design/voice-speech.md`
- `docs/design/whale-island.md`
- `docs/design/workshop.md`
