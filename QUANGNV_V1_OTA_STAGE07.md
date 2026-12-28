# OTA V1 — Stage07 TEST — 28/12/2026

**SOURCE_RECOVERED_STATIC_REVIEW_PASS / RELEASE HOLD**. Nền phát hành 1.0.9 R46 L37 và tất cả 491 tệp không thay đổi. Không thay V2/R47, legacy OTA, link EXE/PDF, cẩm nang; không GPT Library.

## Khôi phục
- Chủ dự án gửi FullSetup 1.0.8 Compact ZIP, SHA-256 `53cf5bc8255ff7bccca84867454980df2de3248c2d53d96fc598c871a57db2cf`. CRC PASS, manifest 144/144 SHA khớp, verification khớp byte hồ sơ lịch sử. Không thực thi binary.
- 38/38 mục engine khớp tên L37, 33 hash giống, 5 khác do nâng cấp (Home DLL, vi_admin_curated, vi_phrase_index, vi_rules, DOTM); không hạ các payload L37 về 1.0.8. PE .text của L37 trùng Accepted.exe parent; 13 ký hiệu hàm corroborate lineage. Chưa tái build lịch sử nên chưa chứng minh toàn bộ source-to-binary engine.
- Đã lưu 127 mục nguồn/evidence nguyên byte và 88 mục từ ZIP lồng (source/evidence; loại trừ PE/DOTM/containers có binary theo inventory). Kho mới source-only `QuangNV_OTA_V1_STAGE07_L37_Source_Recovery.zip`, 3.259.062 byte, SHA-256 `f62379bfba0c8102aeaf63e3143e67950fdc215845aac4f498ce9312551fa242`, Google Drive riêng owner-only đã kiểm tra hash. Stage06 archive (toàn bộ Stage01–06 và L37) giữ nguyên SHA `e961f492494a3d4f7247e193c4e3bcb02e5ac119f168fad9d5184a7d86093c81`.

## Kiểm thử và phạm vi
- Static source/PE/manifest review PASS. 55 target L37 (38 engine +16 template +1 uninstaller); 6 Registry root engine + ARP, 2 receipt, owner marker, backup pointer, directory/temp/audit. Layout tồn tại chỉ đọc/kiểm; không upgrade đổi ổ. Logical Center map release 1.0.8 đúng một physical slot. Native alias/ACL/junction/race vẫn chưa xác minh.
- Planner TEST 16/16 PASS: khóa fingerprint baseline L37, chỉ dự kiến đổi Center/Launcher/Uninstaller ở ứng viên OTA-only đầu tiên; chặn thay 52 thành phần ngoài OTA, drift, sai target, layout/version chưa review. Không thực thi hoặc cấp quyền update. Stage06 Windows owner log 13/13 trước đó (fixture, không phải integrated Word).
- Bước tiếp: native authenticated handoff + durable journal theo actual mutation, candidate biệt lập, kiểm hash non-OTA, kiểm native Windows/Word/recovery, chủ dự án duyệt. Chưa tích hợp/biên dịch/đóng gói sản phẩm hay nghiệm thu. Không bật feed V1. 
