<div align="center">

<img src="assets/splitcast.svg" width="88" alt="">

# Splitcast

**The headphone splitter for Bluetooth.**<br>
One Windows PC, up to eight headphones and speakers, all in time. In 213 KB.

[Download](https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe) · [How it compares](#how-it-compares) · [How it works](#how-it-works) · [Changelog](CHANGELOG.md)

[![CI](https://github.com/23f3003492/splitcast/actions/workflows/ci.yml/badge.svg)](https://github.com/23f3003492/splitcast/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/23f3003492/splitcast?color=5ce6c2)](https://github.com/23f3003492/splitcast/releases/latest)
[![Licence](https://img.shields.io/badge/licence-MIT-5ce6c2)](LICENSE)

<img src="docs/splitcast.png" width="820" alt="Splitcast sharing a PC's sound with a pair of Bluetooth earbuds in the dark theme, and showing how to add headphones in the light theme">

</div>

Watch a film together on one laptop while everyone listens on their own headphones. Splitcast plays
whatever your PC is playing through all of them at once. It is free, open source and works offline.

## Get it

Download [`splitcast.exe`](https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe) and run
it. There is nothing to install. To get a Start menu shortcut as well, paste this into PowerShell:

```powershell
irm https://raw.githubusercontent.com/23f3003492/splitcast/main/install.ps1 | iex
```

The app isn't code-signed yet, so Windows may warn you the first time: choose **More info**, then
**Run anyway**. Each release lists SHA-256 checksums and can be traced to the commit that built it
with `gh attestation verify splitcast.exe --repo 23f3003492/splitcast`.

## Use it

1. Connect everyone's headphones in Windows Bluetooth settings.
2. Open Splitcast and switch on everyone who should listen. Headphones start switched on.
3. Press **Share**.

While you are sharing, closing the window keeps the sound going. Click the tray icon to bring it back,
or right-click it to stop or quit.

- **Best lip sync:** make one pair of headphones the Windows output and share to the others. Video
  players allow for the delay of the Windows output, but not of devices added afterwards.
- **Speakers in one room:** press **Sync** on whichever you hear first and hold it back until the echo goes.
- **Late at night:** switch off **This PC**. The others still hear everything, and it comes back on when you stop.

## How it compares

| | **Splitcast** | Windows 11 Shared Audio | WaveSync 1.1.1 | Voicemeeter |
|---|---|---|---|---|
| Download | **115 KB** | Built in | 51 MB | 44 MB |
| Works with ordinary Bluetooth headphones | **Yes** | No, needs [LE Audio][le] in the PC and both headsets | Yes | Yes |
| Devices at once | **8** | [2][le] | Not stated | [3 hardware outputs][banana] in Banana |
| Corrects for clock drift | **Yes** | Not stated | Not in its source | Not checked |
| Installs a driver, needs a restart | **No** | No | No | [Yes][manual] |
| Open source | **MIT** | No | MIT | No |

Sizes are the published downloads on 31 December 2026: the Splitcast zip, WaveSync's installer and
the standard Voicemeeter zip. If something here is out of date, please open an issue.

[le]: https://www.techrepublic.com/article/news-windows-11-two-bluetooth-headphones/
[banana]: https://www.vb-audio.com/Voicemeeter/banana.htm
[manual]: https://vb-audio.com/Voicemeeter/VoicemeeterBanana_UserManual.pdf

### Measured

On a Core i9-13900H laptop running on battery, Windows 11, sharing with OnePlus Nord Buds 3 Pro:

| | |
|---|---|
| Processor, sharing from the tray | 1.7% of one core |
| Processor, sharing with the window open | 7% of one core |
| Processor, idle | 0% |
| Memory | 23 MB private |
| Drift over 6 seconds of recorded output | 0.12 ms |
| Moving the delay by 100 ms | moved the sound by 99.96 ms |
| Gaps in 12 seconds | 0 |

Measure any app the same way with `.\tools\bench.ps1 splitcast, WaveSync`. We have not measured the
others' memory or processor use, so we make no claim about it.

## Good to know

- Bluetooth adapters have limited bandwidth. If sound breaks up with several headphones, use fewer or
  add a USB Bluetooth adapter.
- The device Windows plays through can't be delayed, only the listeners.
- After 15 seconds of silence Splitcast lets headphones rest, then wakes them when sound returns. An
  open stream can make some earbuds hiss faintly.
- Audio enhancers such as FxSound add their own delay, about a quarter of a second on our test PC.
- Windows' low-quality "hands-free" devices are left out on purpose.
- The blur behind the window needs Windows 11 with transparency effects on. Energy saver turns it off.
- Screen readers aren't supported yet. The keyboard is: Tab, Space, arrow keys and Esc.

## How it works

```
Windows output ─► loopback capture ─► 1.4 s history ─┬─► listener 1   own delay, volume, clock
                                                     ├─► listener 2
                                                     └─► … up to 8
```

Every sound device runs on its own clock, and they disagree slightly: enough to put two headphones a
large fraction of a second apart by the end of a film. Splitcast tracks how far behind the source each
listener is and plays it up to 0.2% faster or slower to hold it in place.

It is small because it has almost nothing in it. It is written in
[Blood](https://github.com/anomalyco/blood) and calls Windows Core Audio, Direct2D and Win32 directly,
with no C code, framework or third-party package. Its three threads share no memory: they talk through
Windows message queues, so the audio thread never waits for a lock, a file or a slow Bluetooth device.

| Folder | Contents |
|---|---|
| `src/audio` | Signal path, audio thread, device handling |
| `src/ui` | Rules (`model`), layout (`view`), drawing (`paint`), main loop (`app`) |
| `src/sys` | The Windows calls |
| `measure` | The tool behind the timing figures above |

To build it, see [CONTRIBUTING.md](CONTRIBUTING.md).

## Licence

[MIT](LICENSE)
