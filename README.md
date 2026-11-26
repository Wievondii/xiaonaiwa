# 小奶蛙 · Codex 智能伙伴

<img src="assets/preview.gif" width="240" alt="小奶娃的十六方向跟视">

小奶蛙是一个自定义 Codex 伙伴，在宠物列表里的名字叫「小奶娃」。平常直立待机，检查结果时会歪头，完成时开心跳一下。光标靠近时有十六个跟视方向。

## Windows 一键安装

1. 从 [GitHub Releases](https://github.com/Wievondii/xiaonaiwa/releases/latest) 下载 `xiaonaiwa-codex-windows.zip`。
2. 解压整个文件夹并双击 `Install.cmd`。
3. 在支持本地自定义宠物的 Codex 桌面应用中，打开外观设置并选择「小奶娃」。如果列表尚未刷新，重开应用。

也可以将 `xiaonaiwa` 文件夹直接放入 `%USERPROFILE%\.codex\pets`。设置过 `CODEX_HOME` 时使用其中的 `pets` 目录。压缩包里已包含图集，安装可离线完成。

## 动作和图集

- 9 项标准动作包括待机、向左和向右移动、挥手、跳跃、失落、等待、专注和检查。
- 16 个跟视方向顺时针排列。左侧动作按画面方向逐格镜像，正上和正下各有自己的姿势。
- v2 透明 PNG 为 1536 × 2288，每格 192 × 208，共 73 个有效画格。播放节奏由 Codex 客户端控制。
- [源图集](codex/xiaonaiwa/spritesheet.png) · [验收记录](docs/validation.md)

## 从源码重新打包

```powershell
./tools/package.ps1
```

生成的 ZIP 位于 `dist/`。若需编辑图集，保持 `codex/xiaonaiwa/pet.json` 的名称和版本字段，替换图集后重新计算打包清单的 SHA-256：

```powershell
./tools/package.ps1 -UpdateChecksum
```

## 许可

安装与打包代码使用 [MIT 许可证](LICENSE)。仓库附带用于安装的小奶娃图集，角色及参考素材所涉及的第三方权利不在代码许可证范围内。此项目是社区自制作品。
