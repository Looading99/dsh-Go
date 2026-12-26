# services/share-worker

DSH Go 配套 Cloudflare Worker 服务：承载加密对话分享链接、市场统计、下载 / 测试版发布、用量上报与官网静态资源。创意工坊、宠物 / 适配表市场、鲸屿与鱼社交路由已随 fork 裁剪移除。

- 分享与部署设计：[docs/design/sharing.md](../../docs/design/sharing.md)
- 内置 Unicode 15.0 许可：[third_party/Unicode-15.0-LICENSE.txt](third_party/Unicode-15.0-LICENSE.txt)

## 验证

```sh
python3 app/tool/make_replay_viewer.py
(cd services/share-worker && npm ci --ignore-scripts --no-audit --no-fund)
(cd services/share-worker && npm run typecheck && npm test)
```

Shell 脚本类测试还需要 `jq`；GitHub 下载计数脚本的测试还需要 `gh`。
