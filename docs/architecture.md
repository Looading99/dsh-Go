# dsh-go-slim 架构与代码地图

> 本仓库是 dsh-Go 的 Android-only、remote-only fork（主分支 `main`，已同步上游 `2.4.0` 系远程子集）。
> 相对上游的删除与行为变化统一见 [fork-changes.md](fork-changes.md)；本文只说明当前保留部分的架构、代码位置和验证入口。
> 源码与测试是唯一事实源；本文若与源码冲突，以源码为准。

## 0. 一页全景

- App：Flutter（`app/lib`）— DSH 自带聊天、远程外部 Agent / ACP（Claude Code / Codex / `agy acp` / 自定义 ACP）、子代理/Agent 团队、Agent 预设、插件市场、主题包、分享、通知。
- 远程主机：`app/lib/remote/`（SSH / 独立 `agent-host` 托管部署 / 直连 DSH Web / Relay / Computer link / 加密离线备份）、`app/lib/state/connection_state.dart`、`hosts_state.dart`、`direct_hosts_state.dart`、`ssh_retention.dart`、`remote_transport.dart`。
- 桥与独立 Agent 主机：`runtime/bridge/`（`dsh-go-bridge`，挂到 DSH 引擎的 `/dsh-go/v1/*` 路由）、`runtime/agent-host/`（作为 `dsh_agent_host` 资产打包，经 SSH 托管部署到远端主机）。
- 桥接测试：`runtime/tests/`。
- Dart 包：`packages/dsh_client`、`packages/dsh_remote`、`packages/dartssh2`。
- 插件 SDK：`sdk/plugin-kit`；市场：`market/`；工具链：`tooling/`。
- 文档：`docs/architecture.md`（本文）、`docs/guide/`（上游指南历史参考）、`docs/design/`（设计稿）；App 内置指南在 `app/assets/skills/dsh-go-guide/`。

## 1. 仓库顶层地图

| 目录 | 作用 |
|---|---|
| `app/` | Flutter App（`lib/` 源码、`test/`、`android/` 原生；仅 Android） |
| `packages/` | `dsh_client`（Host API 客户端）、`dsh_remote`（Relay/P2P）、`dartssh2`（带压缩的 SSH） |
| `runtime/` | `bridge/`（DSH 桥）、`agent-host/`（独立外部 Agent / ACP 主机资产包）、`tests/`（bridge 单测与夹具） |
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

- `HostKind.local` 只是「尚未选择远程主机」的占位；应用只连接远程主机。
- 首启与 onboarding：`app/lib/ui/onboarding/onboarding_flow.dart`、`app/lib/ui/shell/root_gate.dart`；新装流程只有 remoteHost 一步。
- 远程连接：`app/lib/state/connection_state.dart`、`app/lib/remote/ssh/`（含独立 Isolate 传输 `isolated_ssh_transport.dart`）、`app/lib/remote/direct/`、`app/lib/remote/relay/`、`app/lib/remote/computer/`、`app/lib/state/ssh_retention.dart`、`app/lib/state/remote_transport.dart`。
- SSH 认证：`app/lib/remote/ssh/ssh_host_config.dart`（`password` / `privateKey` / `generatedKey` / `none` 四态）、`ssh_key_generation.dart`（Ed25519 生成、公钥与指纹）、`ssh_transport.dart`（连接与错误提示）、`app/lib/ui/remote/ssh_host_form.dart`（表单）、`app/lib/state/hosts_state.dart`（配置与安全存储）。生成密钥的私钥不回到输入框；保存后从私钥派生只读公钥。
- 后台保活：`app/lib/runtime/background_keepalive.dart`。

## 3. 按功能找文件（速查）

功能的可用范围以 [fork-changes.md](fork-changes.md) 为准；下表只列代码位置。

