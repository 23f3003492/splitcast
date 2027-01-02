<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest"><img src="cover-266kb.webp" alt="Splitcast. Share the sound. Not the earbud. Hanya 266 KB."></a>
</p>

<p align="center">
  <b>Dengarkan suara PC di hingga delapan headphone sekaligus, dengan aplikasi yang lebih kecil dari selfie kamu.</b>
</p>

<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe"><b>⬇ Unduh untuk Windows (266 KB)</b></a>
</p>

<p align="center"><sub><a href="../README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt-BR.md">Português</a> · <a href="README.fr.md">Français</a> · <a href="README.de.md">Deutsch</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.bn.md">বাংলা</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.vi.md">Tiếng&nbsp;Việt</a> · <b>Bahasa&nbsp;Indonesia</b> · <a href="README.ru.md">Русский</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a></sub></p>

## 266 KB. Hanya itu.

<img src="size.svg" width="640" alt="Ukuran unduhan: Splitcast 266 KB, Voicemeeter 44 MB, WaveSync 51 MB">

Satu file saja. Tanpa penginstal, tanpa driver, tanpa mulai ulang, tanpa akun.

## Nonton bareng, tanpa berbagi earbud

Satu laptop, dua orang, dan dua headphone. Windows hanya mengirim suara ke salah satunya. Splitcast mengirim ke keduanya,
atau bahkan ke delapan.

- 🎧 **Headphone apa saja.** Bluetooth, kabel, atau USB, merek apa pun.
- 🎚️ **Volume masing-masing.** Keras untukmu, pelan untuk yang lain.
- ⏱️ **Bersamaan.** Tidak ada yang mendengar leluconnya duluan.
- 🌙 **Ruangan tetap tenang.** Bisukan PC, yang lain tetap bisa mendengar.
- 🔒 **Privat.** Gratis, tanpa akun, dan bisa dipakai offline.
- ⌨️ **Untuk semua orang.** Bisa dipakai dengan keyboard dan berbicara lewat pembaca layar.

## Instalasi

Pilih cara yang paling cocok. Aplikasinya sama, dan semuanya tidak perlu izin admin.

### winget

```powershell
winget install Splitcast.Splitcast
```

Lalu buka terminal baru dan ketik `splitcast`.

### Unduh langsung

**[Unduh Splitcast](https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe)** lalu buka. Tidak ada yang perlu diinstal.

> [!TIP]
> Windows mungkin mengatakan tidak mengenali aplikasi ini. Pesan itu muncul untuk setiap program baru tanpa sertifikat
> berbayar, dan bukan berarti ada masalah yang ditemukan. Pilih **Info selengkapnya**, lalu **Tetap jalankan**.

### Dengan pintasan di menu Start

Tempel ini di PowerShell:

```powershell
irm https://raw.githubusercontent.com/23f3003492/splitcast/main/install.ps1 | iex
```

### Perbarui · Hapus

| | Perbarui | Hapus |
|---|---|---|
| **winget** | `winget upgrade Splitcast.Splitcast` | `winget uninstall Splitcast.Splitcast` |

## Mulai dalam tiga langkah

1. **Buka** Splitcast.
2. **Centang** semua yang ingin mendengarkan.
3. Tekan **Share**.

## Bisa dipakai dengan

Kalau Windows bisa memutar suara di suatu perangkat, Splitcast bisa membagikannya ke sana: headphone Bluetooth, kabel, dan
USB, speaker, serta TV dan monitor lewat HDMI atau DisplayPort.

**Windows 11, dan Windows 10 mulai versi 1607**, 64-bit. Kami sudah mencobanya di Windows 11 dengan earbud Bluetooth, speaker
bawaan, dan FxSound. Punya perangkat lain?
**[Ceritakan hasilnya](https://github.com/23f3003492/splitcast/issues/new?template=device.yml)**.

## Ada yang tidak beres?

- **Suara tertinggal dari gambar:** jadikan salah satu headphone sebagai output Windows, lalu bagikan ke yang lain.
- **Yang satu mendengar lebih dulu:** tekan **Sync** di barisnya dan geser sampai keduanya pas.
- **Suaranya seperti telepon:** ada aplikasi yang memakai mikrofon headphone. Di **Pengaturan → Sistem → Suara → Input**, pilih mikrofon PC.
- **Headphone tidak ada di daftar:** pastikan terhubung ke Windows, bukan ke ponselmu.

Untuk bantuan lebih lanjut, lihat [panduan lengkap](troubleshooting.md) (dalam bahasa Inggris) atau
[laporkan masalah](https://github.com/23f3003492/splitcast/issues/new/choose). Kamu boleh menulis dalam bahasa Indonesia.

Kalau Splitcast menyelamatkan acara nontonmu, sebuah ⭐ membantu orang lain menemukannya.

<sub>[Lisensi MIT](../LICENSE). Ada terjemahan yang salah? Beri tahu kami.</sub>
