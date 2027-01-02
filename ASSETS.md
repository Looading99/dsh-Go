# 品牌与图标素材

DSH Go 的源码以 AGPL-3.0 发布（见 [LICENSE](LICENSE)），但下面这些沿用自上游的品牌与图标素材**不在 AGPL-3.0 授权范围内**。它们的版权归上游作者 ccch1mneyyy（DSH-TUI）或对应商标权人所有，保留所有权利。

你可以为了构建、测试和运行本仓库而使用它们。如果你以修改版或衍生作品的身份再发布，请换成自己的名称和素材。

| 素材 | 位置 | 来源 |
|---|---|---|
| DSH Go 品牌标识（鱼尾与气泡） | `app/assets/brand/`；由它生成的 `app/lib/ui/shell/brand_glyph.g.dart`、Android 启动图标 `app/android/app/src/main/res/mipmap-*/` 与 `drawable/ic_launcher_*` | 上游 DSH Go 品牌图形 |
| 鲸鱼尾巴图形 | `app/assets/whale/` | 其中之一为 DeepSeek 官方图标（版权与商标归 DeepSeek 所有，仅用于标示所连服务），其余为上游基于其制作的衍生图标；若权利人要求将予以替换 |
| 外部 Agent 图标 | `app/assets/agents/` | 各外部 Agent（Claude、Codex、Antigravity、Gemini、Qwen、OpenCode、Pi、Goose、MiniMax、DSH）的品牌标识，仅用于连接与切换识别 |

品牌图形的 Dart 代码由 `app/tool/make_brand_mark.py` 从 `app/assets/brand/` 生成；工具脚本本身与其他源码一样以 AGPL-3.0 发布。

本分支已移除上游的桌宠素材、伙伴小屋 Live2D 素材、求 Star 贴纸及端上 ONNX 语音模型。第三方代码、字体、图标与运行时组件许可见 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)。
