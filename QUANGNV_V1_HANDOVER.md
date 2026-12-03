# QUANGNV V1 — HỒ SƠ TIẾP TỤC RIÊNG

**Ngày lập: 03/12/2026.** Đây là điểm vào riêng của QuangNV Word Add-in V1, không phải LCI Office 2.0/V2. Không sửa V2 khi chủ dự án gọi lệnh V1.

## Lệnh gọi nhanh (dùng cả cuộc chat mới)

```text
MỞ V1 — https://github.com/quanglci/QuangNV-Word-Addin/blob/main/QUANGNV_V1_HANDOVER.md — [yêu cầu cần sửa]
```

Đọc tệp này và [QUANGNV_V1_CHECKPOINT.json](./QUANGNV_V1_CHECKPOINT.json) phiên bản mới nhất trước khi sửa. Dùng các connector được chủ dự án cấp quyền. Nếu không truy cập được nguồn chính xác, báo thiếu quyền hoặc thiếu tệp; không tự đoán, không dùng V2 hoặc snapshot cũ thay thế.

## 1. Bản nền đúng và nguồn cần lấy

- **V1 phát triển:** QuangNV 1.0.1 RC2 FIX10 R2 (mốc mới nhất được ghi nhận trong hồ sơ), chưa có xác nhận bản V1 cục bộ mới hơn. **V1 OTA đã công bố:** 26.11.25.2; đây là mốc phát hành riêng, không đồng nhất với ứng viên FIX10 R2.
- Mã VBA: 603 thủ tục trong Module1.bas; SHA-256 `6773322888c8b9ac9c0779bf115d17f07cb3cccb15c31511437e6c345fe0b83d`. Khi cần chỉnh VBA, dùng đúng nguồn editable, không chỉnh trực tiếp DLL/EXE hoặc bản đang cài. Nếu chủ dự án có bản V1 mới hơn, xác minh nguồn và dòng kế thừa trước khi đổi mốc.
- Bản nguồn V1 riêng tiếp theo sẽ được lưu mới trong kho Drive riêng. Không ghi đè bản nền, không lấy bản V2 làm nguồn V1. Con trỏ bản tích lũy mới nhất là `latest_v1_working_source` trong checkpoint V1 (hiện chưa có bản sửa riêng).

| Tài liệu | Tên chính xác / vai trò |
|---|---|
| Frozen V1 reference, despite filename suffix ChotMoc_V2; not V2 source or runnable installer. | `QuangNV_V1_FIX10_R2_ChotMoc_V2.zip` |
| Latest recorded editable V1 VBA base; 603 procedures and all original FIX10 R2 changes; not an authorization to run historical build scripts. | `QuangNV_1.0.1_RC2_TT_FIX10_R2_DEV_BUILD.zip` |
| V1 source and component records; not a complete integrated build tree. | `QuangNV_V1_FIX10_R2_BoNguon_BanGiao.zip` |
| Historical setup source/manifest/verification record, missing required binary payloads. | `QuangNV_FIX10_R2_FullSetup_Source_Record.zip` |
| Source-only provenance, 38 historical targets, 22 recovered source/data targets, 16 absent binary outputs, original 224-case regression ledger. | `QuangNV_Stable_Consolidated_Source_Review_20261203.zip` |

