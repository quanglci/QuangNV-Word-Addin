# QUANGNV V1 — SỔ DỰ ÁN VÀ BÀN GIAO RIÊNG

**Cập nhật 04/12/2026 — 1.0.1 FIX11 R1 Full Setup TEST.** Chủ dự án trực tiếp quyết định mọi công việc. Đây là nhánh V1, không phải LCI Office 2.0/V2.

## 1. Mở lại dự án

```text
MỞ V1 — https://github.com/quanglci/QuangNV-Word-Addin/blob/main/QUANGNV_V1_HANDOVER.md — [yêu cầu]
```

Đọc [checkpoint V1 mới nhất](./QUANGNV_V1_CHECKPOINT.json) trước khi làm. Kho riêng [QuangNV_V1](https://drive.google.com/drive/folders/1qV0dGTTwmmBcoSAJsvrAMTqvzdLb7TLS). Không dùng checkpoint/nguồn V2 để sửa V1, không trộn nhánh. V2 có [sổ bàn giao riêng](./QUANGNV_V2_HANDOVER.md).

## 2. Mốc đã chốt

| Mốc | Trạng thái |
|---|---|
| 03/12 — FIX10 R2 | Nền V1 bất biến; các gói nguồn và lịch sử được lưu theo checkpoint. |
| 04/12 — FIX11 R1 | Bản vá 5 nhóm lỗi: chữ trắng mẫu văn bản; chèn mẫu vào Word hiện tại nếu tài liệu trống phù hợp; hiển thị hộp thoại; Ctrl+Z chỉ dấu cả Hành chính/Đảng; tối ưu tạo mẫu, khoảng trắng, soát offline, chuẩn hóa. Mức sửa nguồn, chưa khẳng định nghiệm thu. |
| 04/12 — Nguồn và nền | 605 thủ tục (593 cũ giữ nguyên, 10 sửa, 2 thêm), 38 mẫu và 2 Ribbon giữ nguyên. 11/11 tệp VBA/Ribbon kiểm tra đạt. DOTM nền của chủ dự án trùng SHA-256 FIX10 R2. |
| 04/12 — Windows readback | 27/27 hash đầu vào, 11/11 hash/kích thước đầu ra đạt; 10 đầu ra C# có exit 0 theo log; lệnh Compile VBA được báo đã thực hiện, chưa kiểm chứng runtime độc lập. |
| 04/12 — DOTM tích hợp | Thay đúng word/vbaProject.bin, 40/41 part giữ nguyên, 6/6 module/form đọc lại khớp sau chuẩn hóa, 12 luồng form không đổi. |
| 04/12 — Full Setup TEST | Đã đóng gói 38/38 thành phần, kiểm lại byte nhúng và hash EXE, lưu riêng tư. Go test/vet/build ghi nhận PASS; chưa nghiệm thu Windows/Word. |

## 3. Tệp mốc chính — giữ nguyên các bản cũ

| Tệp | Định danh lưu trữ Drive |
|---|---|
| Nguồn FIX11 R1 overlay | 1bgaF0IdzZzRrXmXHK_ZY_sLuPA4njw18 |
| [Hồ sơ nguồn Full Setup tích lũy](https://drive.google.com/file/d/1MWP--W1scIo2PvOhFzoxQT_3_5OBwr1U/view) | 1MWP--W1scIo2PvOhFzoxQT_3_5OBwr1U |
| [ZIP Windows readback](https://drive.google.com/file/d/1iKuzUgj3xTaoNdkhFkhmmmiQH90kB9j4/view) | 1iKuzUgj3xTaoNdkhFkhmmmiQH90kB9j4 |
| DOTM nền FIX10 R2 | 1XUd7szEuUJrXeRjsJ3AmS4wYyta8eG6E |
| DOTM tích hợp FIX11 R1 | 1ygIAPszlKl7feY2rf_twsuUmIuk2Xqgl |
| Full Setup Universal TEST | 1fBoRLlvK3Yz3jvJ7IB9NuwepeGBy5E_7 |
| [Báo cáo Full Setup](https://drive.google.com/file/d/1B_TwTMdqUsmvaiOq0g7JiblmicqdE2ZH/view) | 1B_TwTMdqUsmvaiOq0g7JiblmicqdE2ZH |
| [Báo cáo readback](https://drive.google.com/file/d/168RvBsFosdMGDQt-1t1eOZ-DXhx1ylLG/view) | 168RvBsFosdMGDQt-1t1eOZ-DXhx1ylLG |

EXE 35.102.720 byte; SHA-256 `034bb150a4a622677d4a3f6fdfa9aae5c29305bef43702acbc85a32c408cd226`. Chỉ là bản TEST chưa ký, chưa nghiệm thu x86/x64, không khẳng định cài được mọi máy. Hồ sơ nguồn ZIP 140 mục SHA-256, có đúng nguồn VBA/C#/Go, manifest và log, dữ liệu; đầu ra nhị phân lưu riêng. Dùng các tệp và bố mẹ chính xác tại checkpoint, không coi archive nguồn là bộ cài tự chạy. 7/7 tệp mới lưu đã đối chiếu hash/kích thước và quyền riêng tư. Không tải lại mẫu bị chặn qua đường vòng. Mọi chi tiết hash, ID và trạng thái ở checkpoint.

## 4. Quy tắc giữ chức năng

- 38 mẫu (20 hành chính, 18 Đảng), Home và Thể thức Văn bản, A01–A21, Fix V7, KG/TITLE/PAGE/SECTION/UNICODE, FIX08–FIX10 R2 và FIX11 R1. Không bỏ chức năng hoặc làm lại toàn bộ.
- Đường kẻ nét đơn đen 0,5pt không bóng/hiệu ứng; giữ đúng vai trò, dấu sao và năm gạch Đảng; không thêm đường dưới trích yếu công văn. Không tự giảm cỡ tên cơ quan 14pt. Chữ ký hành chính bảy đoạn Exactly 13pt; không áp yêu cầu Single 13pt của V2. Giữ bố cục, biểu, Nơi nhận/chữ ký, nội dung, trường, bảng và dữ liệu.
- Đầy đủ quản lý đơn vị, tùy chọn, chuyển cấu hình, tiện ích Word, AI và từ điển, chế độ soát/sửa, tiến độ/kết quả, Universal setup, OTA, rollback/gỡ; giữ UI đã duyệt.
- V1 OTA đã công bố 26.11.25.2 là mốc riêng, không đồng nhất FIX11 R1. Không sửa feed hoặc V2 mặc định.

## 5. Tiếp tục theo chỉ đạo chủ dự án

Chủ dự án đã thu hồi quyền tự chủ ngày 04/12. Chỉ thực hiện nhiệm vụ được giao. Mỗi lần bàn giao: ghi rõ phiên bản, tệp/đường dẫn, thao tác trực tiếp trong chat, kết quả cần gửi; không bắt đọc TXT. Không lặp kiểm tra đầu vào/biên dịch đã đạt nếu không có lý do cụ thể. Sửa đúng bản tích lũy, lưu nguồn/diff/hash và sổ sau mỗi mốc được yêu cầu.

**Việc còn lại:** Chờ chỉ đạo hoặc phản hồi thử nghiệm của chủ dự án. Chưa có bằng chứng cài FIX11 R1 trên máy gốc; 289 ca Word (224 cũ + 65 mới) NOT_RUN, cài/upgrade/rollback x86/x64, hiệu năng, AV EXE cuối và ký số chưa nghiệm thu. Lịch sử cảnh báo V1/V2 được tách riêng, chưa có kết luận độc lập. Build đã thực hiện, không đồng nghĩa giải tỏa các điều kiện bảo mật/phát hành. Giữ bản TEST và chứng cứ; không chạy chuỗi bị cảnh báo, không vượt bảo vệ, không phát hành OTA. Không tự động phát triển.

## 6. Lịch sử tham chiếu

[Hồ sơ V1 gốc trước mốc FIX11 R1](https://github.com/quanglci/QuangNV-Word-Addin/blob/b2284e0e5db1c19495ffe8612f1738ac362f135d/QUANGNV_V1_HANDOVER.md), [lịch sử dự án đóng băng](https://github.com/quanglci/QuangNV-Word-Addin/blob/ce3f22b4518ef7fac51fb78bde4587273c2ff96c/QUANGNV_PROJECT_STATE.md). Các gói nền và hash cũ giữ tại checkpoint; không ghi đè.
