<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest"><img src="cover-266kb.webp" alt="Splitcast. Share the sound. Not the earbud. Tylko 266 KB."></a>
</p>

<p align="center">
  <b>Słuchaj dźwięku z komputera nawet na ośmiu słuchawkach naraz, dzięki aplikacji mniejszej niż Twoje selfie.</b>
</p>

<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe"><b>⬇ Pobierz dla Windows (266 KB)</b></a>
</p>

<p align="center"><sub><a href="../README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt-BR.md">Português</a> · <a href="README.fr.md">Français</a> · <a href="README.de.md">Deutsch</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <b>Polski</b> · <a href="README.hi.md">हिन्दी</a> · <a href="README.bn.md">বাংলা</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.vi.md">Tiếng&nbsp;Việt</a> · <a href="README.id.md">Bahasa&nbsp;Indonesia</a> · <a href="README.ru.md">Русский</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a></sub></p>

## 266 KB. I to wszystko.

<img src="size.svg" width="640" alt="Rozmiar pobierania: Splitcast 266 KB, Voicemeeter 44 MB, WaveSync 51 MB">

Jeden plik. Bez instalatora, bez sterowników, bez ponownego uruchamiania, bez konta.

## Wieczór filmowy bez dzielenia się słuchawką

Jeden laptop, dwie osoby i dwie pary słuchawek. Windows wysyła dźwięk tylko do jednej. Splitcast wysyła do obu, a nawet do
wszystkich ośmiu.

- 🎧 **Dowolne słuchawki.** Bluetooth, przewodowe lub USB, każdej marki.
- 🎚️ **Każdy ma swoją głośność.** Głośno dla Ciebie, cicho dla innych.
- ⏱️ **Wszyscy razem.** Nikt nie usłyszy puenty wcześniej.
- 🌙 **Cisza w pokoju.** Wycisz komputer, a pozostali słuchają dalej.
- 🔒 **Prywatnie.** Za darmo, bez konta i bez internetu.
- ⌨️ **Dla każdego.** Działa z klawiatury i współpracuje z czytnikami ekranu.

## Instalacja

Wybierz sposób, który ci odpowiada. Aplikacja jest ta sama i nigdy nie wymaga uprawnień administratora.

### winget

```powershell
winget install Splitcast.Splitcast
```

Potem otwórz nowy terminal i wpisz `splitcast`.

### Pobranie pliku

**[Pobierz Splitcast](https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe)** i otwórz. Niczego nie trzeba instalować.

> [!TIP]
> Windows może napisać, że nie rozpoznaje aplikacji. Tak jest z każdym nowym programem bez płatnego certyfikatu; nie oznacza
> to, że coś wykryto. Wybierz **Więcej informacji**, a potem **Uruchom mimo to**.

### Ze skrótem w menu Start

Wklej to w PowerShell:

```powershell
irm https://raw.githubusercontent.com/23f3003492/splitcast/main/install.ps1 | iex
```

### Aktualizacja · Odinstalowanie

| | Aktualizacja | Odinstalowanie |
|---|---|---|
| **winget** | `winget upgrade Splitcast.Splitcast` | `winget uninstall Splitcast.Splitcast` |

## Zacznij w trzech krokach

1. **Otwórz** Splitcast.
2. **Zaznacz** wszystkich, którzy mają słuchać.
3. Naciśnij **Share**.

## Z czym działa

Jeśli Windows może odtwarzać dźwięk na urządzeniu, Splitcast może go tam wysłać: słuchawki Bluetooth, przewodowe i USB,
głośniki oraz telewizory i monitory przez HDMI lub DisplayPort.

64-bitowy **Windows 11 oraz Windows 10 od wersji 1607**. W Windows 11 sprawdziliśmy słuchawki Bluetooth, wbudowane głośniki i
FxSound. Masz coś innego?
**[Napisz nam, jak działa](https://github.com/23f3003492/splitcast/issues/new?template=device.yml)**.

## Coś nie działa?

- **Dźwięk spóźnia się za obrazem:** ustaw jedne słuchawki jako wyjście Windows, a pozostałym udostępnij dźwięk.
- **Jedna osoba słyszy wcześniej:** naciśnij **Sync** w jej wierszu i przesuwaj suwak, aż dźwięk się zrówna.
- **Brzmi jak rozmowa telefoniczna:** jakaś aplikacja używa mikrofonu słuchawek. W **Ustawienia → System → Dźwięk → Wejście** wybierz
  mikrofon komputera.
- **Słuchawek nie ma na liście:** sprawdź, czy są połączone z Windows, a nie z telefonem.

Więcej pomocy znajdziesz w [pełnym przewodniku](troubleshooting.md) (po angielsku), możesz też [zgłosić problem](https://github.com/23f3003492/splitcast/issues/new/choose). Można
pisać po polsku.

Jeśli Splitcast uratował Twój wieczór filmowy, ⭐ pomoże innym go znaleźć.

<sub>[Licencja MIT](../LICENSE). Widzisz błąd w tłumaczeniu? Daj nam znać.</sub>
