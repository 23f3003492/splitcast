# How Splitcast works

```mermaid
flowchart LR
    PC["Everything your<br>PC plays"] --> H["Last 1.4 seconds<br>of sound"]
    H --> A["Listener 1"]
    H --> B["Listener 2"]
    H --> C["… up to 8"]
```

Splitcast listens to what Windows is already playing and keeps the last moment of it in memory. Each listener
reads from that at their own distance behind, with their own volume.

## Keeping everyone in time

Every sound device runs on its own clock, and no two agree. Left alone, two headphones can drift a large fraction
of a second apart over a film. Splitcast tracks how far behind each listener is and plays it up to 0.2% faster or
slower, too little to hear, to hold it in place.

## Recovering from trouble

Devices that refuse to connect are retried. Devices that drop out stay on the list and rejoin. A device that stops
making progress for two seconds is closed and opened again. After 15 seconds of silence, headphones are allowed to
rest, and wake when sound returns.

If the Windows output is an audio enhancer such as FxSound, Splitcast finds the headphones it really plays to, shows
those as yours, and never sends them a second copy.

## Why it is small

It is written in [Blood](https://github.com/anomalyco/blood) and calls Windows directly, with no framework, C code or
third-party packages. Its three threads share no memory and use no locks: they pass messages, so a slow Bluetooth
connection can't interrupt anyone else's sound.

| Folder | What's inside |
|---|---|
| [`src/audio`](../src/audio) | Timing, playback and device handling |
| [`src/ui`](../src/ui) | The rules, layout, drawing and main loop |
| [`src/sys`](../src/sys) | The Windows calls |
| [`measure`](../measure) | The tool behind the timing figures below |

## Measured

On a Core i9-13900H laptop on battery, Windows 11, with OnePlus Nord Buds 3 Pro:

| | In the tray | Window open |
|---|:---:|:---:|
| Processor while sharing | 1 to 5% of one core | 12% of one core |
| Memory | 30 MB | 30 MB |

Idle, it uses no processor time. In sound recorded on its way to the earbuds, timing moved by 0.12 ms over six
seconds, and a 100 ms sync change moved it by 99.96 ms.

Compare any running apps yourself with `.\tools\bench.ps1 splitcast, WaveSync`. We haven't measured other apps' speed
or memory, so we make no claim about them.
