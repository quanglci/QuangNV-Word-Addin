# OTA V1 — Khôi phục nguồn 28/12/2026

Đã tìm và tải trực tiếp từ các hồ sơ nguồn lịch sử độc lập, không cần chủ dự án tải lại. Không vượt cảnh báo bảo mật đối với hai archive FullSetup từng bị từ chối. Ba gói nguồn có CRC đạt, 310 mục inventory SHA-256 khớp, không thấy tên tệp EXE/DLL/private-key theo kiểm tra đuôi; chưa chạy code hoặc phân tích malware đầy đủ.

- FIX13 R1 Source Milestone ngày 04/12/2026 chứa Go/OTA_Center và bằng chứng build trong evidence/FIX13_Review.json. SHA output Center be98b8dd70b99495c888d9127b5668e14e1910e10749c7525529bc9d6c4ef398 (8.565.248 byte) trùng chính binary Center L37. SHA archive b65ed9f847b15a3d2601351a927edc82c9696bc951bc49e800513960c3fcc40a. Đã khôi phục nguồn có provenance khớp; chưa biên dịch lại.
- FIX11 R1 FullSetup Source Record có nguồn RibbonLauncher và manifest/verification SHA 713e40a3a2a7cf99811e463f85ff18a501decc98f6b338087a72ef0569e61196 trùng Launcher L37. Center FIX11 cũ, không dùng thay Center L37.
- FIX13 R1 FullSetup Source Record có nguồn installer và manifest phiên bản 1.0.1, chứa cùng SHA Center. Hồ sơ FullSetup 1.0.8 xác nhận OTA binaries giữ nguyên từ 1.0.7; release_version và manifest thay đổi. Cần đối chiếu thêm để khôi phục chính xác engine 1.0.8 và wrapper L37; không lùi nền.
- Kho nguồn khôi phục riêng owner-only, 7.432.759 byte SHA-256 2e19777741949fbd605b9070a7755cfde200bd47ffaa00e4506abd85775035ee, đối chiếu Drive sau upload đạt. Các source và log Stage03 giữ nguyên tại kho đã lưu. Không đưa ZIP nguồn công khai.

Nền L37 giữ nguyên, Windows isolated TEST 15/15 đạt. Chưa tích hợp/biên dịch hoặc thử cài Word thật, chưa phát hành, feed disabled, không đổi V2/R47/legacy OTA/link/guide.

SOURCE_PROVENANCE_RECOVERED_CENTER_LAUNCHER / FULLSETUP_EXACT_VERSION_REVIEW_PENDING / RELEASE_HOLD.
