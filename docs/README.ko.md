<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest"><img src="cover-266kb.webp" alt="Splitcast. Share the sound. Not the earbud. 단 266 KB."></a>
</p>

<p align="center">
  <b>PC 소리를 최대 8개의 헤드폰으로 동시에 들으세요. 앱 크기는 셀카 한 장보다 작습니다.</b>
</p>

<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe"><b>⬇ Windows용 다운로드 (266 KB)</b></a>
</p>

<p align="center"><sub><a href="../README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt-BR.md">Português</a> · <a href="README.fr.md">Français</a> · <a href="README.de.md">Deutsch</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.bn.md">বাংলা</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.vi.md">Tiếng&nbsp;Việt</a> · <a href="README.id.md">Bahasa&nbsp;Indonesia</a> · <a href="README.ru.md">Русский</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.ja.md">日本語</a> · <b>한국어</b></sub></p>

## 266 KB. 이게 전부입니다

<img src="size.svg" width="640" alt="다운로드 크기: Splitcast 266 KB, Voicemeeter 44 MB, WaveSync 51 MB">

파일 하나뿐입니다. 설치 프로그램도, 드라이버도, 재시작도, 계정도 필요 없습니다.

## 이어폰을 나눠 끼지 않는 영화의 밤

노트북 한 대, 두 사람, 헤드폰 두 개. Windows는 그중 하나에만 소리를 보냅니다. Splitcast는 둘 다에, 최대 8개까지
보냅니다.

- 🎧 **어떤 헤드폰이든.** Bluetooth, 유선, USB 모두 되고 브랜드도 상관없습니다.
- 🎚️ **음량은 각자 따로.** 나는 크게, 상대는 작게.
- ⏱️ **모두 함께.** 누구도 먼저 듣지 않습니다.
- 🌙 **조용한 방.** PC를 음소거해도 다른 사람은 계속 들을 수 있습니다.
- 🔒 **안전한 개인 정보.** 무료이고, 계정이 필요 없으며, 오프라인에서도 작동합니다.
- ⌨️ **누구나.** 키보드로 쓸 수 있고 화면 읽기 프로그램도 지원합니다.

## 설치

편한 방법을 고르세요. 어느 방법이든 같은 앱이며, 관리자 권한이 필요 없습니다.

### winget

```powershell
winget install Splitcast.Splitcast
```

그런 다음 새 터미널을 열고 `splitcast` 를 입력하세요.

### 직접 다운로드

**[Splitcast 다운로드](https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe)** 후 실행하세요. 설치할 것이 없습니다.

> [!TIP]
> Windows에서 인식할 수 없는 앱이라고 표시할 수 있습니다. 유료 인증서가 없는 새 프로그램에는 항상 나오는 안내이며,
> 문제가 발견됐다는 뜻이 아닙니다. **추가 정보** 를 누른 다음 **실행** 을 선택하세요.

### 시작 메뉴에 추가

PowerShell에 다음을 붙여넣으세요.

```powershell
irm https://raw.githubusercontent.com/23f3003492/splitcast/main/install.ps1 | iex
```

### 업데이트 · 제거

| | 업데이트 | 제거 |
|---|---|---|
| **winget** | `winget upgrade Splitcast.Splitcast` | `winget uninstall Splitcast.Splitcast` |

## 세 단계로 시작하기

1. Splitcast를 **실행** 하세요.
2. 함께 들을 사람을 모두 **체크** 하세요.
3. **Share** 버튼을 누르세요.

## 지원하는 기기

Windows에서 소리를 재생할 수 있는 기기라면 Splitcast로 공유할 수 있습니다. Bluetooth, 유선, USB 헤드폰과 스피커, 그리고
HDMI나 DisplayPort로 연결한 TV와 모니터를 지원합니다.

64비트 **Windows 11, 그리고 Windows 10 버전 1607 이상** 에서 작동합니다. Windows 11에서 Bluetooth 이어폰, 내장 스피커,
FxSound로 테스트했습니다. 다른 기기를 쓰시나요?
**[사용해 본 결과를 알려 주세요](https://github.com/23f3003492/splitcast/issues/new?template=device.yml)**.

## 문제가 있나요?

- **소리가 화면보다 늦음:** 헤드폰 하나를 Windows 출력으로 설정하고 나머지에 공유하세요.
- **한 사람이 먼저 들음:** 그 줄에서 **Sync** 버튼을 누르고 서로 맞을 때까지 슬라이더를 움직이세요.
- **전화 통화처럼 들림:** 어떤 앱이 헤드폰의 마이크를 쓰고 있습니다. **설정 → 시스템 → 소리 → 입력** 에서 PC의 마이크를 선택하세요.
- **목록에 헤드폰이 없음:** 휴대폰이 아니라 Windows에 연결되어 있는지 확인하세요.

자세한 내용은 [전체 안내서](troubleshooting.md) (영어)를 보거나 [문제를 신고](https://github.com/23f3003492/splitcast/issues/new/choose) 해 주세요. 한국어로 쓰셔도 됩니다.

Splitcast가 도움이 되었다면 ⭐ 를 눌러 주세요. 다른 사람들이 찾는 데 도움이 됩니다.

<sub>[MIT 라이선스](../LICENSE). 번역 오류를 발견하면 알려 주세요.</sub>
