<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest"><img src="cover-266kb.webp" alt="Splitcast. Share the sound. Not the earbud. सिर्फ़ 266 KB."></a>
</p>

<p align="center">
  <b>अपने PC की आवाज़ एक साथ आठ हेडफ़ोन तक पर सुनें। ऐप आपकी सेल्फ़ी से भी छोटा है।</b>
</p>

<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe"><b>⬇ Windows के लिए डाउनलोड करें (266 KB)</b></a>
</p>

<p align="center"><sub><a href="../README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt-BR.md">Português</a> · <a href="README.fr.md">Français</a> · <a href="README.de.md">Deutsch</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <b>हिन्दी</b> · <a href="README.bn.md">বাংলা</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.vi.md">Tiếng&nbsp;Việt</a> · <a href="README.id.md">Bahasa&nbsp;Indonesia</a> · <a href="README.ru.md">Русский</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a></sub></p>

## पूरा ऐप सिर्फ़ 266 KB

<img src="size.svg" width="640" alt="डाउनलोड का साइज़: Splitcast 266 KB, Voicemeeter 44 MB, WaveSync 51 MB">

एक ही फ़ाइल। न इंस्टॉलर, न ड्राइवर, न रीस्टार्ट, न अकाउंट।

## साथ में फ़िल्म देखें, बिना तार के

एक लैपटॉप, दो लोग और दो हेडफ़ोन। Windows सिर्फ़ एक पर आवाज़ भेजता है। Splitcast दोनों पर भेजता है, या पूरे आठ पर।

- 🎧 **कोई भी हेडफ़ोन।** Bluetooth, तार वाला या USB, किसी भी कंपनी का।
- 🎚️ **सबकी अपनी आवाज़।** आपके लिए तेज़, उनके लिए धीमी।
- ⏱️ **सब एक साथ।** किसी को डायलॉग पहले सुनाई नहीं देता।
- 🌙 **शांत कमरा।** PC को म्यूट करें, बाकी सब सुनते रहेंगे।
- 🔒 **प्राइवेट।** मुफ़्त, बिना अकाउंट के, और बिना इंटरनेट के चलता है।
- ⌨️ **सबके लिए।** कीबोर्ड से चलता है और स्क्रीन रीडर के साथ बोलता है।

## इंस्टॉल करें

जो तरीका आसान लगे, वही चुनें। ऐप हर बार वही है, और किसी में भी एडमिन की इजाज़त नहीं चाहिए।

### winget

```powershell
winget install Splitcast.Splitcast
```

फिर नया टर्मिनल खोलें और `splitcast` टाइप करें।

### सीधे डाउनलोड

**[Splitcast डाउनलोड करें](https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe)** और खोलें। कुछ इंस्टॉल नहीं करना है।

> [!TIP]
> Windows कह सकता है कि वह इस ऐप को नहीं पहचानता। बिना पेड सर्टिफ़िकेट वाले हर नए ऐप पर यह दिखता है। इसका मतलब यह नहीं
> कि कोई ख़तरा मिला है। **More info** चुनें, फिर **Run anyway**।

### Start मेन्यू में शॉर्टकट के साथ

इसे PowerShell में पेस्ट करें:

```powershell
irm https://raw.githubusercontent.com/23f3003492/splitcast/main/install.ps1 | iex
```

### अपडेट · अनइंस्टॉल

| | अपडेट | अनइंस्टॉल |
|---|---|---|
| **winget** | `winget upgrade Splitcast.Splitcast` | `winget uninstall Splitcast.Splitcast` |

## तीन आसान स्टेप

1. Splitcast **खोलें**।
2. जिन्हें सुनना है, उन सब पर **टिक** करें।
3. **Share** दबाएँ।

## किसके साथ चलता है

अगर Windows किसी डिवाइस पर आवाज़ चला सकता है, तो Splitcast भी उस पर भेज सकता है: Bluetooth, तार वाले और USB हेडफ़ोन,
स्पीकर, और HDMI या DisplayPort वाले TV और मॉनिटर।

**Windows 11, और Windows 10 (वर्ज़न 1607 से)**, 64-bit। हमने इसे Windows 11 पर Bluetooth ईयरबड, लैपटॉप स्पीकर और FxSound के
साथ टेस्ट किया है। आपके पास कुछ और है?
**[बताएँ कैसा चला](https://github.com/23f3003492/splitcast/issues/new?template=device.yml)**।

## कुछ ठीक नहीं चल रहा?

- **आवाज़ वीडियो से पीछे है:** एक हेडफ़ोन को Windows का आउटपुट बनाएँ और बाकी पर Share करें।
- **एक को पहले सुनाई देता है:** उसकी लाइन पर **Sync** दबाएँ और दोनों के मिलने तक स्लाइडर बढ़ाएँ।
- **आवाज़ फ़ोन कॉल जैसी है:** कोई ऐप हेडफ़ोन का माइक इस्तेमाल कर रहा है। **Settings → System → Sound → Input** में PC का
  अपना माइक चुनें।
- **हेडफ़ोन लिस्ट में नहीं है:** देखें कि वह Windows से जुड़ा है, और आपके फ़ोन से नहीं।

ज़्यादा मदद के लिए [पूरी गाइड](troubleshooting.md) देखें (अंग्रेज़ी में), या
[समस्या बताएँ](https://github.com/23f3003492/splitcast/issues/new/choose)। आप हिन्दी में भी लिख सकते हैं।

अगर Splitcast काम आया, तो एक ⭐ दें। इससे दूसरे लोग भी इसे ढूँढ पाते हैं।

<sub>[MIT लाइसेंस](../LICENSE)। अनुवाद में ग़लती दिखे तो कृपया बताएँ।</sub>
