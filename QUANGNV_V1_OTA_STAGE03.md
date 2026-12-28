# OTA V1 — giai đoạn 03 TEST — 28/12/2026

Nền phát hành bất biến: 1.0.9 R46 L37. Chủ dự án yêu cầu hoàn thiện OTA, không ảnh hưởng chức năng ổn định. Chưa phát hành bản OTA.

## Kết quả
- Giao dịch TEST độc lập trong thư mục tạm, với gói dữ liệu giả ký RSA SHA-256; xác minh manifest, kích thước, SHA-256 toàn gói và từng thành phần, phạm vi tệp, version tăng, đồng ý và điều kiện Word đóng mô phỏng. Giữ thế hệ trước, kích hoạt bằng pointer nguyên tử, hoàn nguyên khi kiểm tra thất bại.
- 23 test Python đạt (6 vị trí lỗi; 2 thời điểm kết thúc tiến trình thật trước/sau commit trên Linux). 14 test gate Stage01 và 7 test identity Stage02 chạy lại đạt. Không tự nhận là thử cài đặt trên Word.
- CRC ZIP và 491 tệp nguồn L37 đối chiếu byte nguyên vẹn; EXE chính thức kiểm lại đúng SHA-256, 38 tài nguyên manifest, 16 mẫu tích hợp và Ribbon/DOTM. Không sửa bộ cài, VBA, Home DLL hay chức năng nghiệp vụ.
- Bộ Windows TEST riêng: mã C# chạy selftest trong thư mục tạm, không cài add-in/không ghi Registry/không kết nối OTA; chỉ đọc ba hash và receipt để nhận diện L37. Chưa biên dịch/chạy Windows. Đây không phải EXE OTA hay ứng viên phát hành.

## Lưu trữ
Drive riêng owner-only, ZIP Stage03 đầy đủ lồng Stage02/Stage01/L37: 50.259.617 byte SHA-256 cc223c46f96c3855fdad9ea75915f29875df27f4a04070b76c077147f7c18cc5. Bộ Windows TEST riêng 6.191 byte SHA-256 744ad9b19d0ac6f880636a307ab80a6dd5871fe1c341e9bd24bf071eb6f6fc47. Cả hai SHA so sau upload đạt. Không công khai kho nguồn.

## RELEASE HOLD
Chưa khôi phục source khớp binary Center/Launcher/engine: hai kho FullSetup lịch sử bị provider từ chối tải theo cảnh báo bảo mật, không vượt cảnh báo, chưa xác định nội dung. Cần nguồn sạch dạng văn bản và log selftest Windows. Chưa hoàn thành giao thức --ota-install của wrapper và rollback thực tế toàn cài đặt, chưa kiểm Windows/Word và chữ ký production. Chưa đóng gói hay phát hành EXE mới. Không thay đổi feed, link tải EXE, cẩm nang Word/PDF, V2/R47/legacy OTA. Không GPT Library.

STAGE03 / ISOLATED_TRANSACTION_23_PASS / STAGE01_14_PASS / STAGE02_7_PASS / L37_STATIC_BYTE_EQUAL / WINDOWS_NATIVE_PENDING / EXACT_SOURCE_BLOCKED / RELEASE_HOLD.
