# Norman-pong Homebrew Tap

提供作者维护的命令行工具。

## 安装

直接安装指定 formula，Homebrew 会自动添加 Tap，并且只信任该 formula：

```bash
brew install norman-pong/tap/envup
brew install norman-pong/tap/padlink
```

也可以先添加整个 Tap：

```bash
brew tap norman-pong/tap
brew install envup
brew install padlink
```

| Formula | 当前版本 | 安装的命令 | 上游 |
| --- | --- | --- | --- |
| `envup` | 0.4.0 | `envup` | https://github.com/Norman-pong/envup |
| `padlink` | 1.6.2 | `padlinkd`、`padlinkctl` | https://github.com/Norman-pong/padlink |

`padlink` 的首次服务配置、系统权限和手机端安装请参阅[使用指南](https://github.com/Norman-pong/padlink/blob/main/docs/SETUP.md)。Homebrew 安装和测试不会自动启动服务或授予键鼠权限。

## 维护与验证

公式位于 `Formula/`。修改后运行：

```bash
./script/verify
```

该脚本会执行格式检查、在线 audit、源码构建安装和 formula 测试，因此需要本机已安装 Homebrew，并会安装或更新对应软件包。测试不会启动服务、注入键鼠或修改真实环境变量配置。
