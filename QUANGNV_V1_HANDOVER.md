# QuangNV Word Add-in V1 — 1.0.9 R46

**Mốc làm tiếp: L37 TEST (28/12/2026).** Kế thừa L36: chỉnh tên menu và sáu thanh tiêu đề tiếng Việt, ẩn mã BIN ngân hàng, rút gọn phiên bản cài đặt. 99/99 input SHA-256, 10 tham chiếu PASS, native Windows chưa chạy. L35 vẫn chính thức.

**Bản chính thức: L35, chủ dự án xác nhận sử dụng ổn định Windows.** [Tải EXE L35](https://drive.google.com/file/d/1HNViihycpm8WuH_-FbAWuSzld4qtXr-6/view) · [Cẩm nang PDF L35](https://drive.google.com/file/d/1_QbxIpC2yv85Qrf3jQsrtXFEtOL20iMQ/view). L33 đã về kho riêng, L35 không đổi nội dung EXE khi công bố.

**Cẩm nang toàn diện:** L37 TEST cập nhật riêng 28/12/2026 theo các nhãn/chức năng mới, 66 trang, giữ 56 trang giống pixel với L36. L35 và L36 cũ không thay đổi. **Bản 27/12/2026:** 66 trang, 20 chương, 3 trang phụ lục tra cứu; 113 vị trí nút có hành động và 1 dòng phiên bản đã đối chiếu với Ribbon L35/L36, chi tiết từng tùy chọn và tính năng nhỏ. Chương chuẩn hóa trang 16–19, AI trang 29–33. Hai PDF cập nhật đúng ID cũ, SHA-256 và quyền anyone-reader xác minh; Word và PDF trước đó lưu riêng. Không thay đổi mã nguồn/EXE, trạng thái nghiệm thu giữ nguyên.

## Hồ sơ hiện hành
- [Checkpoint L37 TEST](QUANGNV_V1_AUTOBUILD46L37_HANDOVER.md)
- [Checkpoint L36 TEST](QUANGNV_V1_AUTOBUILD46L36_HANDOVER.md)
- [Checkpoint L35 đã nghiệm thu](QUANGNV_V1_AUTOBUILD46L35_HANDOVER.md)
- [Mốc mới nhất và SHA-256](QUANGNV_V1_LATEST.json)
- [Cẩm nang sử dụng](QUANGNV_V1_USER_GUIDE.md)
- [Quy tắc phát triển V1](QUANGNV_V1_RULES.md)
- [Checkpoint L34 TEST](QUANGNV_V1_AUTOBUILD46L34_HANDOVER.md)
- [Checkpoint L33](QUANGNV_V1_AUTOBUILD46L33_HANDOVER.md)

## Lịch sử đầy đủ trước L35
[Đọc nguyên văn hồ sơ bàn giao lịch sử V1](https://github.com/quanglci/QuangNV-Word-Addin/blob/a303e294b7d5c4e2ca906c73e65822640a2eabaf/QUANGNV_V1_HANDOVER.md). Bản lịch sử được giữ nguyên tại commit cố định; file này là đầu mối luôn trỏ đến checkpoint mới nhất. Kho đầy đủ mã nguồn từng phiên bản và hồ sơ riêng ở Google Drive của chủ dự án; không công khai ZIP nguồn.

## Kỷ luật phát triển
Tiếp tục từ checkpoint gần nhất; không làm lại từ đầu, giữ chức năng đã ổn định, kiểm tra hồi quy, lưu đủ mã nguồn, đồng bộ Word/PDF; phân biệt bản TEST và bản được nghiệm thu. Chưa sửa V2, R47 hoặc OTA. Không lưu GPT Library.
