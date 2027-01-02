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

## Size

<img src="docs/size.svg" width="640" alt="Download size: Splitcast 266 KB, Voicemeeter 44 MB, WaveSync 51 MB">

The whole app is one 266 KB exe. There's no installer, driver or runtime to go with it. CI fails the build if it goes
over 275 KB.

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

### winget

```powershell
winget install Splitcast.Splitcast
```

Run it with `splitcast` from a new terminal. winget can lag a few days behind the releases here.

### Download

Get [splitcast.exe](https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe) and run it. Older versions and zips are on the
[releases page](https://github.com/23f3003492/splitcast/releases).

The exe isn't code signed, so SmartScreen will probably warn you the first time. Click **More info**, then
**Run anyway**.

### PowerShell script

```powershell
irm https://raw.githubusercontent.com/23f3003492/splitcast/main/install.ps1 | iex
```

Installs the latest release for the current user, checks its SHA-256 and adds a Start menu shortcut. Run it again to
update. [Read the script](install.ps1) first if you like.

### Updating and uninstalling

Quit Splitcast first.

| | Update | Uninstall |
|---|---|---|
| winget | `winget upgrade Splitcast.Splitcast` | `winget uninstall Splitcast.Splitcast` |
| exe | Replace the file | Delete the file |
| Script | Run it again | See below |

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/23f3003492/splitcast/main/install.ps1))) -Uninstall
```

The script also deletes your settings. With the other two they stay in `%APPDATA%\Splitcast`. Turn off **Open when I
sign in** before uninstalling those, or the startup entry is left behind.

### Verifying a release

Each release includes a `SHA256SUMS.txt`. The files are built by GitHub Actions and attested, so you can check where
they came from with the [GitHub CLI](https://cli.github.com):

```powershell
gh attestation verify splitcast.exe --repo 23f3003492/splitcast
```

## Usage

1. Connect your headphones to Windows as usual.
2. Open Splitcast and tick the devices you want.
3. Press **Share**.

## Compatibility

64-bit Windows 11, or Windows 10 version 1607 and later. It should also run on Windows 11 on ARM through emulation, but
that's untested.

Anything Windows lists as its own sound output should work, including HDMI and DisplayPort screens. If the default
output is an enhancer like FxSound, Splitcast looks for the real headphones behind it.

So far it has been tested on Windows 11 with Bluetooth earbuds, built-in speakers and FxSound. If you try it with
something else, [please report how it went](https://github.com/23f3003492/splitcast/issues/new?template=device.yml),
working or not.

## Troubleshooting

**Audio is behind the video.** Set one pair of headphones as the Windows output and share to the others. Most players
correct for the delay of the default output only.

**Two speakers echo.** Press **Sync** on the one you hear first and delay it until they line up.

**Headphones sound like a phone call.** Something is using their microphone, which switches Bluetooth headphones to a
low quality mode. Pick another microphone in **Settings → System → Sound → Input**.

**Bluetooth drops out.** All the headphones share one Bluetooth radio, and some laptops can't keep up with several.
Move closer, use fewer, or add a USB Bluetooth adapter.

**A device is missing.** Make sure Windows shows it as connected and not only paired. Phones often grab headphones back.

There's more in the [troubleshooting guide](docs/troubleshooting.md). If that doesn't help,
[open an issue](https://github.com/23f3003492/splitcast/issues/new/choose).

## Alternatives

| | **Splitcast** | Windows 11 Shared Audio | WaveSync 1.1.1 | Voicemeeter |
|---|:---:|:---:|:---:|:---:|
| Works with ordinary headphones | ✅ | ❌ [LE Audio only][le] | ✅ | ✅ |
| Devices at once | **8** | [2][le] | Not stated | [3 in Banana][banana] |
| Keeps devices in time | ✅ | Not stated | ❌ | Not checked |
| Ready without a restart | ✅ | ✅ | ✅ | ❌ [needs one][manual] |
| Download | **266 KB** | Built in | 51 MB | 44 MB |

<sub>If any of this is out of date, open an issue or a pull request.</sub>

[le]: https://www.techrepublic.com/article/news-windows-11-two-bluetooth-headphones/
[banana]: https://www.vb-audio.com/Voicemeeter/banana.htm
[manual]: https://vb-audio.com/Voicemeeter/VoicemeeterBanana_UserManual.pdf

## Building

You need Blood 0.0.28, LLVM 16 or later and the Visual Studio C++ build tools. Then:

```powershell
.\build.ps1 -Test
```

[CONTRIBUTING.md](CONTRIBUTING.md) has the details.

## How it works

Splitcast is written in [Blood](https://github.com/anomalyco/blood) and calls the Windows audio APIs directly. Every
sound device runs on a slightly different clock, so it speeds each one up or slows it down by up to 0.2% to stop them
drifting apart. [docs/how-it-works.md](docs/how-it-works.md) goes into more depth, and changes are listed in the
[changelog](CHANGELOG.md).

## License

[MIT](LICENSE)
