<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest"><img src="cover-266kb.webp" alt="Splitcast. Share the sound. Not the earbud. Solo 266 KB."></a>
</p>

<p align="center">
  <b>Ascolta l'audio del tuo PC su un massimo di otto cuffie insieme, con un'app più piccola del tuo selfie.</b>
</p>

<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe"><b>⬇ Scarica per Windows (266 KB)</b></a>
</p>

<p align="center"><sub><a href="../README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt-BR.md">Português</a> · <a href="README.fr.md">Français</a> · <a href="README.de.md">Deutsch</a> · <b>Italiano</b> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.bn.md">বাংলা</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.vi.md">Tiếng&nbsp;Việt</a> · <a href="README.id.md">Bahasa&nbsp;Indonesia</a> · <a href="README.ru.md">Русский</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a></sub></p>

## 266 KB. Tutto qui.

<img src="size.svg" width="640" alt="Dimensione del download: Splitcast 266 KB, Voicemeeter 44 MB, WaveSync 51 MB">

Un solo file. Niente installazione, niente driver, niente riavvio, niente account.

## Serata film, senza dividere l'auricolare

Un portatile, due persone e due paia di cuffie. Windows manda l'audio solo a uno. Splitcast lo manda a entrambi, o a
tutti e otto.

- 🎧 **Qualsiasi cuffia.** Bluetooth, con cavo o USB, di qualsiasi marca.
- 🎚️ **A ognuno il suo volume.** Alto per te, basso per gli altri.
- ⏱️ **Tutti insieme.** Nessuno sente la battuta in anticipo.
- 🌙 **Stanza silenziosa.** Silenzia il PC e gli altri continuano ad ascoltare.
- 🔒 **Privato.** Gratis, senza account e funziona offline.
- ⌨️ **Per tutti.** Si usa da tastiera e parla con gli screen reader.

## Installazione

Scegli il metodo che preferisci. L'app è la stessa e nessuno richiede i permessi di amministratore.

### winget

```powershell
winget install Splitcast.Splitcast
```

Poi apri un nuovo terminale e scrivi `splitcast`.

### Download diretto

**[Scarica Splitcast](https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe)** e aprilo. Non c'è nulla da installare.

> [!TIP]
> Windows potrebbe dire che non riconosce l'app. Succede con ogni programma nuovo senza un certificato a pagamento; non
> significa che sia stato trovato qualcosa. Scegli **Ulteriori informazioni**, poi **Esegui comunque**.

### Con collegamento nel menu Start

Incolla questo in PowerShell:

```powershell
irm https://raw.githubusercontent.com/23f3003492/splitcast/main/install.ps1 | iex
```

### Aggiornare · Disinstallare

| | Aggiornare | Disinstallare |
|---|---|---|
| **winget** | `winget upgrade Splitcast.Splitcast` | `winget uninstall Splitcast.Splitcast` |

## Inizia in tre passi

1. **Apri** Splitcast.
2. **Spunta** tutti quelli che devono ascoltare.
3. Premi **Share**.

## Funziona con

Se Windows può riprodurre l'audio su un dispositivo, Splitcast può condividerlo: cuffie Bluetooth, con cavo e USB,
altoparlanti, TV e monitor collegati via HDMI o DisplayPort.

**Windows 11, e Windows 10 dalla versione 1607**, a 64 bit. Lo abbiamo provato su Windows 11 con auricolari Bluetooth,
altoparlanti integrati e FxSound. Usi qualcos'altro?
**[Raccontaci come funziona](https://github.com/23f3003492/splitcast/issues/new?template=device.yml)**.

## Qualcosa non va?

- **L'audio è in ritardo sull'immagine:** imposta un paio di cuffie come uscita di Windows e condividi con gli altri.
- **Uno sente prima dell'altro:** premi **Sync** sulla sua riga e sposta il cursore finché coincidono.
- **Sembra una telefonata:** un'app sta usando il microfono delle cuffie. In **Impostazioni → Sistema → Audio → Input**, scegli il
  microfono del PC.
- **Le cuffie non sono nell'elenco:** controlla che siano connesse a Windows e non al telefono.

Per altro aiuto, leggi la [guida completa](troubleshooting.md) (in inglese) o [segnala un problema](https://github.com/23f3003492/splitcast/issues/new/choose). Puoi scrivere
in italiano.

Se Splitcast ha salvato la tua serata film, una ⭐ aiuta altri a trovarlo.

<sub>[Licenza MIT](../LICENSE). Hai trovato un errore nella traduzione? Faccelo sapere.</sub>
