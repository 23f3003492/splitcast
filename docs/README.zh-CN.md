<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest"><img src="cover-266kb.webp" alt="Splitcast. Share the sound. Not the earbud. 仅 266 KB."></a>
</p>

<p align="center">
  <b>让电脑的声音同时在最多八副耳机上播放，而应用比你的自拍照还小。</b>
</p>

<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe"><b>⬇ 下载 Windows 版（266 KB）</b></a>
</p>

<p align="center"><sub><a href="../README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt-BR.md">Português</a> · <a href="README.fr.md">Français</a> · <a href="README.de.md">Deutsch</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.bn.md">বাংলা</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.vi.md">Tiếng&nbsp;Việt</a> · <a href="README.id.md">Bahasa&nbsp;Indonesia</a> · <a href="README.ru.md">Русский</a> · <b>简体中文</b> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a></sub></p>

## 整个应用只有 266 KB

<img src="size.svg" width="640" alt="下载大小：Splitcast 266 KB,Voicemeeter 44 MB,WaveSync 51 MB">

只有一个文件。无需安装程序、无需驱动、无需重启、无需账号。

## 一起看电影，不用再分一只耳机

一台笔记本，两个人，两副耳机。Windows 只会把声音送到其中一副。Splitcast 可以同时送到两副，甚至八副。

- 🎧 **任何耳机都行。** 蓝牙、有线或 USB，不限品牌。
- 🎚️ **各调各的音量。** 你大声，他小声。
- ⏱️ **声音同步。** 没有人会提前听到笑点。
- 🌙 **房间保持安静。** 电脑静音后，其他人照样能听。
- 🔒 **保护隐私。** 免费、无需账号、离线可用。
- ⌨️ **人人可用。** 可用键盘操作，并支持屏幕阅读器。

## 安装

选择适合你的方式即可。应用完全相同，都不需要管理员权限。

### winget

```powershell
winget install Splitcast.Splitcast
```

然后打开一个新的终端窗口，输入 `splitcast`。

### 直接下载

**[下载 Splitcast](https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe)** 并打开，无需安装。

> [!TIP]
> Windows 可能会提示无法识别此应用。任何没有付费证书的新程序都会出现这个提示，并不代表发现了问题。请选择
> **更多信息**，然后选择**仍要运行**。

### 添加到“开始”菜单

将以下命令粘贴到 PowerShell：

```powershell
irm https://raw.githubusercontent.com/23f3003492/splitcast/main/install.ps1 | iex
```

### 更新 · 卸载

| | 更新 | 卸载 |
|---|---|---|
| **winget** | `winget upgrade Splitcast.Splitcast` | `winget uninstall Splitcast.Splitcast` |

## 三步开始

1. **打开** Splitcast。
2. **勾选**所有要一起听的设备。
3. 点击 **Share**。

## 支持的设备

只要 Windows 能在某个设备上播放声音，Splitcast 就能共享给它：蓝牙、有线和 USB 耳机，音箱，以及通过 HDMI 或
DisplayPort 连接的电视和显示器。

支持 64 位的 **Windows 11，以及 Windows 10 1607 或更高版本**。我们已在 Windows 11 上测试过蓝牙耳机、内置扬声器和
FxSound。你用的是别的设备？**[告诉我们效果如何](https://github.com/23f3003492/splitcast/issues/new?template=device.yml)**。

## 遇到问题？

- **声音比画面慢：** 把其中一副耳机设为 Windows 的输出设备，再共享给其他耳机。
- **有人先听到声音：** 在那一行点击 **Sync**，拖动滑块直到两边一致。
- **声音像打电话：** 有应用正在使用耳机的麦克风。在 **设置 → 系统 → 声音 → 输入** 中改选电脑自带的麦克风。
- **列表里没有我的耳机：** 确认它已连接到 Windows，而不是连接着手机。

更多帮助请看[完整指南](troubleshooting.md)(英文)，或[报告问题](https://github.com/23f3003492/splitcast/issues/new/choose)，可以用中文填写。

如果 Splitcast 帮到了你，点个 ⭐ 能让更多人发现它。

<sub>[MIT 许可证](../LICENSE)。如发现翻译有误，欢迎告诉我们。</sub>
