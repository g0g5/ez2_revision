# Entropy: Zero 2 — Revision 部署指南

## 1. 安装基础游戏并克隆模组

在 Steam 中安装 **Entropy: Zero 2**（App ID `1583720`）。打开 Steam 安装目录下的 `steamapps/sourcemods/`，在该目录中运行：

```powershell
git clone https://github.com/g0g5/ez2_revision.git ez2_revision
```

确认 `gameinfo.txt` 位于 `steamapps/sourcemods/ez2_revision/gameinfo.txt`。克隆会取得模组的 BSP 地图、VTF 纹理、模型、脚本、着色器字节码和 `bin/` 下的 Windows x86 DLL，可直接使用这些构建产物。

## 2. 补齐外部资源

| 内容 | 获取方式 | 放置位置 |
| --- | --- | --- |
| Revision 的 `custom/` | 向项目维护者索取 `ez2_revision-custom.zip`，将归档解压到模组根目录。 | `steamapps/sourcemods/ez2_revision/custom/` |
| EZ2 原版资源及 Mapbase 内容 | 由 Steam 安装 Entropy: Zero 2。文件缺失时，在 Steam 中验证该游戏的文件完整性。 | EZ2 安装目录下的 `entropyzero2/`、`ep2/`、`episodic/`、`hl2/`、`platform/`，以及 `mapbase/` 下的 `episodic/`、`hl2/`、`css_weapons_in_hl2/` 和 `shared/`。这些目录保留在原位，由 `gameinfo.txt` 挂载。 |

解压后，确认下面七个资源包目录都直接位于 `custom/` 下：

```text
custom/
├── Hammer_EZ2Themed_skins/
├── Hammer_More_Glow_Enemies/
├── Hammer_More_Skeletons/
├── Hammer_More_Walker/
├── Hammer_Support_Division/
├── oicw/
└── wheeltest/
```

## 3. 启动和更新

完全退出并重新启动 Steam，从库中启动 **Revision - An Entropy: Zero 2 Mod**。可在开发者控制台执行 `map ez2_revision_intro`，检查地图能否加载以及模型、材质和声音是否正常。

更新前退出游戏，在 `ez2_revision/` 中运行 `git pull`。维护者发布新版 `custom/` 时，另行获取并更新资源包。

## 按需获取开发文件

- 使用 Hammer 修改地图时，向维护者索取对应的 `.vmf` 源文件。仓库的 `maps/` 提供已编译的 `.bsp` 地图。
- 修改 C++ 或着色器时，另行克隆 [Revision SDK](https://github.com/g0g5/ez2-revision-sdk)，按其构建指南生成 Windows x86 产物。将所需 DLL 从 SDK 的 `sp/game/mod_ez2/bin/` 复制到模组的 `bin/`。更新着色器时，同时将对应的 `sp/game/mod_ez2/shaders/fxc/` 字节码部署到模组的 `shaders/fxc/`。
