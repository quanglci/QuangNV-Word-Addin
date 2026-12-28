# OTA V1 — Giai đoạn 05 (TEST) — 28/12/2026

**Bản phát hành bất biến: 1.0.9 R46 L37. RELEASE HOLD.** Không sửa L37, V2/R47, legacy OTA, link EXE/PDF hoặc cẩm nang; không GPT Library.

## Giao dịch bao ngoài
- Triển khai prototype POSIX chạy được, tạo thư mục TEST riêng và khóa tiến trình, không truy cập cài Word. Trích 55 tài nguyên L37 thật (38 engine, 16 mẫu trộn, 1 uninstaller) từ EXE đã nghiệm thu, 44.240.106 byte, xác minh SHA từng thành phần, dùng như dữ liệu byte bất động. Candidate là dữ liệu text vô hại, không phải EXE.
- 78 mục file trong mô hình (gồm receipt, Center theo phiên bản, marker/layout, backup pointer và 14 bản ghi Registry mô hình), 2 trạng thái thư mục. Journal PREPARED/APPLYING/COMMITTED/RESTORING/RESTORED; hash index và backup, kiểm từng bước engine, catalog, uninstaller, Control Panel; commit chỉ sau full readback; hoàn nguyên ngược thứ tự và xác minh SHA. Hỗ trợ ngắt tiến trình trước/sau commit và trong khi restore; tệp tạm đã flush đúng SHA, journal pending hợp lệ được xử lý. Dữ liệu lạ, hash hỏng, link không đúng, pending lạ thì dừng an toàn. Không tự đoán đường dẫn hay xóa dữ liệu người dùng.
- Scope review gồm 55 target, 9 mapped directories và 7 mẫu key Registry cho hai view. 6 COM key từ lịch sử engine 1.0.1; chưa chứng minh write-set hoàn chỉnh của engine L37 1.0.8. Symlink Linux chỉ mô phỏng junction NTFS.
- Source Windows Registry TEST độc lập: sao lưu typed value/subtree/key vắng thành snapshot file có SHA, kiểm đầy đủ snapshot trước khi restore; kiểm sentinel và scope, phát hiện snapshot sai SHA. Chỉ tạo/thu dọn key TEST ngẫu nhiên có marker/token trong HKCU Software, không truy cập key Word/QuangNV đã cài. Dự kiến 10 phép/view. Chưa build/chạy native; chưa kiểm ACL, Registry aliases, mất điện Windows hoặc tích hợp journal native.

## Kết quả
- 32 nhóm test unittest Stage05 (nhiều subtest) PASS trên Linux; thử kết thúc tiến trình thật sau engine/giữa catalog/trước/sau commit, giữa hoàn nguyên, sau flush trước atomic replace file/journal. Rollback đúng byte/absence đối với phần thử; sentinel user docs/settings/V2/R47/legacy không đổi.
- Chạy lại 14/14 Stage01, 7/7 Stage02, 23/23 Stage03, kiểm tĩnh Stage04 PASS; Windows Stage03 có log 15/15 trước đó. Kiểm lại 491 tệp L37 nguyên byte và EXE L37 SHA `ddf0db63a95587de7dab2c5dc442b56cc536629221ea80d4b2f2ed41176b0fdd`.
- Đây không phải chạy bộ cài thật/Word thật. Chưa native Stage04/Stage05, chưa xác định trọn nguồn engine 1.0.8, chưa kiểm hoàn nguyên cả NTFS/Registry/ACL/Word thực tế. Không phát hành hay kích hoạt.

## Lưu nguồn
ZIP Stage05 chứa toàn bộ Stage04 nguyên vẹn, mã mới, scope, test và log, nguồn Windows TEST. Google Drive owner-only, SHA-256 `1fe0c0b4ca4b023d0067f4d283ba667a66bcdf1507108c82104da6e9182c165d`; bộ Registry TEST source nhỏ SHA-256 `cc94da48505e52d1d8856b26f2d4450b926533788b22dfd9cab0afd66aea30cb`. Không công khai nguồn. Feed V1 disabled, SHA Git blob `f1d73a36710d362634db0b307ebcc027bf6dc38c`; legacy và chỉ mục release không đổi.

## Điều kiện còn lại
Tích hợp native coordinator trước mọi mutation, khóa và handoff an toàn, xác minh exhaustively write-set của đúng engine, kiểm phục hồi Windows/Word với hai kiểu layout, Registry view, ACL, file lock, ngắt điện. Ký gói chính thức và nghiệm thu hồi quy trước khi chủ dự án chấp thuận phát hành. Không lấy engine đời cũ thay L37, không dùng L37 hiện tại làm asset OTA.
