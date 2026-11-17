# Revision 游戏内容

本仓库跟踪 Entropy: Zero 2 模组的地图、模型、材质及配套内容，并同步可直接使用的 Windows x86 DLL。BSP 和 VTF 由 Git LFS 管理。

## 检出和更新

1. 安装 Git LFS，将仓库克隆到 Steam 的 `steamapps/sourcemods/ez2_revision/`，然后在克隆目录中运行 `git lfs pull`。
2. 从项目维护者取得固定的 `ez2_revision-custom.zip`，在模组根目录解压得到 `custom/`。按 `gameinfo.txt` 提供 Entropy: Zero 2 和所需的 Mapbase 等游戏依赖。
3. 使用仓库内已有的 `bin/` DLL 启动游戏，无需在本机从 SDK 构建。更新前先退出游戏，再执行 `git pull` 和 `git lfs pull`。

## 固定资源包

`gameinfo.txt` 会在根目录素材之前挂载 `custom/*`。复现基线时使用归档中的同一套资源包。

- `Hammer_EZ2Themed_skins`
- `Hammer_More_Glow_Enemies`
- `Hammer_More_Skeletons`
- `Hammer_More_Walker`
- `Hammer_Support_Division`
- `oicw`
- `wheeltest`

归档日期为 2026-11-17。`ez2_revision-custom.zip` 的 SHA-256 为 `2ce852abe6355470fe84fc09a91f429f2131d01a825471d4caa76ffeb9fc4374`。同期完整的 `bin/`（含 PDB）备份为 `ez2_revision-bin.zip`，SHA-256 为 `d6bbebe2c9417b9e788339866f3f923538800cb1461a234b4932cf59bb5261dd`。

## DLL 基线

首提交使用已经部署到 Steam 模组目录的 DLL。

| 文件 | SHA-256 |
| --- | --- |
| `bin/client.dll` | `bcb7de6f2d59587d950927b6f66ce0789ea963c8e11a8e9d228a0c2d03c10864` |
| `bin/discord-rpc.dll` | `ef7404768c7183bdce9e46666a121a89b77be40060d0aea4d67804cf0e5ce6d8` |
| `bin/game_shader_dx9.dll` | `6538feff05fb704f44cf33131dc708532ee8f0c6967b7943e092b6feea34be2f` |
| `bin/server.dll` | `0564bd6116d962a7da7076be17f2c39c85708178f22cbb27bbf12d611a5bd7b7` |

建立基线时，`revision-sdk` 的 HEAD 是 `cef5ab55166c2a17912f625aacaa2a17cb1ba014`。部署目录的 `client.dll` 和 `discord-rpc.dll` 与当时 SDK 输出的文件哈希不同。后续更新 DLL 时，从 `revision-sdk/sp/game/mod_ez2/bin/` 选取同一构建批次的变更产物，连同与之配套的资源一起提交，并在提交说明中记录实际使用的 SDK 提交号。

首版地图包含编译后的 BSP 和节点图。主线地图的 VMF 源文件位置待确认。
