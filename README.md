<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest"><img src="docs/banner.png" alt="Splitcast. One PC. Everyone's headphones."></a>
</p>

<p align="center">
  <b>Play your PC's sound through every headphone, earbud and speaker you own, at the same time.</b><br>
  Any brand. Bluetooth, wired or USB. One tiny app, nothing to install.
</p>

<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest"><img src="https://img.shields.io/github/v/release/23f3003492/splitcast?style=flat-square&color=5ce6c2&labelColor=12161e&label=release" alt="Latest release"></a>
  <a href="https://github.com/23f3003492/splitcast/actions/workflows/ci.yml"><img src="https://img.shields.io/github/actions/workflow/status/23f3003492/splitcast/ci.yml?branch=main&style=flat-square&labelColor=12161e&label=build" alt="Build status"></a>
  <a href="https://github.com/23f3003492/splitcast/releases"><img src="https://img.shields.io/github/downloads/23f3003492/splitcast/total?style=flat-square&color=5ce6c2&labelColor=12161e" alt="Downloads"></a>
  <img src="https://img.shields.io/badge/Windows-10%20%7C%2011-5ce6c2?style=flat-square&labelColor=12161e" alt="Windows 10 and 11">
  <a href="LICENSE"><img src="https://img.shields.io/badge/licence-MIT-5ce6c2?style=flat-square&labelColor=12161e" alt="MIT licence"></a>
</p>

<h3 align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe">Download for Windows</a>
  &nbsp;·&nbsp; <a href="#compatibility">Compatibility</a>
  &nbsp;·&nbsp; <a href="#comparison">Comparison</a>
  &nbsp;·&nbsp; <a href="#faq">FAQ</a>
  &nbsp;·&nbsp; <a href="#how-it-works">How it works</a>
</h3>

<br>

<img src="docs/demo.webp" align="right" width="320" alt="Pressing Share: sound flows from the PC and splits to two listeners">

## Two people, one laptop, one film

Windows plays sound to one device at a time. So you share an earbud, or wake the whole house.

Splitcast sends everything your PC plays to everyone at once, each on their own headphones, at their own
volume, in time with each other.

- **Works with what you have.** If Windows can play through it, Splitcast can share to it.
- **Up to eight listeners**, in any mix of Bluetooth, wired, USB and HDMI.
- **A volume for each person**, because nobody agrees on one.
- **Stays in time** for the whole film, by correcting for each device's own clock.
- **Mutes the PC, not the people.** Switch off *This PC* and the room goes quiet.
- **Shows who is listening.** Everyone hearing the sound right now lights up.
- **Looks after itself.** Devices that drop out rejoin on their own.
- **About 240 KB.** No installer, driver, account or internet connection.

<br clear="right">

## Get started

**1.** Download [**splitcast.exe**](https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe) and open it.<br>
**2.** Tick everyone who should listen.<br>
**3.** Press **Share**.

Prefer a Start menu shortcut? Paste this into PowerShell. It needs no admin rights.

```powershell
irm https://raw.githubusercontent.com/23f3003492/splitcast/main/install.ps1 | iex
```

> [!NOTE]
> Splitcast isn't code-signed yet, so Windows may ask first: choose **More info**, then **Run anyway**.
> You can check that a download was built from this repository with
> `gh attestation verify splitcast.exe --repo 23f3003492/splitcast`.

## Compatibility

Splitcast plays through Windows itself, so it doesn't care about the brand or how a device connects.

| Device | Good to know |
|---|---|
| 🎧 Bluetooth earbuds, headphones and neckbands | Any brand. No LE Audio needed. |
| 🔌 Wired headphones | If your PC lists them separately from its speakers, you can use both at once. |
| 🎮 USB headsets, DACs and wireless dongles | Headsets start switched on, like other headphones. |
| 🔊 Bluetooth and USB speakers | Start switched off, to avoid surprises. |
| 📺 HDMI and DisplayPort TVs and monitors | Start switched off. |
| 📞 Older mono Bluetooth headsets | Phone-call sound quality, which is all they offer. |
| 🎛️ Audio enhancers and virtual devices | Splitcast skips devices an enhancer already plays to. |

