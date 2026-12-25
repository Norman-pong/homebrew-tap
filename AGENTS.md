# Homebrew Tap 协作约定

始终使用简体中文回复用户。

## 发布来源

- `Formula/` 是唯一公式目录，不在仓库根目录重复放置同名公式。
- `envup` 使用 crates.io 不可变源包；版本与校验和必须和官方索引一致。
- `padlink` 使用 `vX.Y.Z` daemon tag 源包，并按上游 `.goreleaser.yaml` 注入两个二进制的版本号。APP 使用独立版本号，不得混入 formula 更新检测。
- 更新版本时同步修改 URL、SHA-256、README 版本表，并运行 livecheck。

## 安全边界

- formula 测试不得写入真实用户配置、注册表或系统会话，不得启动服务或执行键鼠注入。
- `envup` 测试必须设置隔离的 `ENVUP_CONFIG_DIR`。
- 不通过关闭 Homebrew 沙箱、禁用完整性校验或修改系统安全策略来解决构建问题。
- 提交、推送和外部发布分别取得授权；提交信息遵循 Homebrew 公式命名习惯。

## 验证

在仓库根目录运行 `./script/verify`，覆盖 Ruby 格式、在线 audit、源码安装和两个 formula 的测试。脚本会安装或更新本机软件包，但不应启动服务。

专项更新检测：

```bash
brew livecheck norman-pong/tap/envup
brew livecheck norman-pong/tap/padlink
```

远端发布后至少各执行一次 `brew install --build-from-source norman-pong/tap/<formula>`，再从实际安装的命令核对版本。仅 audit 或本地编译通过不能替代远端安装入口验收。
