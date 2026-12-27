# QuangNV Word Add-in V1 — 1.0.9 R46 L35: BẢN ĐÃ NGHIỆM THU (27/12/2026)

- Chủ dự án xác nhận sử dụng ổn định thực tế trên Windows. Chưa nhận ZIP log native, không khẳng định đã tự chạy hoặc đọc log Windows.
- [EXE L35 chính thức](https://drive.google.com/file/d/1HNViihycpm8WuH_-FbAWuSzld4qtXr-6/view) — `QuangNV_Add-in_1.0.9_R46_L35.exe`, 72.755.712 byte; SHA-256 `05cca7a44065544ded13298a6f60183d04a3f094c913fff44ff906c0d71f66d0`, quyền anyone-reader. Bản nguyên gốc TEST và nguồn lưu riêng. L33 đã chuyển kho riêng, giữ nguyên byte, không còn phân phối từ thư mục tải công khai.
- [PDF L35 chính thức](https://drive.google.com/file/d/1_QbxIpC2yv85Qrf3jQsrtXFEtOL20iMQ/view) — giữ nguyên ID để nút Cẩm nang vẫn mở trực tiếp; SHA-256 `e17355c79fd10392cb349a1c9f9ef929b326c98d340823b92d991b67c17ffb1a`; 22 trang, 43 liên kết, 18 trang pixel-identical, chỉ 4 trang đổi trạng thái/tên EXE. Word/PDF chính thức và bản TEST cũ lưu riêng. Điều khoản 1.2 và mã nguồn L35 không thay đổi.
- Nguồn SHA-256 `ab28f98ce544aa9168af6238633199b703785ad85d5213a3c25c8b902d1a63c8`. V2/R47/OTA không đổi, không lưu GPT Library.

## Lịch sử trước nghiệm thu (ghi nhận tại thời điểm TEST)

# QuangNV Word Add-in V1 — 1.0.9 R46 L35 TEST (27/12/2026)

- Kế thừa chính xác L34 TEST, SHA-256 `7c2be6741dc2ae0ad2c850376ce393a06e661da2b55b9e41b8f9a18ac3090c31`. Nền phát hành chính thức vẫn là L33 đã được chủ dự án nghiệm thu Windows.
- Mẫu văn bản gộp một menu lớn, 18 mẫu Đảng và 20 mẫu Hành chính giữ nguyên ID/tag/callback. Ba icon khác nhau: mẫu xanh dương, thiết lập tím, hỗ trợ xanh lá. Thêm nút Trộn văn bản ở Home trên hai menu chèn quốc hiệu/nơi nhận; giữ nguyên nút tab Thể thức Văn bản.
- Hỗ trợ người dùng giữ chức năng cập nhật. Cẩm nang mở thẳng [PDF L35 TEST công khai](https://drive.google.com/file/d/1_QbxIpC2yv85Qrf3jQsrtXFEtOL20iMQ/view), không trang giới thiệu HTML; Google Forms và thư mục tải EXE giữ nguyên. Điều khoản 1.2, bỏ số điện thoại tác giả khỏi code được phân phối và tài liệu L35, giữ email. Không sửa binary các bản đã phát hành.
- Gói EXE sinh ra `QuangNV_Add-in_1.0.9_R46_L35_TEST.exe`. EXE chính thức L33 chỉ đổi tên metadata thành [QuangNV_Add-in_1.0.9_R46_L33.exe](https://drive.google.com/file/d/1whQfsm1tetYhfGi61l_NAVaw-mLcjsg9/view), ID và SHA-256 giữ nguyên.
- Cẩm nang 22 trang, 20 chương, 43 liên kết, đã render LibreOffice; 14 trang giống từng pixel L34, 8 trang cập nhật. Chỉ PDF công khai, DOCX và ZIP nguồn lưu Drive riêng. SHA-256 gói nguồn L35: `ab28f98ce544aa9168af6238633199b703785ad85d5213a3c25c8b902d1a63c8`.
- Static: 99/99 đầu vào, 85 byte-identical so với cha; kiểm XML hai thế hệ, toàn bộ callback và 38 mẫu, các module VBA khác gồm OTA giữ nguyên; sáu bộ tham chiếu và watchdog PASS. Cổng kiểm thử native giữ nguyên, chưa chạy Windows/Word L35. Chạy TAO_EXE.cmd, gửi GUI_LAI_R46_Auto46L35.zip + EXE nếu đạt, LOI_R46_Auto46L35.zip nếu lỗi. Bản TEST chưa công bố EXE.
- V2/R47/OTA không thay đổi. Không lưu GPT Library.
- [Cẩm nang](QUANGNV_V1_USER_GUIDE.md) · [Mốc mới nhất](QUANGNV_V1_LATEST.json) · [Checkpoint L34](QUANGNV_V1_AUTOBUILD46L34_HANDOVER.md).

## Nhận bộ cài Windows L35 TEST — 27/12/2026
- Nhận `QuangNV_Add-in_1.0.9_R46_L35_TEST.exe`, 72.755.712 byte; SHA-256 `05cca7a44065544ded13298a6f60183d04a3f094c913fff44ff906c0d71f66d0`. Đã lưu Drive riêng và xác minh metadata SHA-256 khớp; không công khai EXE TEST.
- Kiểm tra cấu trúc PE và resource: 2 Ribbon XML, 2 quan hệ, 3 icon và 16 tệp mẫu trộn tích hợp byte-identical với nguồn; điều khoản 1.2, email và dấu hiệu phiên bản L35 hiện diện; không tìm thấy số điện thoại tác giả ở dạng văn bản trong EXE ngoài. Chưa chạy Word trên môi trường này, chưa nhận ZIP log native và chưa có xác nhận nghiệm thu từ chủ dự án. Bản phát hành L33 vẫn giữ nguyên.
