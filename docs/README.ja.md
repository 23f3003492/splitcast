<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest"><img src="cover-266kb.webp" alt="Splitcast. Share the sound. Not the earbud. わずか 266 KB。"></a>
</p>

<p align="center">
  <b>PC の音を最大 8 台のヘッドホンで同時に。アプリはあなたの自撮り写真より小さいサイズです。</b>
</p>

<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe"><b>⬇ Windows 版をダウンロード （266 KB）</b></a>
</p>

<p align="center"><sub><a href="../README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt-BR.md">Português</a> · <a href="README.fr.md">Français</a> · <a href="README.de.md">Deutsch</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.bn.md">বাংলা</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.vi.md">Tiếng&nbsp;Việt</a> · <a href="README.id.md">Bahasa&nbsp;Indonesia</a> · <a href="README.ru.md">Русский</a> · <a href="README.zh-CN.md">简体中文</a> · <b>日本語</b> · <a href="README.ko.md">한국어</a></sub></p>

## 266 KB。これで全部です

<img src="size.svg" width="640" alt="ダウンロードサイズ：Splitcast 266 KB, Voicemeeter 44 MB, WaveSync 51 MB">

ファイルは 1 つだけ。インストーラーもドライバーも再起動もアカウントも不要です。

## イヤホンを分け合わずに映画を

ノート PC が 1 台、2 人、ヘッドホンが 2 つ。Windows が音を送るのは片方だけです。Splitcast なら両方に、最大 8 台まで送れます。

- 🎧 **どんなヘッドホンでも。** Bluetooth、有線、USB、メーカーは問いません。
- 🎚️ **音量は一人ひとり別々。** あなたは大きく、相手は小さく。
- ⏱️ **みんな一緒に。** 誰かだけ先にオチを聞くことはありません。
- 🌙 **部屋は静かなまま。** PC をミュートしても、ほかの人は聞き続けられます。
- 🔒 **プライベート。** 無料、アカウント不要、オフラインで動きます。
- ⌨️ **誰にでも。** キーボードで操作でき、スクリーンリーダーにも対応しています。

## インストール

お好きな方法を選んでください。どの方法でもアプリは同じで、管理者権限は不要です。

### winget

```powershell
winget install Splitcast.Splitcast
```

そのあと新しいターミナルを開き、`splitcast` と入力します。

### 直接ダウンロード

**[Splitcast をダウンロード](https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe)** して開きます。インストールは不要です。

> [!TIP]
> Windows に「認識されないアプリ」と表示されることがあります。有料の証明書がない新しいプログラムには必ず出る表示で、
> 問題が見つかったという意味ではありません。 **詳細情報** を選び、次に **実行** を選んでください。

### スタート メニューに追加

PowerShell に次を貼り付けます。

```powershell
irm https://raw.githubusercontent.com/23f3003492/splitcast/main/install.ps1 | iex
```

### 更新 · アンインストール

| | 更新 | アンインストール |
|---|---|---|
| **winget** | `winget upgrade Splitcast.Splitcast` | `winget uninstall Splitcast.Splitcast` |

## 3 ステップで始める

1. Splitcast を **開きます**。
2. 一緒に聞く人を全員 **チェック** します。
3. **Share** を押します。

## 対応する機器

Windows で音を鳴らせる機器なら、Splitcast で共有できます。Bluetooth、有線、USB のヘッドホン、スピーカー、HDMI や DisplayPort で
つないだテレビやモニターに対応しています。

64 ビット版の **Windows 11、および Windows 10 バージョン 1607 以降** で動きます。Windows 11 で Bluetooth イヤホン、内蔵スピーカー、
FxSound を確認済みです。ほかの機器をお使いですか？
**[使ってみた結果を教えてください](https://github.com/23f3003492/splitcast/issues/new?template=device.yml)**。

## うまくいかないときは

- **音が映像より遅れる：** ヘッドホンの 1 つを Windows の出力に設定し、ほかの人に共有してください。
- **片方が先に聞こえる：** その行の **Sync** を押し、そろうまでスライダーを動かしてください。
- **電話のような音になる：** アプリがヘッドホンのマイクを使っています。 **設定 → システム → サウンド → 入力** で PC のマイクを選んでください。
- **一覧にヘッドホンが出ない：** スマートフォンではなく Windows に接続されているか確認してください。

詳しくは [完全ガイド](troubleshooting.md)（英語）をご覧いただくか、 [問題を報告](https://github.com/23f3003492/splitcast/issues/new/choose) してください。日本語で書いてもかまいません。

Splitcast が役に立ったら、⭐ を付けるとほかの人も見つけやすくなります。

<sub>[MIT ライセンス](../LICENSE)。翻訳の間違いに気づいたら、ぜひ教えてください。</sub>
