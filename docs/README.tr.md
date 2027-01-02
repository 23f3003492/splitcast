<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest"><img src="cover-266kb.webp" alt="Splitcast. Share the sound. Not the earbud. Sadece 266 KB."></a>
</p>

<p align="center">
  <b>Bilgisayarının sesini aynı anda sekiz kulaklığa kadar dinle. Üstelik uygulama selfie'nden bile küçük.</b>
</p>

<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe"><b>⬇ Windows için indir (266 KB)</b></a>
</p>

<p align="center"><sub><a href="../README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt-BR.md">Português</a> · <a href="README.fr.md">Français</a> · <a href="README.de.md">Deutsch</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.bn.md">বাংলা</a> · <b>Türkçe</b> · <a href="README.vi.md">Tiếng&nbsp;Việt</a> · <a href="README.id.md">Bahasa&nbsp;Indonesia</a> · <a href="README.ru.md">Русский</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a></sub></p>

## 266 KB. Hepsi bu.

<img src="size.svg" width="640" alt="İndirme boyutu: Splitcast 266 KB, Voicemeeter 44 MB, WaveSync 51 MB">

Tek bir dosya. Kurulum yok, sürücü yok, yeniden başlatma yok, hesap yok.

## Kulaklığı paylaşmadan film gecesi

Bir dizüstü bilgisayar, iki kişi ve iki kulaklık. Windows sesi yalnızca birine gönderir. Splitcast ikisine de, hatta
sekizine birden gönderir.

- 🎧 **Her kulaklık.** Bluetooth, kablolu veya USB, marka fark etmez.
- 🎚️ **Herkesin kendi ses düzeyi.** Sana yüksek, ona kısık.
- ⏱️ **Hep birlikte.** Kimse espriyi önceden duymaz.
- 🌙 **Sessiz oda.** Bilgisayarın sesini kapat, diğerleri dinlemeye devam etsin.
- 🔒 **Gizli.** Ücretsiz, hesapsız ve çevrimdışı çalışır.
- ⌨️ **Herkes için.** Klavyeyle kullanılır ve ekran okuyucularla konuşur.

## Kurulum

Sana uygun olanı seç. Uygulama hepsinde aynı ve hiçbiri yönetici izni istemez.

### winget

```powershell
winget install Splitcast.Splitcast
```

Sonra yeni bir terminal aç ve `splitcast` yaz.

### Doğrudan indirme

**[Splitcast'i indir](https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe)** ve aç. Kurulacak bir şey yok.

> [!TIP]
> Windows uygulamayı tanımadığını söyleyebilir. Ücretli sertifikası olmayan her yeni programda bu uyarı çıkar; bir sorun
> bulunduğu anlamına gelmez. **Ek bilgi**'yi, ardından **Yine de çalıştır**'ı seç.

### Başlat menüsü kısayoluyla

Bunu PowerShell'e yapıştır:

```powershell
irm https://raw.githubusercontent.com/23f3003492/splitcast/main/install.ps1 | iex
```

### Güncelle · Kaldır

| | Güncelle | Kaldır |
|---|---|---|
| **winget** | `winget upgrade Splitcast.Splitcast` | `winget uninstall Splitcast.Splitcast` |

## Üç adımda başla

1. Splitcast'i **aç**.
2. Dinleyecek herkesi **işaretle**.
3. **Share** düğmesine bas.

## Neyle çalışır

Windows bir cihazda ses çalabiliyorsa Splitcast de ona ses gönderebilir: Bluetooth, kablolu ve USB kulaklıklar,
hoparlörler, HDMI veya DisplayPort ile bağlı televizyon ve monitörler.

64 bit **Windows 11 ve Windows 10 (1607 sürümünden itibaren)**. Windows 11'de Bluetooth kulaklık, dahili hoparlör ve FxSound
ile denedik. Sende başka bir şey mi var?
**[Nasıl çalıştığını anlat](https://github.com/23f3003492/splitcast/issues/new?template=device.yml)**.

## Bir sorun mu var?

- **Ses görüntünün gerisinde kalıyor:** kulaklıklardan birini Windows çıkışı yap, diğerleriyle paylaş.
- **Biri diğerinden önce duyuyor:** onun satırında **Sync** düğmesine bas ve sesler eşleşene kadar kaydırıcıyı oynat.
- **Telefon görüşmesi gibi geliyor:** bir uygulama kulaklığın mikrofonunu kullanıyor. **Ayarlar → Sistem → Ses → Giriş** bölümünde
  bilgisayarın mikrofonunu seç.
- **Kulaklık listede yok:** telefonuna değil, Windows'a bağlı olduğundan emin ol.

Daha fazla yardım için [ayrıntılı kılavuza](troubleshooting.md) (İngilizce) bak veya [sorun bildir](https://github.com/23f3003492/splitcast/issues/new/choose). Türkçe
yazabilirsin.

Splitcast film geceni kurtardıysa, bir ⭐ başkalarının da onu bulmasına yardımcı olur.

<sub>[MIT lisansı](../LICENSE). Çeviride hata mı gördün? Bize söyle.</sub>
