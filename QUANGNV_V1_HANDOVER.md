# QuangNV Word Add-in V1 — 1.0.9 R46

**Mốc làm tiếp: L35 TEST (27/12/2026).** Kế thừa chính xác L34 TEST, phạm vi chỉnh giao diện Ribbon, nút Home, cẩm nang trực tiếp và thông tin liên hệ. 99/99 đầu vào kiểm SHA-256, static và 7 kiểm thử tham chiếu PASS; chưa nghiệm thu thực tế Microsoft Word/Windows L35. Bản chính thức đang phát hành vẫn là L33 đã nghiệm thu Windows, chỉ đổi tên file EXE, không đổi nội dung.

## Hồ sơ hiện hành
- [Checkpoint L35 TEST](QUANGNV_V1_AUTOBUILD46L35_HANDOVER.md)
- [Mốc mới nhất và SHA-256](QUANGNV_V1_LATEST.json)
- [Cẩm nang sử dụng](QUANGNV_V1_USER_GUIDE.md)
- [Quy tắc phát triển V1](QUANGNV_V1_RULES.md)
- [Checkpoint L34 TEST](QUANGNV_V1_AUTOBUILD46L34_HANDOVER.md)
- [Checkpoint L33](QUANGNV_V1_AUTOBUILD46L33_HANDOVER.md)

## Lịch sử đầy đủ trước L35
[Đọc nguyên văn hồ sơ bàn giao lịch sử V1](https://github.com/quanglci/QuangNV-Word-Addin/blob/a303e294b7d5c4e2ca906c73e65822640a2eabaf/QUANGNV_V1_HANDOVER.md). Bản lịch sử được giữ nguyên tại commit cố định; file này là đầu mối luôn trỏ đến checkpoint mới nhất. Kho đầy đủ mã nguồn từng phiên bản và hồ sơ riêng ở Google Drive của chủ dự án; không công khai ZIP nguồn.

## Kỷ luật phát triển
Tiếp tục từ checkpoint gần nhất; không làm lại từ đầu, giữ chức năng đã ổn định, kiểm tra hồi quy, lưu đủ mã nguồn, đồng bộ Word/PDF; phân biệt bản TEST và bản được nghiệm thu. Chưa sửa V2, R47 hoặc OTA. Không lưu GPT Library.
