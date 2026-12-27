# QuangNV Word Add-in V1 — 1.0.9 R46 L36 TEST (27/12/2026)

- Nền đúng L35 TEST SHA-256 `ab28f98ce544aa9168af6238633199b703785ad85d5213a3c25c8b902d1a63c8`, L35 đã được chủ dự án xác nhận dùng ổn định trên Windows và công bố. [EXE L35 chính thức](https://drive.google.com/file/d/1HNViihycpm8WuH_-FbAWuSzld4qtXr-6/view); L33 đã chuyển kho riêng.
- Điều khoản 1.3: nhấn mạnh QuangNV chỉ là phần mềm hỗ trợ, không thay thế đánh giá chuyên môn/khâu kiểm tra, không phải hệ thống lưu hồ sơ; người dùng chịu trách nhiệm tính hợp pháp, quyền sử dụng, bảo mật, quản lý và sao lưu dữ liệu. Giới hạn trách nhiệm đối với thiệt hại do thao tác/quản lý dữ liệu, thiếu sao lưu và sự cố ngoài phạm vi kiểm soát trong phạm vi pháp luật cho phép, không miễn nghĩa vụ pháp lý bắt buộc hoặc quyền hợp pháp của người dùng.
- Sửa riêng điều khoản 1, 5, 6, 7 và phiên bản; 6 điều khác giữ nguyên; điều kiện chấp thuận bắt buộc trước khi cài đặt, từ chối thì thoát. Installer C#, trang điều khoản trong Word, TXT và DOCX đồng nhất; bổ sung 4 assertion vào mỗi native terms self-test. Các dòng VBA được chia dưới 1023 ký tự.
- [PDF cẩm nang L36 TEST](https://drive.google.com/file/d/1Kp7_j2G9RVkf_ZlcwbH0C5tk2AHrz5fV/view), 22 trang, 43 liên kết, 19/22 trang giống từng pixel với L35 chính thức; 3 trang thay đổi đã kiểm tra LibreOffice. Bản Word và PDF nguồn riêng tư. L35 chính thức vẫn dùng PDF riêng, điều khoản 1.2.
- Static 99/99 input SHA, 92/99 byte-identical; Ribbon, 38 mẫu, VBA còn lại, Home/COM, in, QR, trộn, chuẩn hóa, OTA và góp ý giữ nguyên. Bảy kiểm thử tham chiếu PASS; Windows native L36 pending. Nguồn ZIP SHA-256 `9574afcb7f86f3330e9a71f0939121e3b5a67eeb4b3d1f5d03fc16d5f9c0982b`.
- Build trên Windows: giải nén, chạy TAO_EXE.cmd. EXE `QuangNV_Add-in_1.0.9_R46_L36_TEST.exe`, gửi GUI_LAI_R46_Auto46L36.zip + EXE nếu đạt hoặc LOI_R46_Auto46L36.zip nếu lỗi. Chỉ phát hành EXE khi người dùng nghiệm thu.
- V2/R47/OTA giữ nguyên. Không lưu GPT Library.

[Checkpoint L35 đã nghiệm thu](QUANGNV_V1_AUTOBUILD46L35_HANDOVER.md) · [Cẩm nang](QUANGNV_V1_USER_GUIDE.md) · [Mốc mới nhất](QUANGNV_V1_LATEST.json).
