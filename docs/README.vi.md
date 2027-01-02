<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest"><img src="cover-266kb.webp" alt="Splitcast. Share the sound. Not the earbud. Chỉ 266 KB."></a>
</p>

<p align="center">
  <b>Nghe âm thanh từ PC trên tối đa tám tai nghe cùng lúc, với một ứng dụng nhỏ hơn cả ảnh selfie của bạn.</b>
</p>

<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe"><b>⬇ Tải về cho Windows (266 KB)</b></a>
</p>

<p align="center"><sub><a href="../README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt-BR.md">Português</a> · <a href="README.fr.md">Français</a> · <a href="README.de.md">Deutsch</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.bn.md">বাংলা</a> · <a href="README.tr.md">Türkçe</a> · <b>Tiếng&nbsp;Việt</b> · <a href="README.id.md">Bahasa&nbsp;Indonesia</a> · <a href="README.ru.md">Русский</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a></sub></p>

## 266 KB. Chỉ vậy thôi.

<img src="size.svg" width="640" alt="Dung lượng tải về: Splitcast 266 KB, Voicemeeter 44 MB, WaveSync 51 MB">

Một tệp duy nhất. Không cần cài đặt, không trình điều khiển, không khởi động lại, không tài khoản.

## Xem phim cùng nhau, không phải chia tai nghe

Một laptop, hai người và hai tai nghe. Windows chỉ gửi âm thanh đến một chiếc. Splitcast gửi đến cả hai, thậm chí cả tám.

- 🎧 **Tai nghe nào cũng được.** Bluetooth, có dây hay USB, mọi thương hiệu.
- 🎚️ **Âm lượng riêng cho từng người.** Bạn nghe to, người kia nghe nhỏ.
- ⏱️ **Tất cả cùng lúc.** Không ai nghe trước câu đùa.
- 🌙 **Căn phòng yên tĩnh.** Tắt tiếng PC, những người khác vẫn nghe bình thường.
- 🔒 **Riêng tư.** Miễn phí, không cần tài khoản, dùng được khi không có mạng.
- ⌨️ **Cho mọi người.** Dùng được bằng bàn phím và hỗ trợ trình đọc màn hình.

## Cài đặt

Chọn cách nào tiện cho bạn. Ứng dụng đều như nhau và không cách nào cần quyền quản trị.

### winget

```powershell
winget install Splitcast.Splitcast
```

Sau đó mở một cửa sổ terminal mới và gõ `splitcast`.

### Tải trực tiếp

**[Tải Splitcast](https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe)** rồi mở lên. Không cần cài đặt gì.

> [!TIP]
> Windows có thể báo rằng không nhận ra ứng dụng. Thông báo này hiện với mọi chương trình mới không có chứng chỉ trả phí;
> nó không có nghĩa là đã phát hiện vấn đề. Chọn **Thông tin thêm**, rồi **Vẫn chạy**.

### Có lối tắt trong menu Start

Dán lệnh này vào PowerShell:

```powershell
irm https://raw.githubusercontent.com/23f3003492/splitcast/main/install.ps1 | iex
```

### Cập nhật · Gỡ cài đặt

| | Cập nhật | Gỡ cài đặt |
|---|---|---|
| **winget** | `winget upgrade Splitcast.Splitcast` | `winget uninstall Splitcast.Splitcast` |

## Bắt đầu trong ba bước

1. **Mở** Splitcast.
2. **Đánh dấu** tất cả những người sẽ nghe.
3. Nhấn **Share**.

## Dùng được với

Nếu Windows phát được âm thanh trên một thiết bị, Splitcast có thể chia sẻ đến đó: tai nghe Bluetooth, có dây và USB, loa,
cùng TV và màn hình qua HDMI hoặc DisplayPort.

**Windows 11, và Windows 10 từ phiên bản 1607**, 64-bit. Chúng tôi đã thử trên Windows 11 với tai nghe Bluetooth, loa tích hợp
và FxSound. Bạn dùng thiết bị khác?
**[Cho chúng tôi biết kết quả](https://github.com/23f3003492/splitcast/issues/new?template=device.yml)**.

## Có gì chưa ổn?

- **Âm thanh chậm hơn hình:** đặt một tai nghe làm đầu ra của Windows, rồi chia sẻ cho những người còn lại.
- **Một người nghe thấy trước:** nhấn **Sync** ở dòng của người đó và kéo thanh trượt đến khi khớp nhau.
- **Nghe như cuộc gọi điện thoại:** có ứng dụng đang dùng micrô của tai nghe. Vào **Cài đặt → Hệ thống → Âm thanh → Đầu vào** và chọn micrô của PC.
- **Tai nghe không có trong danh sách:** kiểm tra xem nó đang kết nối với Windows chứ không phải với điện thoại.

Cần thêm trợ giúp, hãy xem [hướng dẫn đầy đủ](troubleshooting.md) (tiếng Anh) hoặc [báo lỗi](https://github.com/23f3003492/splitcast/issues/new/choose). Bạn có thể viết bằng
tiếng Việt.

Nếu Splitcast cứu buổi xem phim của bạn, một ⭐ sẽ giúp người khác tìm thấy nó.

<sub>[Giấy phép MIT](../LICENSE). Thấy lỗi dịch? Hãy cho chúng tôi biết.</sub>
