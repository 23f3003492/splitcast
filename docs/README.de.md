<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest"><img src="cover-266kb.webp" alt="Splitcast. Share the sound. Not the earbud. Nur 266 KB."></a>
</p>

<p align="center">
  <b>Höre den Ton deines PCs auf bis zu acht Kopfhörern gleichzeitig, mit einer App, die kleiner ist als dein Selfie.</b>
</p>

<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe"><b>⬇ Für Windows herunterladen (266 KB)</b></a>
</p>

<p align="center"><sub><a href="../README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt-BR.md">Português</a> · <a href="README.fr.md">Français</a> · <b>Deutsch</b> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.bn.md">বাংলা</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.vi.md">Tiếng&nbsp;Việt</a> · <a href="README.id.md">Bahasa&nbsp;Indonesia</a> · <a href="README.ru.md">Русский</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a></sub></p>

## 266 KB. Das ist alles.

<img src="size.svg" width="640" alt="Downloadgröße: Splitcast 266 KB, Voicemeeter 44 MB, WaveSync 51 MB">

Eine einzige Datei. Kein Installer, kein Treiber, kein Neustart, kein Konto.

## Filmabend, ohne den Ohrhörer zu teilen

Ein Laptop, zwei Leute und zwei Kopfhörer. Windows schickt den Ton nur an einen davon. Splitcast schickt ihn an beide,
oder an alle acht.

- 🎧 **Alle Kopfhörer.** Bluetooth, Kabel oder USB, von jeder Marke.
- 🎚️ **Eigene Lautstärke.** Laut für dich, leise für die anderen.
- ⏱️ **Alle zusammen.** Niemand hört die Pointe zuerst.
- 🌙 **Ruhiges Zimmer.** Schalte den PC stumm, die anderen hören weiter.
- 🔒 **Privat.** Kostenlos, ohne Konto und offline nutzbar.
- ⌨️ **Für alle.** Lässt sich per Tastatur bedienen und spricht mit Screenreadern.

## Installation

Nimm den Weg, der dir am besten passt. Die App ist immer dieselbe, und Administratorrechte brauchst du nie.

### winget

```powershell
winget install Splitcast.Splitcast
```

Öffne danach ein neues Terminal und gib `splitcast` ein.

### Direkter Download

**[Splitcast herunterladen](https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe)** und öffnen. Es muss nichts installiert werden.

> [!TIP]
> Windows meldet vielleicht, dass es die App nicht kennt. Das passiert bei jedem neuen Programm ohne bezahltes Zertifikat
> und heißt nicht, dass etwas gefunden wurde. Wähle **Weitere Informationen** und dann **Trotzdem ausführen**.

### Mit Eintrag im Startmenü

Füge das in PowerShell ein:

```powershell
irm https://raw.githubusercontent.com/23f3003492/splitcast/main/install.ps1 | iex
```

### Aktualisieren · Deinstallieren

| | Aktualisieren | Deinstallieren |
|---|---|---|
| **winget** | `winget upgrade Splitcast.Splitcast` | `winget uninstall Splitcast.Splitcast` |

## In drei Schritten loslegen

1. Splitcast **öffnen**.
2. Alle **anhaken**, die mithören sollen.
3. Auf **Share** klicken.

## Funktioniert mit

Wenn Windows auf einem Gerät Ton abspielen kann, kann Splitcast ihn dorthin senden: Kopfhörer mit Bluetooth, Kabel und
USB, Lautsprecher sowie Fernseher und Monitore über HDMI oder DisplayPort.

**Windows 11, und Windows 10 ab Version 1607**, 64 Bit. Getestet haben wir unter Windows 11 mit Bluetooth-Ohrhörern,
eingebauten Lautsprechern und FxSound. Du hast etwas anderes?
**[Sag uns, wie es läuft](https://github.com/23f3003492/splitcast/issues/new?template=device.yml)**.

## Etwas stimmt nicht?

- **Der Ton hinkt dem Bild hinterher:** Stelle einen der Kopfhörer als Windows-Ausgabe ein und teile mit den anderen.
- **Einer hört es früher als der andere:** Klicke in dieser Zeile auf **Sync** und verschiebe den Regler, bis es passt.
- **Es klingt wie ein Telefonat:** Eine App benutzt das Mikrofon der Kopfhörer. Wähle unter **Einstellungen → System → Sound → Eingabe** das
  Mikrofon des PCs.
- **Die Kopfhörer fehlen in der Liste:** Prüfe, ob sie mit Windows verbunden sind und nicht mit deinem Handy.

Mehr Hilfe gibt es in der [ausführlichen Anleitung](troubleshooting.md) (auf Englisch), oder
[melde ein Problem](https://github.com/23f3003492/splitcast/issues/new/choose). Du kannst auf Deutsch schreiben.

Wenn Splitcast deinen Filmabend gerettet hat, hilft ein ⭐ anderen, es zu finden.

<sub>[MIT-Lizenz](../LICENSE). Fehler in der Übersetzung? Sag uns Bescheid.</sub>
