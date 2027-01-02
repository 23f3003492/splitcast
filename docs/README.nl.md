<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest"><img src="cover-266kb.webp" alt="Splitcast. Share the sound. Not the earbud. Maar 266 KB."></a>
</p>

<p align="center">
  <b>Luister naar het geluid van je pc op maximaal acht koptelefoons tegelijk, met een app die kleiner is dan je selfie.</b>
</p>

<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe"><b>⬇ Downloaden voor Windows (266 KB)</b></a>
</p>

<p align="center"><sub><a href="../README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt-BR.md">Português</a> · <a href="README.fr.md">Français</a> · <a href="README.de.md">Deutsch</a> · <a href="README.it.md">Italiano</a> · <b>Nederlands</b> · <a href="README.pl.md">Polski</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.bn.md">বাংলা</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.vi.md">Tiếng&nbsp;Việt</a> · <a href="README.id.md">Bahasa&nbsp;Indonesia</a> · <a href="README.ru.md">Русский</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a></sub></p>

## 266 KB. Dat is alles.

<img src="size.svg" width="640" alt="Downloadgrootte: Splitcast 266 KB, Voicemeeter 44 MB, WaveSync 51 MB">

Eén bestand. Geen installatie, geen stuurprogramma, geen herstart, geen account.

## Filmavond, zonder een oordopje te delen

Eén laptop, twee mensen en twee koptelefoons. Windows stuurt het geluid maar naar één. Splitcast stuurt het naar allebei,
of naar alle acht.

- 🎧 **Elke koptelefoon.** Bluetooth, met draad of USB, van elk merk.
- 🎚️ **Ieder zijn eigen volume.** Hard voor jou, zacht voor de ander.
- ⏱️ **Allemaal samen.** Niemand hoort de grap als eerste.
- 🌙 **Stille kamer.** Zet de pc op stil, de anderen luisteren gewoon door.
- 🔒 **Privé.** Gratis, zonder account en offline te gebruiken.
- ⌨️ **Voor iedereen.** Werkt met het toetsenbord en praat met schermlezers.

## Installeren

Kies wat jou het beste uitkomt. Het is steeds dezelfde app, en je hebt nooit beheerdersrechten nodig.

### winget

```powershell
winget install Splitcast.Splitcast
```

Open daarna een nieuwe terminal en typ `splitcast`.

### Direct downloaden

**[Download Splitcast](https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe)** en open het. Je hoeft niets te installeren.

> [!TIP]
> Windows kan zeggen dat het de app niet herkent. Dat gebeurt bij elk nieuw programma zonder betaald certificaat en
> betekent niet dat er iets gevonden is. Kies **Meer informatie** en daarna **Toch uitvoeren**.

### Met snelkoppeling in het Startmenu

Plak dit in PowerShell:

```powershell
irm https://raw.githubusercontent.com/23f3003492/splitcast/main/install.ps1 | iex
```

### Bijwerken · Verwijderen

| | Bijwerken | Verwijderen |
|---|---|---|
| **winget** | `winget upgrade Splitcast.Splitcast` | `winget uninstall Splitcast.Splitcast` |

## In drie stappen beginnen

1. **Open** Splitcast.
2. **Vink** iedereen aan die meeluistert.
3. Druk op **Share**.

## Werkt met

Als Windows geluid op een apparaat kan afspelen, kan Splitcast het ermee delen: koptelefoons via Bluetooth, draad en USB,
luidsprekers, en tv's en monitoren via HDMI of DisplayPort.

**Windows 11, en Windows 10 vanaf versie 1607**, 64-bits. We hebben het op Windows 11 getest met Bluetooth-oordopjes,
ingebouwde luidsprekers en FxSound. Heb je iets anders?
**[Vertel ons hoe het werkt](https://github.com/23f3003492/splitcast/issues/new?template=device.yml)**.

## Gaat er iets mis?

- **Het geluid loopt achter op het beeld:** stel één koptelefoon in als Windows-uitvoer en deel met de anderen.
- **De een hoort het eerder dan de ander:** druk op **Sync** in die rij en verschuif de regelaar tot het gelijk loopt.
- **Het klinkt als een telefoongesprek:** een app gebruikt de microfoon van de koptelefoon. Kies bij **Instellingen → Systeem → Geluid → Invoer** de
  microfoon van je pc.
- **De koptelefoon staat niet in de lijst:** controleer of hij met Windows verbonden is en niet met je telefoon.

Meer hulp vind je in de [volledige gids](troubleshooting.md) (in het Engels), of [meld een probleem](https://github.com/23f3003492/splitcast/issues/new/choose). Je mag in het
Nederlands schrijven.

Heeft Splitcast je filmavond gered? Met een ⭐ help je anderen het te vinden.

<sub>[MIT-licentie](../LICENSE). Fout in de vertaling gezien? Laat het ons weten.</sub>
