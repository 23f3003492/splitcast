<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest"><img src="docs/cover-266kb.webp" alt="Splitcast. Share the sound. Not the earbud. Only 266 KB."></a>
</p>

<p align="center">
  <b>Play your PC's sound on up to eight headphones at once, with an app smaller than your selfie.</b>
</p>

<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe"><img src="https://img.shields.io/badge/Download_for_Windows-266_KB-5ce6c2?style=for-the-badge&labelColor=12161e" alt="Download for Windows, 266 KB"></a>
</p>

<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest"><img src="https://img.shields.io/github/v/release/23f3003492/splitcast?style=flat-square&color=5ce6c2&labelColor=12161e&label=version" alt="Latest version"></a>
  <a href="https://github.com/23f3003492/splitcast/actions/workflows/ci.yml"><img src="https://img.shields.io/github/actions/workflow/status/23f3003492/splitcast/ci.yml?branch=main&style=flat-square&labelColor=12161e&label=build" alt="Build status"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/open_source-MIT-5ce6c2?style=flat-square&labelColor=12161e" alt="Open source, MIT licence"></a>
</p>

<p align="center"><sub><b>English</b> · <a href="docs/README.es.md">Español</a> · <a href="docs/README.pt-BR.md">Português</a> · <a href="docs/README.fr.md">Français</a> · <a href="docs/README.de.md">Deutsch</a> · <a href="docs/README.it.md">Italiano</a> · <a href="docs/README.nl.md">Nederlands</a> · <a href="docs/README.pl.md">Polski</a> · <a href="docs/README.hi.md">हिन्दी</a> · <a href="docs/README.bn.md">বাংলা</a> · <a href="docs/README.tr.md">Türkçe</a> · <a href="docs/README.vi.md">Tiếng&nbsp;Việt</a> · <a href="docs/README.id.md">Bahasa&nbsp;Indonesia</a> · <a href="docs/README.ru.md">Русский</a> · <a href="docs/README.zh-CN.md">简体中文</a> · <a href="docs/README.ja.md">日本語</a> · <a href="docs/README.ko.md">한국어</a></sub></p>

<br>

## 266 KB. That's all of it.

<img src="docs/size.svg" width="640" alt="Download size: Splitcast 266 KB, Voicemeeter 44 MB, WaveSync 51 MB">

One file. No installer, no driver, no restart, no account, and nothing else to download. When it's idle it uses no
processor time. Every update is checked automatically and **can't be released if it grows past 275 KB**.

<sub>Published download sizes, checked 1 January 2027.</sub>

<img src="docs/demo.webp" align="right" width="300" alt="Pressing Share: sound flows from the PC and splits to two listeners">

## What it does

Windows plays sound to one output at a time. If two people want to watch something on the same laptop with their own
headphones, one of them is out of luck.

Splitcast captures whatever the PC is playing and sends it to up to eight outputs at once.

- Works with Bluetooth, wired and USB headphones. They don't need to match or support LE Audio.
- Each output has its own volume.
- Outputs are kept in sync while they play, with a manual offset if one is still early.
- The PC itself can be muted while the headphones keep playing.
- Runs offline. No account, no telemetry.
- Usable from the keyboard and with a screen reader.

<br clear="right">

## Install

Pick whichever suits you. It's the same app each way, and none of them needs admin rights.

