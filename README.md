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

## 4. 配置 Hammer 和 Hammer++

向维护者索取 `.vmf` 源文件。`maps/` 中的 `.bsp` 是编译结果。**用 Hammer++ 编辑和保存 `ez2_revision_01a.vmf` 主文件**。原版 Hammer 可用于检查地图，但保存时会丢弃 `vertices_plus` 等 Hammer++ 扩展数据，请另存副本。

1. 在两个编辑器各自的 **Tools → Options → Game Configurations** 中选择或新建 `EZ2 Revision`，将 **Game Directory** 指向包含 `gameinfo.txt` 的 `steamapps/sourcemods/ez2_revision/`。
2. **Game Data files** 只添加 `ez2_revision/fgd/EntropyZero2.fgd`。它会自动加载同目录的 `base.fgd` 和其他实体定义。不要另加原版 `bin/base.fgd` 或 `bin/halflife2.fgd`。
3. 更新时退出编辑器，在模组根目录运行 `git pull`，让整套 `fgd/` 和 `bin/game_shader_dx9.dll` 一起更新。手动部署时也要从同一版本复制整个 `fgd/` 和配套 DLL。重启编辑器后再开图。

**脚本字段缺失或出现 FGD 错误：** 检查 EZ2 的 `bin/GameConfig.txt` 和 `bin/hammerplusplus/hammerplusplus_gameconfig.txt` 中各自的 Revision 配置，确认只有上述 `GameData0`。即使只有一个入口，同目录文件解析失败后，编辑器也可能从工作目录重试同名文件，导致原版定义覆盖 Revision 的字段。先处理第一条解析错误；若仍崩溃，记录编辑器版本和实际读取的 `.fgd` 路径。Hammer++ 自带的 `hammerplusplus_fgd.fgd` 是正常加载项。

**原版 Hammer 加载大图时崩溃：** 确认编辑器加载的是 Revision 的 `bin/game_shader_dx9.dll`。该 DLL 在原版 `hammer.exe` 加载地图前启用 `mod_lock_mdls_on_load`，防止预览使用的模型头被缓存淘汰。可在 **Map → Entity Report** 按 `fog_volume` 筛选，打开 01a 首项的 **Properties**，检查 **Entity Scripts**、**Script think function** 和 **Fog Name = fog_interior**。

## 按需构建开发文件

修改 C++ 或着色器时，另行克隆 [Revision SDK](https://github.com/g0g5/ez2-revision-sdk)，按其构建指南生成 Windows x86 产物。将所需 DLL 从 SDK 的 `sp/game/mod_ez2/bin/` 复制到模组的 `bin/`。更新着色器时，同时将对应的 `sp/game/mod_ez2/shaders/fxc/` 字节码部署到模组的 `shaders/fxc/`。