| 功能 | 入口 / 状态 / 适配 |
|---|---|
| DSH 聊天 | `app/lib/ui/chat/chat_screen.dart`、`app/lib/ui/chat/chat_list.dart`、`app/lib/ui/chat/widgets/foldable_message.dart`、`app/lib/ui/chat/dock/question_bar.dart`、`app/lib/ui/session/trajectory_search.dart`、`app/lib/state/chat_state.dart`、`app/lib/state/question_timeout.dart` |
| 文件预览与行号定位 | `app/lib/state/artifacts.dart`、`app/lib/ui/chat/artifact_preview.dart`、`app/lib/ui/chat/preview/line_target.dart`、`app/lib/ui/chat/render/{code_block,markdown_body,windows_markdown_paths}.dart` |
| 远程外部 Agent / ACP | `runtime/agent-host/`（含 `catalog-filter.js` / `agy-replay-images.js`）、`packages/dsh_client/lib/src/agent_backends_api.dart`、`app/lib/remote/ssh/agent_host_{link,package}.dart`、`app/lib/remote/ssh/ssh_directory_browser.dart`、`app/lib/state/agent_{host,backend,backends_scan,live,known,settings,saved_folders,drawer_view}_state.dart`、`app/lib/state/agent_workspace.dart`、`app/lib/ui/chat/agent_chat_screen.dart`、`app/lib/ui/remote/{agents_page,agent_custom_page,agent_settings_page,agent_engine_bar}.dart`、`app/lib/ui/shell/drawer/agent_{session_list,drawer_actions}.dart` |
| 离线对话与应用设置备份 | `app/lib/remote/session_backup/`、`app/lib/ui/remote/{session_backup_page,offline_chat_page}.dart`、`app/lib/state/app_settings_backup.dart`、`app/lib/ui/settings/app_settings_backup_dialog.dart` |
| 远程待处理收件箱 | `packages/dsh_remote/lib/src/attention.dart`、`app/lib/state/remote_attention_state.dart`、`app/lib/ui/shell/drawer/remote_attention.dart` |
| 子代理 / Agent 团队 | `app/lib/ui/agents/team_page.dart`、`app/lib/ui/chat/model_team_option.dart`、`app/lib/state/agents_state.dart` |
| Agent 预设 | `app/lib/ui/features/agent_presets_page.dart`、`app/lib/state/preset_editor_state.dart` |
| 模型供应商 / 辅助模型 | `app/lib/ui/providers/`（含 `auxiliary_models_page.dart`）、`app/lib/state/providers_state.dart`、`app/lib/state/models_state.dart` |
| 引擎参数 | `app/lib/ui/engine_settings/`、`app/lib/state/engine_settings_state.dart` |
| 插件市场 | `app/lib/ui/plugins/`、`app/lib/state/plugins_state.dart` |
| 主题包 | `app/lib/themes/`、`app/lib/state/appearance_state.dart` |
| 启动画面 / 开屏动画 | `app/lib/launch/`（`launch_state.dart`、`launch_animation.dart`、`custom_launch.dart`）、`app/lib/ui/launch/`、`app/lib/ui/settings/appearance/launch_screen_section.dart`、`app/lib/state/launch_screen_state.dart` |
| 分享 | `app/lib/share_code/`、`app/lib/share_hosted/`、`app/lib/ui/share/` |
| Root / Shizuku 授权（设置 › 通用 › 系统权限 › 自更新） | `app/lib/ui/settings/privilege_section.dart`、`app/lib/update/privileged_installer.dart`、`app/lib/state/update_state.dart`；原生 `app/android/app/src/main/kotlin/io/github/ccch1mneyyy/dsh_app/root/RootAccess.kt`、`update/privileged/PrivilegedSelfUpdater.kt` |
| 特权通道 / 自更新安装（Shizuku / Root） | `app/lib/update/privileged_installer.dart`、`app/lib/ui/update/update_sheet.dart`；原生 `app/android/app/src/main/kotlin/io/github/ccch1mneyyy/dsh_app/update/privileged/`、`app/android/app/src/main/kotlin/io/github/ccch1mneyyy/dsh_app/root/RootAccess.kt` |
| 通知与隐私 | `app/lib/notify/`（含 `status_overlay.dart`）、`app/lib/ui/notify/status_overlay_host.dart`、`app/lib/state/notify_state.dart`、`app/lib/state/recents_preview.dart`、`app/lib/ui/settings/privacy_page.dart`；原生 `app/android/app/src/main/kotlin/io/github/ccch1mneyyy/dsh_app/overlay/StatusOverlay{Plugin,Window}.kt` |
| 账号外观与图标快捷方式 | `app/lib/state/account_appearance_state.dart`、`app/lib/ui/account/account_appearance_dialog.dart`、`app/lib/state/icon_shortcut_state.dart`、`app/lib/ui/settings/appearance/icon_shortcut_sheet.dart` |
| 更新 | `app/lib/ui/update/`、`app/lib/state/update_state.dart` |
| 终端 | `app/lib/ui/terminal/`、`app/lib/state/terminal_state.dart`、`app/lib/remote/ssh/ssh_terminal_backend.dart` |
| 协议适配（新协议优先） | `packages/dsh_client/lib/src/workspace_wire.dart`、`packages/dsh_client/lib/src/session_search.dart` |
| 设置索引 | `app/lib/ui/settings/index/spots.dart`、`app/lib/ui/settings/settings_screen.dart` |
| 全部功能 | `app/lib/ui/features/feature_catalog.dart` |
| 本地化 | `app/lib/l10n/parts/`（`tool/l10n_merge.py` 生成 `lib/l10n/gen/`） |

## 4. 架构护栏与验证

- `flutter analyze`、`flutter test`（需 `NO_PROXY=localhost,127.0.0.1` 与 `DSH_TEST_FONT_DIR` 指向 Noto CJK 字体）。
- `node --test runtime/tests/bridge-*.test.mjs runtime/tests/session-deletion-route.test.mjs`（Node 22；保留的 bridge/会话删除测试）。
- `python3 app/tool/l10n_merge.py --check`、`python3 tooling/check_docs_hygiene.py`。
- 构建：`bash tooling/build-apk.sh --debug -f arm64`。
- 禁手改生成物：`app/lib/l10n/gen/`、`app/assets/skills/dsh-go-ui/` 等生成型技能、`sdk/plugin-kit/types/`；`app/assets/skills/dsh-go-guide/` 是手写精简指南。

## 5. 设计稿登记（docs/design/）

> 以下为上游设计稿登记；其中已移除功能的描述只作历史参考，当前范围见 [fork-changes.md](fork-changes.md)。

- `docs/design/agent-hive.md`
- `docs/design/agent-host.md`
- `docs/design/bridge-contract.md`
- `docs/design/companion-social.md`
- `docs/design/companion.md`
- `docs/design/delta-update.md`
- `docs/design/dsh-ui-live-cards.md`
- `docs/design/dsh-ui-rich-replies.md`
- `docs/design/gateway-relay.md`
- `docs/design/libraries-fx.md`
- `docs/design/media-generation.md`
- `docs/design/multi-backend-agents.md`
- `docs/design/native-plugins-protocol.md`
- `docs/design/native-plugins-views.md`
- `docs/design/pets.md`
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
