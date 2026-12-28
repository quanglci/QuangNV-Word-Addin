# OTA V1 — Giai đoạn 04 (TEST) — 28/12/2026

**Nền phát hành bất biến: 1.0.9 R46 L37. RELEASE HOLD.** Không sửa bản cài, mã nguồn nghiệp vụ, link tải EXE/PDF, V2, R47 hoặc OTA legacy. Không phát hành bản mới.

## Thực hiện
- Dựa trên nguồn FIX13 có provenance trùng Center L37, tạo ứng viên độc lập chỉ đọc. Ba tệp Go lịch sử được thay đổi, thêm năm tệp Go và script build TEST. Nhận diện nhãn 1.0.9 R46 L37 qua receipt kỹ thuật 1.0.8 và SHA DOTM, Home DLL, uninstaller; không khớp thì báo chưa xác minh. Giữ receipt kỹ thuật và Launcher hiện hành nguyên trạng.
- Giao diện có nhãn Bản kiểm thử, tiêu đề Cập nhật phần mềm. Chỉ GET manifest đúng endpoint V1, giới hạn 1 MiB, không theo chuyển hướng. Không có đường tải/chạy EXE, tự thông báo hay tự cài; manifest bật cũng khóa cài đặt.
- Inventory 55 thành phần (38 payload engine, 16 mẫu trộn, 1 uninstaller). Bộ audit Windows chỉ đọc 60 mục, gồm versioned Center mà Launcher chạy, receipt, layout junction và ownership Control Panel; không đổi Registry/Word/dữ liệu. Chưa chạy audit hoặc build Center trên Windows.
- Đối chiếu wrapper L37 thật: không nhận tham số OTA trực tiếp; engine có tham số riêng nhưng không thay thế wrapper. Wrapper chặn Center/Launcher đang chạy và chưa hoàn nguyên toàn bộ nếu lỗi ở bước catalog, uninstaller, Registry hoặc kiểm tra sau engine commit. Do đó không đưa L37/engine hiện tại vào feed.

## Kiểm tra
- 491 tệp L37 nguyên byte; EXE L37 SHA-256 `ddf0db63a95587de7dab2c5dc442b56cc536629221ea80d4b2f2ed41176b0fdd`; 38 resource, 16 mẫu trộn, Ribbon/DOTM đúng.
- 14/14 gate, 7/7 identity, 23/23 giao dịch cô lập PASS chạy lại; Windows Stage03 có log 15/15. Stage04 kiểm tĩnh PASS. Đây không phải kiểm thử Word/OTA thực tế.
- Chưa biên dịch Go ứng viên, chưa chạy audit PowerShell trên Windows, chưa có nguồn engine FullSetup 1.0.8 khớp hoàn toàn, chưa thực hiện outer rollback native và nghiệm thu tích hợp. Chỉ có source TEST, chưa có EXE phát hành.

## Lưu hồ sơ
- ZIP nguồn Stage04 chứa trọn ZIP Stage03 (bao gồm Stage02, Stage01, nguồn L37 nguyên vẹn), ZIP khôi phục lịch sử, nguồn FIX13 đối chiếu, mã mới, diff, test và log. Google Drive riêng owner-only; SHA-256 `b00954f6fe88171584fd49f67c6e41b230613ed8c3925bb2989b380fdb4ec4f6`.
- Bộ TEST source nhỏ (không có EXE) lưu Drive riêng; SHA-256 `d4f6694091e662e87a64e99485687ef01aeab07a8f31fe7128635184724b6842`. Không GPT Library.
- Feed V1 tiếp tục enabled=false (blob f1d73a36710d362634db0b307ebcc027bf6dc38c); feed legacy và chỉ mục phát hành L37 không đổi. Cẩm nang Word/PDF L37 chưa thay vì sản phẩm không đổi.

## Bước tiếp
Hoàn thiện tương thích wrapper/native engine, giao dịch bao ngoài với rollback receipt, versioned Center, catalog, Registry, junction và uninstaller; xác minh khóa ký do chủ dự án quản lý, thử Windows Word 32/64-bit và hai kiểu layout, lỗi/mất điện và hồi quy các chức năng đã ổn định. Chỉ mở kênh khi bản TEST được nghiệm thu và chủ dự án chấp thuận phát hành.