| | Good for | Start menu | To update |
|---|---|:---:|---|
| **[winget](#winget)** | One command, built into Windows 11 | – | One command |
| **[Download](#download)** | Trying it straight away | – | Download it again |
| **[PowerShell script](#powershell-script)** | Keeping it like a normal app | ✅ | Run it again |

### winget

```powershell
winget install Splitcast.Splitcast
```

Then open a new terminal and type `splitcast`. New versions can reach winget a few days after they appear here.

### Download

**[Download splitcast.exe](https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe)** and open it. That's the whole app, so keep it anywhere you like. Older versions
and a zip are on the [releases page](https://github.com/23f3003492/splitcast/releases).

> [!TIP]
> Windows may say it doesn't recognise the app. It shows this for any new program without a paid certificate; it
> doesn't mean something was found. Choose **More info**, then **Run anyway**.

### PowerShell script

```powershell
irm https://raw.githubusercontent.com/23f3003492/splitcast/main/install.ps1 | iex
```

Downloads the latest version, checks it against its published checksum and adds Splitcast to your Start menu.

<details>
<summary><b>Update or remove it</b></summary><br>

Close Splitcast first. If you turned on **Open when I sign in**, turn it off before removing the app.

| | Update | Remove |
|---|---|---|
| **winget** | `winget upgrade Splitcast.Splitcast` | `winget uninstall Splitcast.Splitcast` |
| **Download** | Replace the file with the new one | Delete the file |
| **PowerShell script** | Run the same command again | Run the command below |

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/23f3003492/splitcast/main/install.ps1))) -Uninstall
```

The script also removes your settings. The other two leave them in `%APPDATA%\Splitcast`, which you can delete.
</details>

<details>
<summary><b>Check your download, or build it yourself</b></summary><br>

Every release lists its checksums in `SHA256SUMS.txt`. Compare them with your file:

```powershell
Get-FileHash splitcast.exe
```

Releases are built by GitHub from the code in this repository. With the [GitHub CLI](https://cli.github.com) you can
confirm that yours was:

```powershell
gh attestation verify splitcast.exe --repo 23f3003492/splitcast
```

To build it from source, follow the [contributing guide](CONTRIBUTING.md).
</details>

## Start in three steps

1. **Open** Splitcast.
2. **Tick** everyone who should listen.
3. Press **Share**.

## Works with

**If Windows can play sound through it, Splitcast can share to it.**

| | |
|---|---|
| 🎧 **Bluetooth** | Earbuds, headphones, neckbands, speakers and older mono headsets |
| 🔌 **Wired** | Headphones and speakers your PC lists as their own output |
| 🎮 **USB** | Headsets, sound cards and wireless dongles |
| 📺 **Screens** | TVs and monitors over HDMI or DisplayPort |
| 🎛️ **Sound enhancers** | FxSound and similar. Splitcast finds the headphones behind them |

**Windows 11, and Windows 10 from version 1607**, 64-bit. Windows 11 on ARM should run it through its built-in
emulation.

We've tested Bluetooth earbuds, built-in speakers and FxSound on Windows 11. Got something else?
**[Tell us how it works](https://github.com/23f3003492/splitcast/issues/new?template=device.yml)**. It takes a minute and
helps everyone with the same device.

## Something not right?

<details>
<summary><b>Sound is behind the picture</b></summary><br>

Make one pair of headphones the Windows output, and share to the others. Video players adjust for the Windows output,
but not for devices added later.
</details>

<details>
<summary><b>Two speakers echo</b></summary><br>

Press **Sync** on the one you hear first, and hold it back until they match.
</details>

<details>
<summary><b>Headphones sound quiet, muffled or noisy</b></summary><br>

An app is probably using their microphone, which drops Bluetooth headphones to phone-call quality. Splitcast warns you
when it happens. In **Windows Settings → System → Sound → Input**, choose your PC's own microphone instead.
</details>

<details>
<summary><b>Bluetooth keeps cutting out</b></summary><br>

All Bluetooth headphones share one radio, and some laptops can't feed several. Sit closer, use fewer, or add a USB
Bluetooth adapter. Wired and USB headphones don't have this limit.
</details>

<details>
<summary><b>My headphones don't show up</b></summary><br>

Check that Windows says they are connected, not just paired. If your phone is using them, disconnect them there.
</details>

<details>
<summary><b>Does it record or send anything?</b></summary><br>

No. It never goes online, and holds about a second of sound in memory while it works. It saves only your settings.
</details>

Still stuck? See the [full troubleshooting guide](docs/troubleshooting.md), or [report a problem](https://github.com/23f3003492/splitcast/issues/new/choose).

## Why not just use…

| | **Splitcast** | Windows 11 Shared Audio | WaveSync 1.1.1 | Voicemeeter |
|---|:---:|:---:|:---:|:---:|
| Works with ordinary headphones | ✅ | ❌ [LE Audio only][le] | ✅ | ✅ |
| Devices at once | **8** | [2][le] | Not stated | [3 in Banana][banana] |
| Keeps devices in time | ✅ | Not stated | ❌ | Not checked |
| Ready without a restart | ✅ | ✅ | ✅ | ❌ [needs one][manual] |
| Download | **266 KB** | Built in | 51 MB | 44 MB |

<sub>Something out of date? Please open an issue.</sub>

[le]: https://www.techrepublic.com/article/news-windows-11-two-bluetooth-headphones/
[banana]: https://www.vb-audio.com/Voicemeeter/banana.htm
[manual]: https://vb-audio.com/Voicemeeter/VoicemeeterBanana_UserManual.pdf

## For the curious

Splitcast is written in [Blood](https://github.com/anomalyco/blood) and talks straight to Windows, which is why it's so
small. **[See how it works](docs/how-it-works.md)**, [build it yourself](CONTRIBUTING.md), or
[read what's new](CHANGELOG.md).

Ideas and pull requests are welcome. If Splitcast saved your film night, a ⭐ helps others find it.

<sub>[MIT licence](LICENSE). Free to use, change and share.</sub>
