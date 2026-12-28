# OTA V1 — giai đoạn 02 — 28/12/2026

Mốc phát hành giữ nguyên 1.0.9 R46 L37. Chủ dự án gửi ảnh kết quả: Kiểm tra phiên bản Hoàn tất; đang sử dụng 1.0.8; đích Chưa phát hành; chưa có bản cập nhật mới. Kết nối đã được kiểm tra thực tế trên máy chủ dự án, chưa thử tải/cài OTA.

## Xử lý nhận diện phiên bản
- Manifest engine trong EXE L37 vẫn là 1.0.8; version wrapper 1.0.9.37. Nguồn Center lịch sử đọc version kỹ thuật từ hồ sơ cài đặt.
- Module nguồn ứng viên tách nhãn sản phẩm 1.0.9 R46 L37 khỏi version kỹ thuật, kiểm tra receipt đúng kênh và SHA-256 ba thành phần DOTM, Home DLL, bộ gỡ cài đặt. Không sửa hồ sơ cũ, không cho tải/cài.
- 7 test Python đạt; kiểm trực tiếp EXE đã nghiệm thu, 3 tài nguyên thật, 3 ca thay đổi byte từ chối. Receipt thử là mô phỏng, không phải dữ liệu cài Windows.
- Module Go và test Go đã viết, chưa ghép vào Center hiện hành/chưa biên dịch hoặc chạy Windows. Cần source chính xác của Center trước khi tích hợp; không thay updater bằng code lịch sử, không đóng gói EXE mới.

## Lưu trữ
ZIP đầy đủ Stage02, gồm nguyên Stage01 và toàn bộ L37/nguồn tham chiếu, module mới và log kiểm thử, lưu Drive riêng owner-only: 50.227.897 byte; SHA-256 7f3079f552a92bc755eb5a9891eedaaf8ab1d2848a24866cbaa11b4596a07f2e, đã đối chiếu sau upload. Không công khai nguồn.

## Giữ nguyên
Feed schema2 vẫn enabled=false; không phát hành EXE, không ảnh hưởng V2/R47/OTA legacy/đường tải L37. Cẩm nang Word/PDF giữ nguyên vì chưa đổi chức năng phát hành. Bước tiếp theo: khôi phục nguồn Center khớp binary, tích hợp nhận diện, hoàn thiện wrapper với giao thức cài OTA và rollback đầy đủ, kiểm thử Windows, ký/chờ nghiệm thu.

STAGE02 SOURCE_CANDIDATE / CHECK_CONNECTION_REPORTED_PASS / IDENTITY_MODEL_PASS / RELEASE_HOLD.