So far we've tested Bluetooth earbuds and built-in speakers ourselves. The rest use the same Windows audio
path, and **[your report](https://github.com/23f3003492/splitcast/issues/new?template=device.yml) helps
everyone** with the same device.

Needs 64-bit Windows 10 or 11. The glass effect needs Windows 11.

## Comparison

| | **Splitcast** | Windows 11 Shared Audio | WaveSync 1.1.1 | Voicemeeter |
|---|:---:|:---:|:---:|:---:|
| Download | **130 KB** | Built in | 51 MB | 44 MB |
| Ordinary Bluetooth headphones | ✅ | ❌ needs [LE Audio][le] | ✅ | ✅ |
| Devices at once | **8** | [2][le] | Not stated | [3 in Banana][banana] |
| Corrects clock drift | ✅ | Not stated | ❌ | Not checked |
| No driver or restart | ✅ | ✅ | ✅ | ❌ [needs both][manual] |
| Open source | ✅ | ❌ | ✅ | ❌ |

<sub>Published download sizes on 31 December 2026: the Splitcast zip, WaveSync's installer and the standard
Voicemeeter zip. Spotted something out of date? Please open an issue.</sub>

[le]: https://www.techrepublic.com/article/news-windows-11-two-bluetooth-headphones/
[banana]: https://www.vb-audio.com/Voicemeeter/banana.htm
[manual]: https://vb-audio.com/Voicemeeter/VoicemeeterBanana_UserManual.pdf

### Light on your PC

| | In the tray | Window open |
|---|:---:|:---:|
| Processor while sharing | 1 to 5% of one core | 12% of one core |
| Memory | 30 MB | 30 MB |

Idle, it uses no processor time at all. In recorded output from Bluetooth earbuds, timing moved by 0.12 ms
over six seconds, and a 100 ms sync change moved the sound by 99.96 ms.

<sub>Measured on a Core i9-13900H laptop on battery with OnePlus Nord Buds 3 Pro. Try it on any app with
<code>.\tools\bench.ps1 splitcast, WaveSync</code>. We haven't measured the other apps, so we make no claim
about their speed or memory.</sub>

## FAQ

<details>
<summary><b>The sound is behind the picture. Can I fix it?</b></summary><br>

Make one pair of headphones the Windows output and share to the others. Video players allow for the delay
of the Windows output, but not for devices added afterwards.
</details>

<details>
<summary><b>I hear an echo between two speakers.</b></summary><br>

Press **Sync** on the one you hear first, and hold it back until they match. An audio enhancer such as FxSound
adds a delay of its own, so turn it off for the tightest match.
</details>

<details>
<summary><b>My Bluetooth headphones suddenly sound quiet, muffled or noisy.</b></summary><br>

Something is probably using their microphone. Bluetooth headphones drop to phone-call quality whenever an app
does, with or without Splitcast, which warns you when it happens. In **Windows Settings → System → Sound → Input**, choose your PC's own
microphone instead.
</details>

<details>
<summary><b>What happens when I close the window?</b></summary><br>

Splitcast stops and quits. To keep sharing without the window, use the minimise button: it goes to the tray.
Prefer the close button to do that too? Turn on **Keep playing when I close it** in Settings.
</details>

<details>
<summary><b>Bluetooth sound breaks up with several headphones.</b></summary><br>

They share one Bluetooth radio, and laptops vary in how many it can feed. Move closer, use fewer, or add a USB
Bluetooth adapter. Wired and USB headphones don't use it at all.
</details>

<details>
<summary><b>My headphones aren't in the list.</b></summary><br>

Check that Windows shows them as connected, not just paired. If a phone is using them, Splitcast keeps trying
and joins when the phone lets go.
</details>

<details>
<summary><b>Does it record or send anything?</b></summary><br>

No. It never connects to the internet itself (**Check for updates** opens this page in your browser), and keeps about a second of sound in memory to do its job. The only
file it writes is your settings, in <code>%APPDATA%\Splitcast</code>. Opening at sign-in, if you turn it on, adds
one Windows start-up entry.
</details>

<details>
<summary><b>How do I remove it?</b></summary><br>

Delete <code>splitcast.exe</code>. If you used the install command, run this instead:

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/23f3003492/splitcast/main/install.ps1))) -Uninstall
```
</details>

## How it works

```mermaid
flowchart LR
    PC["Everything your<br>PC plays"] --> H["Last 1.4 seconds<br>of sound"]
    H --> A["Listener 1"]
    H --> B["Listener 2"]
    H --> C["… up to 8"]
```

Splitcast listens to what Windows is already playing and keeps the last moment of it in memory. Each listener
reads from that at their own distance behind, with their own volume.

The hard part is time. Every sound device runs on its own clock, and no two agree. Left alone, two headphones
can drift a large fraction of a second apart over a film. Splitcast tracks how far behind each listener is and
plays it up to 0.2% faster or slower, too little to hear, to hold it in place.

It is small because there is almost nothing in it. It is written in [Blood](https://github.com/anomalyco/blood)
and talks to Windows directly, with no framework, C code or third-party packages. Its three threads share no
memory and use no locks, so a slow Bluetooth connection can't interrupt anyone else's sound.

| Folder | What's inside |
|---|---|
| [`src/audio`](src/audio) | Timing, playback and device handling |
| [`src/ui`](src/ui) | The rules, layout, drawing and main loop |
| [`src/sys`](src/sys) | The Windows calls |
| [`measure`](measure) | The tool behind the timing figures above |

## Contributing

Bug reports, ideas and pull requests are welcome. To build it yourself, see [CONTRIBUTING.md](CONTRIBUTING.md).

If Splitcast saved your film night, a ⭐ helps other people find it.

## Licence

[MIT](LICENSE). Free to use, change and share.
