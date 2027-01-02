<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest"><img src="cover-266kb.webp" alt="Splitcast. Share the sound. Not the earbud. Всего 266 КБ."></a>
</p>

<p align="center">
  <b>Слушайте звук компьютера сразу в восьми наушниках, а приложение весит меньше вашего селфи.</b>
</p>

<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe"><b>⬇ Скачать для Windows (266 КБ)</b></a>
</p>

<p align="center"><sub><a href="../README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt-BR.md">Português</a> · <a href="README.fr.md">Français</a> · <a href="README.de.md">Deutsch</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.bn.md">বাংলা</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.vi.md">Tiếng&nbsp;Việt</a> · <a href="README.id.md">Bahasa&nbsp;Indonesia</a> · <b>Русский</b> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a></sub></p>

## 266 КБ. И это всё.

<img src="size.svg" width="640" alt="Размер загрузки: Splitcast 266 KB, Voicemeeter 44 MB, WaveSync 51 MB">

Один файл. Без установщика, драйверов, перезагрузки и учётной записи.

## Вечер кино, и никто не делит наушник

Один ноутбук, два человека и две пары наушников. Windows отправляет звук только в одну. Splitcast отправит в обе, или даже
во все восемь.

- 🎧 **Любые наушники.** Bluetooth, проводные или USB, любой марки.
- 🎚️ **У каждого своя громкость.** Вам громче, другим тише.
- ⏱️ **Все вместе.** Никто не услышит шутку раньше других.
- 🌙 **Тишина в комнате.** Выключите звук компьютера, а остальные продолжат слушать.
- 🔒 **Приватно.** Бесплатно, без учётной записи, работает без интернета.
- ⌨️ **Для всех.** Управляется с клавиатуры и работает с программами чтения с экрана.

## Установка

Выберите удобный способ. Приложение везде одно и то же, и права администратора не нужны.

### winget

```powershell
winget install Splitcast.Splitcast
```

Затем откройте новое окно терминала и введите `splitcast`.

### Скачать напрямую

**[Скачайте Splitcast](https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe)** и откройте. Устанавливать ничего не нужно.

> [!TIP]
> Windows может сообщить, что не распознаёт приложение. Так бывает с любой новой программой без платного сертификата; это не
> значит, что найдена угроза. Нажмите **Подробнее**, затем **Выполнить в любом случае**.

### С ярлыком в меню «Пуск»

Вставьте это в PowerShell:

```powershell
irm https://raw.githubusercontent.com/23f3003492/splitcast/main/install.ps1 | iex
```

### Обновить · Удалить

| | Обновить | Удалить |
|---|---|---|
| **winget** | `winget upgrade Splitcast.Splitcast` | `winget uninstall Splitcast.Splitcast` |

## Три шага, чтобы начать

1. **Откройте** Splitcast.
2. **Отметьте** всех, кто будет слушать.
3. Нажмите **Share**.

## С чем работает

Если Windows может воспроизводить звук на устройстве, Splitcast сможет передать его туда: Bluetooth-, проводные и
USB-наушники, колонки, а также телевизоры и мониторы через HDMI или DisplayPort.

64-разрядная **Windows 11, а также Windows 10 начиная с версии 1607**. Мы проверили в Windows 11 Bluetooth-наушники, встроенные
динамики и FxSound. У вас что-то другое?
**[Расскажите, как работает](https://github.com/23f3003492/splitcast/issues/new?template=device.yml)**.

## Что-то не так?

- **Звук отстаёт от картинки:** сделайте одни наушники устройством вывода Windows, а с остальными поделитесь звуком.
- **Один слышит раньше другого:** нажмите **Sync** в его строке и двигайте ползунок, пока звук не совпадёт.
- **Звук как по телефону:** какое-то приложение использует микрофон наушников. В разделе **Параметры → Система → Звук → Ввод**
  выберите микрофон компьютера.
- **Наушников нет в списке:** проверьте, что они подключены к Windows, а не к телефону.

Подробнее в [полном руководстве](troubleshooting.md) (на английском), или [сообщите о проблеме](https://github.com/23f3003492/splitcast/issues/new/choose). Можно писать
по-русски.

Если Splitcast спас ваш вечер кино, поставьте ⭐: так его найдут и другие.

<sub>[Лицензия MIT](../LICENSE). Нашли ошибку в переводе? Сообщите нам.</sub>
