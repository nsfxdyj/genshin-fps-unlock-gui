# 原神 FPS 解锁器 GUI 版 (genshin-fps-unlock-gui)

基于 [xiaonian233/genshin-fps-unlock](https://github.com/xiaonian233/genshin-fps-unlock) 的 GUI 改写版（当前适配上游 **7.3** 核心）。
核心解锁逻辑与上游一致，仅重写交互层：**图形界面、Unicode 宽字符（任何系统代码页下都不乱码）、无控制台黑框、托盘驻留**。

![预览](gui-preview.png)

## 与上游版本的差异

| 项目 | 上游控制台版 | 本 GUI 版 |
| --- | --- | --- |
| 界面 | 控制台窗口 | 图形窗口，可填帧率、填启动参数 |
| 中文显示 | 依赖系统代码页（非 GBK 代码页会乱码） | Unicode 宽字符，与系统代码页无关 |
| 窗口行为 | 关掉即退出 | 关闭最小化到托盘；退出前自动恢复 60 帧 |
| 启动参数 | 靠快捷方式追加参数 | 界面填写并持久化到 `fps_config.ini` |
| 帧率设置 | 只能热键调节 | 输入框直接填 60–1000 |

## 使用说明

1. 从 [Releases](../../releases) 下载 `unlockfps-gui.exe`，放到任意目录（不要放进游戏目录）
2. **以管理员身份运行**（右键 → 以管理员身份运行；游戏本身需要管理员权限，必须由解锁器拉起才有效）
3. 首次运行：先手动开一次游戏，解锁器会自动记录游戏路径（只需一次）；以后直接点"启动游戏"
4. 运行游戏前确保游戏未在运行；解锁器须保持运行
5. 可选：勾选"启动后隐藏到托盘"；填启动参数（如 `-popupwindow`）

**热键**（按一次改一次，不是长按）：

- `F9`：开 / 关（60 ↔ 上次设置值）
- `右Ctrl + ↑ / ↓`：±20
- `右Ctrl + ← / →`：±2

配置文件 `fps_config.ini` 在 exe 同目录（隐藏文件），可手动改 `FPS=` 和 `hide=`。

## 自行编译

需要 Visual Studio 2019/2022（含 MSVC v142 工具集和 Windows SDK 10）：

```bat
build-gui.bat
```

或直接：

```bat
msbuild unlockfps-gui\unlockfps-gui.vcxproj /p:Configuration=Release /p:Platform=x64
```

`unlockfps/` 目录保留原版控制台源码，编译方式相同（`unlockfps.sln` 参见上游）。

## 杀毒软件报毒说明

本程序因向游戏进程注入 shellcode 实现帧率修改（`VirtualAllocEx` + `WriteProcessMemory` + `CreateRemoteThread`），行为特征与注入型木马相似，**极易被杀毒软件启发式误报**（如 Windows Defender 报 `Trojan:Win32/Pomal!rfn`，这是信誉类启发式检测，非特征码命中）。

建议：**从源码自行编译**（本仓库提供了完整源码与一键编译脚本），这是避免误报最可靠的方式。若信任 Release 二进制，请将所在目录加入杀毒软件排除项。

## 致谢与许可

- 上游：[xiaonian233/genshin-fps-unlock](https://github.com/xiaonian233/genshin-fps-unlock)（MIT，Copyright 2024 RiceCake）
- 上游致谢的原始作者：winTEuser、34736384、Euphony_Facetious
- 本改写版以 MIT 许可发布，见 [LICENSE](LICENSE)

## 免责声明

本工具仅供学习交流使用，通过内存修改实现游戏内帧率上限调整，**使用可能导致游戏账号被处罚的风险由使用者自行承担**。与 miHoYo / HoYoverse 无关，"原神"、"Genshin Impact" 等商标归其权利人所有。
