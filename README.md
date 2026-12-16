# 星落九霄 · Astra Starfall

> 我是 Astra，世上无难事，只怕有星人。

一颗星穿过银河，在云端化作白龙，掠过悬桥，落入月下的湖面。这是为 **Windows 版 Codex 和 ChatGPT** 制作的中文开场动画。开场长 25.8 秒，画面为 1080p、60 帧，带中文字幕和立体声配音。

[![星落九霄的三个镜头，星光掠过行星、白龙穿云、星轨环月](Starfall.jpg)](https://github.com/Itachi-2003/astra-starfall/releases/download/v1.0.0/Astra-Starfall-Preview.mp4)

**[下载安装包](https://github.com/Itachi-2003/astra-starfall/releases/download/v1.0.0/Astra-Starfall-1.0.0-Setup.exe)**　·　[预览动画](https://github.com/Itachi-2003/astra-starfall/releases/download/v1.0.0/Astra-Starfall-Preview.mp4)　·　[全部发布文件与校验值](https://github.com/Itachi-2003/astra-starfall/releases/tag/v1.0.0)

## 使用

1. 在 Windows 10 或 11 上运行安装包。需要随 Windows 登录启动时，保留安装向导里的自启动选项。
2. 启动 Codex 或 ChatGPT。客户端已经打开时，点击托盘星形图标，选择「播放一次开屏动画」即可预览。
3. 点「跳过」可以直接进入背景。片尾的月光和星轨会继续无声循环，鼠标点击直接落到下方的应用。拖动「背景不透明度」即可实时调整，范围为 0% 到 80%，默认 10.1%。

右键托盘图标可以暂停、关闭或改用静态背景，也可以单独调节开屏音量。如有其他开屏工具正在运行，请先退出，避免两层画面重叠。

播放器通过独立的 WPF 浮层跟随窗口，不修改客户端文件。设置保存在 `%APPDATA%\AstraStarfall`，运行日志保存在 `%LOCALAPPDATA%\AstraStarfall`。退出托盘程序后可在 Windows 的「已安装的应用」中卸载。

安装包未做代码签名。下载后可用 `Get-FileHash .\Astra-Starfall-1.0.0-Setup.exe` 核对 [SHA-256 校验值](https://github.com/Itachi-2003/astra-starfall/releases/download/v1.0.0/SHA256SUMS.txt)。

## 从源码构建

下载 [本版素材包](https://github.com/Itachi-2003/astra-starfall/releases/download/v1.0.0/Astra-Starfall-1.0.0-Media.zip)，解压到仓库根目录。确认 `assets` 下有 `Starfall.mp4`、`Orbit.mp4` 和 `Still.png`，再用 Windows PowerShell 运行以下命令。

```powershell
.\build.ps1
.\build\AstraStarfall.exe
```

构建使用 .NET Framework 4.8 自带的 C# 编译器。只检查代码可以运行 `.\build.ps1 -CodeOnly`。打包安装程序时，先完整构建，再用 Inno Setup 6 编译 [Starfall.iss](Starfall.iss)。

## 参考与许可

本项目部分参考了 [wynneceles 的「龙娘拔剑」开场动画](https://github.com/wynneceles/ai-boot-animations/releases/tag/gpt-v1.5.0)。Windows 播放器基于该项目的 [GPT Boot Animation v1.5.0](https://github.com/wynneceles/ai-boot-animations) 源码改编，沿用了窗口跟随、点击穿透和循环交接机制。感谢原作者 **wynneceles**。

本版只收录「星落九霄」，为它单独制作了月夜片尾、配乐和无声循环，并调整了播放器的过渡时序和设置界面。中文配音使用 Qwen3-TTS 制作，画面文字使用 Ma Shan Zheng 和 Cormorant Garamond。

播放器和构建脚本按 [GNU GPL v3](LICENSE) 开源。视频、音轨和预览图与代码分开管理，代码许可不涵盖这些媒体素材。