ID Drive, SHA-256 và kích thước đã ghi đầy đủ trong checkpoint V1. Đã đối chiếu metadata riêng tư của cả năm tệp. Không công khai mã nguồn; không tải lại tệp bị chặn bằng đường vòng. Hồ sơ gốc tham chiếu bất biến tại [QUANGNV_PROJECT_STATE.md (mốc lập bàn giao)](https://github.com/quanglci/QuangNV-Word-Addin/blob/ce3f22b4518ef7fac51fb78bde4587273c2ff96c/QUANGNV_PROJECT_STATE.md), tìm các mục TT-FIX10-R2, V1 FREEZE / V2 FUNCTIONAL PARITY BASELINE, CLEANUP 0.4. Không lấy các yêu cầu riêng của V2 trong lịch sử làm thay đổi V1 mặc định.

## 2. Yêu cầu phải bảo toàn

- 38 mẫu (20 hành chính, 18 Đảng), giao diện Home và Thể thức Văn bản đã duyệt; nguyên tắc A01–A21, Fix V7, KG/TITLE/PAGE/SECTION/UNICODE, FIX08–FIX10 R2 và các bản sửa tích lũy của V1. Không tự giảm cỡ chữ 14pt của tên cơ quan để vừa dòng; giữ quy tắc bố trí riêng từng loại.
- Đường kẻ thể thức đúng vai trò, nét đơn đen 0,5pt, không bóng/hiệu ứng; tạo mới hoặc thay mới theo FIX10 R2; giữ dấu sao và năm gạch Đảng; không thêm đường dưới trích yếu công văn. Bảo toàn dữ liệu, trường, bảng, sơ đồ, đường viền có ý nghĩa. Chữ ký hành chính bảy đoạn trống Exactly 13pt theo hồ sơ V1; giữ quy tắc Đảng của V1. Không tự đưa yêu cầu bảy đoạn Single 13pt của V2 vào V1.
- Giữ cụm tiêu đề/ghi chú và biểu kèm theo đúng phân trang, Nơi nhận và chữ ký; không tạo trang trắng thừa hoặc làm mất nội dung.
- Đầy đủ quản lý đơn vị, tùy chọn và chuyển cấu hình; các tiện ích Word; AI, từ điển, cấu hình, chế độ soát/sửa, tiến độ và bảng kết quả. Không thay UI hay loại bỏ tính năng để tiết kiệm thời gian.
- Universal Windows/Office x86/x64, cập nhật OTA tích lũy có đồng ý, xác minh chữ ký/SHA-256, sao lưu và phục hồi; không cưỡng bức đóng Word, không xóa dữ liệu hoặc add-in khác. Chỉ một bộ cài Universal sau nghiệm thu.

## 3. Quy trình sửa riêng V1

1. Đọc checkpoint V1 mới nhất, chọn đúng bản nguồn tích lũy hoặc FIX10 R2 đã chốt; nếu có mốc V1 mới hơn, xác minh trước. Đọc đúng yêu cầu và các bản sửa liên quan, không dựng lại toàn bộ.
2. Sửa theo yêu cầu trên bản sao nguồn V1 riêng, ưu tiên một nhóm thay đổi thực chất; không tự chuyển sang V2. Bảo toàn toàn bộ chức năng không liên quan. Ghi rõ diff, tệp thay đổi, kết quả và giới hạn.
3. Chỉ thực hiện phân tích/kiểm tra an toàn phù hợp trong thời gian còn HOLD. Không chạy chuỗi bị cảnh báo, không phục hồi mẫu bị chặn, không tắt hoặc né antivirus. Thẩm định độc lập đúng phạm vi và môi trường Word cô lập được phép là điều kiện trước build/run liên quan. Không giả lập kết quả Windows.
4. Giữ 224 ca hồi quy gốc, bổ sung ca lỗi cụ thể; chỉ đánh PASS khi có bằng chứng phù hợp. Đối chiếu Word x86/x64, dữ liệu, UI, cài đặt, nâng cấp và rollback trước phát hành. Hiện 224 ca chưa nghiệm thu Word; bộ nguồn đối chiếu thiếu 16 đầu ra binary và không phải bộ cài chạy được.
5. Lưu nguồn tích lũy riêng tư và manifest SHA-256, kiểm tra upload, cập nhật **QUANGNV_V1_CHECKPOINT.json** và hồ sơ này. Kiểm tra xung đột trước khi ghi. Không đưa mã nguồn nghiệp vụ, tệp văn bản, API key, token hoặc khóa ký riêng lên GitHub công khai.
6. Giữ OTA 26.11.25.2; không sửa feed, bộ cài đã phát hành, hay V2. Chỉ công bố V1 mới khi có đủ thẩm định, kiểm thử thực tế, ký và chủ dự án chấp thuận. Nếu thay đổi V1 cần chuyển sang V2, lập danh sách riêng và chỉ chuyển khi được yêu cầu.

## 4. Trạng thái bàn giao

- Nền V1 FIX10 R2 và các gói tham chiếu đã kiểm tra metadata. Không phát sinh sửa mã, build, chạy Word hay phát hành ở mốc tạo hồ sơ này.
- SECURITY_HOLD / RELEASE_HOLD còn hiệu lực với các thành phần liên quan; không suy luận V1 an toàn hoặc V2 đã được giải tỏa từ lịch sử.
- V2/Demo và lịch tự động V2 không thay đổi. Lệnh MỞ V1 chỉ chuyển phạm vi cuộc làm việc sang V1; không tự bật tác vụ tự động hoặc giải tỏa HOLD.
- Lần sau: thực hiện yêu cầu sửa V1 cụ thể từ đúng nguồn, lưu một phiên bản tích lũy riêng, không cập nhật checkpoint V2.
