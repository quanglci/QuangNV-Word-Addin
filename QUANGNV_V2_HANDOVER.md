# LCI OFFICE 2.0 — SỔ DỰ ÁN V2 VÀ BÀN GIAO RIÊNG

**Cập nhật 04/12/2026 — TẠM DỪNG THEO CHỈ ĐẠO CHỦ DỰ ÁN.** Không đồng nhất với QuangNV V1. Mọi quyết định thuộc chủ dự án, không tự chủ tiếp tục phát triển.

## Làm tới đâu lưu hồ sơ tới đó · 13/12/2026

Áp dụng cho mọi lượt làm việc được giao của V2. Ngay khi có thay đổi đáng kể hoặc kết quả mới, kể cả khi đang làm dở, lưu mốc ngay. Trước khi kết thúc lượt, rà lại và lưu phần phát sinh. Không chờ nhắc, xin xác nhận riêng hay đợi đến khi có bộ cài.

- Cập nhật sổ bàn giao và checkpoint V2 trên GitHub. Ghi ngày, phiên bản nền, thay đổi, kết quả đã kiểm chứng, phần chưa thử, vướng mắc và bước tiếp theo. Giữ lịch sử từng mốc.
- Khi mã nguồn thay đổi, lưu bản nguồn tích lũy và phần thay đổi vào kho riêng của V2. Lưu kèm kết quả kiểm thử, bộ cài nếu có và SHA-256. Không công khai dữ liệu riêng.
- Đọc lại bản đã lưu để xác minh. Khi báo tiến độ, dẫn liên kết commit và nêu rõ phần còn thiếu nếu lưu chưa thành công. Không tạo bản trùng khi không có tiến triển.

Quy định này chỉ áp dụng cho việc lưu hồ sơ. Giữ nguyên phạm vi công việc, trạng thái tạm dừng và điều kiện phát hành hiện hành.

### Bắt buộc lưu mã nguồn cho 100% phiên bản · 13/12/2026

- Mỗi phiên bản, kể cả TEST, bản vá, biến thể cùng số, bản biên dịch thử và mốc đang dở, phải có định danh riêng và bản nguồn chỉnh sửa được trong kho riêng. Không ghi đè mốc cũ. Nếu dùng lại nguyên nguồn, ghi rõ mã tham chiếu bất biến đã xác minh cho từng bản và lưu riêng mọi dữ liệu, cấu hình thay đổi.
- Lưu đủ mã nguồn tích lũy, dữ liệu cần thiết, phiên bản nền, phụ thuộc, lệnh dựng và SHA-256. Gắn đúng bản nguồn với từng bộ cài. Chỉ có EXE, bản vá hoặc tài liệu là chưa đủ.
- Trước khi giao bản, đọc lại gói đã lưu, kiểm tra tính toàn vẹn và đối chiếu đúng phiên bản. Ghi riêng kết quả khôi phục, dựng lại và chạy thử. Nếu thiếu nguồn hoặc chưa xác minh bản lưu, ghi rõ vướng mắc và chưa giao bản đó.
- Rà soát các bản cũ theo từng định danh. Phân biệt nguồn gốc và nguồn phục dựng. Chỉ xác nhận đủ 100% khi đã đối chiếu đủ danh sách bản và nguồn tương ứng.

## 1. Mở lại V2

```text
MỞ V2 — https://github.com/quanglci/QuangNV-Word-Addin/blob/main/QUANGNV_V2_HANDOVER.md — [yêu cầu]
```

Đọc [checkpoint V2 chính thức](./QUANGNV_CHECKPOINT.json), [hàng đợi V2](./QUANGNV_TASK_QUEUE.md) và hồ sơ lịch sử tương ứng trước khi làm. Không tạo thêm một checkpoint V2 trùng lặp gây lệch mốc. Kho nguồn [LCI_Office_2.0](https://drive.google.com/drive/folders/1SU4dKKXsJhqdBb_5QVaXAj46r0SUVudK); [thư mục bàn giao 04/12](https://drive.google.com/drive/folders/185eaYewZFSSbJKf_oDIZdpO1WdTS4Uc3). V1 xem [sổ riêng](./QUANGNV_V1_HANDOVER.md).

## 2. Mốc nguồn đóng băng

| Vai trò | Tệp nguồn |
|---|---|
| Main V2 tích lũy mới nhất | [LCI_Office_2.0_Main_Readback_SOURCE_REVIEW_ONLY.zip](https://drive.google.com/file/d/107efgC0eNc_Bioj0jrmNhv9eTyeXPNlQ/view), 205 mục hash, 2.309.461 byte |
| Demo 01 Word Core | [LCI_Office_2.0_Demo_PageLayout_SOURCE_REVIEW_ONLY.zip](https://drive.google.com/file/d/1zJtuZb9TBvvFTbQhrslNh1ZnvA4NAfqz/view), 197 mục hash, 2.257.672 byte |
| Kế hoạch nghiệm thu Demo | [LCI_Office_2.0_Demo01_AcceptancePlan_20261203.zip](https://drive.google.com/file/d/1HTIjz4eu6xSiRozSQx2WLTyrp_4BBZfB/view), 118 ca (27 SMOKE + 91 CORE), chưa chạy |
| V2 lịch sử M003E tham chiếu | LCI_Office_2.0_M003E_IntegratedValidation_Source.zip, Drive 1MN9cWCy0WhKBDveA7yae6vD1jXoxUpMz, không phải nguồn Main/Demo đang hoạt động |
| Đối chiếu parity | LCI_Office_2.0_V1_Parity_Batch_Review_20261203.zip, Drive 1ZvV74Dz2dwDKrLVvy0gXFUZ8Xt68mAeg |
| Hồ sơ đánh giá sự cố | Drive 1yi_0ch-IxeYh6RtC5xpsJqXHUIBQ--9C; báo cáo hành vi 1-Tp4UVfezSd4UUVX5E5G4FPmq0-TMTaM; giữ riêng tư |

Main SHA-256 `fde747153a17008253d999f7dae9ea35c822f168067514703857038c426329ac`; Demo SHA-256 `23ca6bbccff73f796ff72316ea9a13f36dc5000b442e41ecd108146553919016`; Plan SHA-256 `234f266adee47e61fc0c29b2258ac1ac2fcfc5474d20cf6930ced369828a4f4a`. Đã đối chiếu metadata Drive ba tệp với checkpoint ngày 04/12, khớp kích thước/hash, quyền chỉ chủ sở hữu. Không mở chạy lại gói cũ, không sửa tệp nguồn.

## 3. Tiến độ thực tế

- Main: bổ sung logic kiểm kê/readback và hồi phục độc lập, 10 nhóm Go/543 nút subtest PASS được ghi nhận; không có nghiệm thu Windows/Word hoặc triển khai.
- Demo: 38 mẫu, Ribbon và các công cụ Word core, chuẩn hóa, Undo và tiện ích phân trang ở cấp nguồn; đóng băng để thử x64 khi đủ điều kiện. 15 đầu vào Word đã được liên kết với kế hoạch nghiệm thu. 118/118 ca chưa chạy.
- Lịch sử M003E: log từng phần cho thấy build C# core + 15 suite + adapter/batch; không suy ra chạy test thành công. Word 0/80, adapter 0/12, 224 hồi quy V1 NOT_RUN.
- Chủ dự án báo gỡ V2 thành công trên máy gốc ngày 04/12; công cụ gỡ đăng ký VSTO R1 lưu Drive 1B-v5Yxb5tsOBdfUlJe8VoJM8XhMkGI9A, 6.832 byte, SHA-256 b0a7d50fc6fba6bcc725c020845352269482b52d0ef799d196eaac1936934c5f. Chưa có log gỡ đọc lại; không khẳng định xóa sạch tệp hoặc toàn bộ môi trường.
- V1 FIX11 R1 là bản TEST riêng, đã đóng gói đủ 38/38; không tự chuyển nguồn, binary, yêu cầu hoặc trạng thái phát hành sang V2. Chỉ đối chiếu bản vá mới khi chủ dự án yêu cầu; không thay đổi mốc Demo/Main.

## 4. Quy tắc chức năng và công việc còn lại

Giữ đầy đủ chức năng V1 mới nhất được chủ dự án duyệt, 38 mẫu (20 Hành chính, 18 Đảng), Ribbon Home và Thể thức, quy tắc A01–A21 và bản vá tích lũy, đơn vị/tùy chọn/chuyển cấu hình, AI/từ điển, chỉ dấu, tiện ích, Universal/OTA/rollback. Các khác biệt V2 được duyệt phải giữ riêng (chữ ký Đảng 7 đoạn Single 13pt, không áp vào V1). Không rút gọn tính năng cuối để ra bản thử nhanh. Các thiếu hụt Demo (xóa đơn vị, AI, chuyển cấu hình, helper, cài đặt, OTA/x86) vẫn là backlog V2 Main.

Trạng thái tạm dừng vì sự cố Kaspersky PDM:Trojan.Win32.Generic chưa có kết luận độc lập; lưu hồ sơ gốc, không chạy lại chuỗi bị cảnh báo. Khi chủ dự án chỉ đạo tiếp tục, dùng đúng mốc đóng băng và đánh giá áp dụng cho ứng viên, môi trường Word cô lập; kế hoạch Demo 27 SMOKE rồi 91 CORE, sau đó đối chiếu với Main và hoàn thiện đủ parity, x86/x64, installer/rollback, ký số. Không xem kết quả mô hình/Go là nghiệm thu Word. Giữ 224 ca gốc và kế hoạch hiện hữu, không tạo ca trùng. Chưa có bộ cài V2 Universal chính thức, chưa bật OTA V2.

## 5. Quyền điều hành và lưu mốc

**QUY ĐỊNH BẮT BUỘC: TỰ ĐỘNG LƯU HỒ SƠ BÀN GIAO (06/12/2026)**

Chỉ đạo bổ sung 06/12/2026: tự động lưu hồ sơ bàn giao trong quá trình thực hiện công việc được giao, ngay sau mỗi mốc có kết quả hoặc thay đổi đáng kể và trước khi kết thúc lượt làm việc, kể cả công việc chưa hoàn tất. Không chờ chủ dự án nhắc hoặc xác nhận riêng việc lưu. Lưu đúng kho riêng của dự án: mã nguồn tích lũy mới nhất nếu thay đổi, bản vá/diff, SHA-256, phiên bản, tệp/đường dẫn, bằng chứng kiểm thử thực tế, trạng thái đã làm/chưa làm, lỗi/vướng mắc, bước tiếp theo và đầu vào cần thiết. Giữ các mốc cũ, cập nhật đồng bộ sổ bàn giao và checkpoint đúng dự án, kiểm tra xung đột và xác minh lại kết quả lưu; chỉ lưu metadata/con trỏ không nhạy cảm trên GitHub, mã nguồn nghiệp vụ và bằng chứng riêng tư trong kho Drive riêng. Không báo đã lưu nếu chưa xác minh; nếu thiếu quyền hoặc công cụ, nêu rõ phần chưa lưu. Không tạo mốc giả hoặc sao lưu lặp khi không có tiến triển. Quyền tự động này chỉ dành cho lưu hồ sơ công việc được giao trong phiên đang thực hiện, không phải quyền tự động phát triển, chạy nền, bật lịch tự động, chuyển bản vá giữa V1/V2, vượt kiểm soát bảo mật, thay đổi OTA, phát hành hay sửa ngoài phạm vi chủ dự án giao. Giữ mọi trạng thái tạm dừng và điều kiện bảo mật/phát hành hiện hữu.


Ngày 04/12 chủ dự án thu hồi quyền tự chủ của cả V1/V2; các quyền tự động trước đó chỉ là lịch sử, không còn hiệu lực. V2 giữ nguyên tạm dừng, lịch tự động trước đây đã tạm dừng ngày 03/12; không bật lại. Không tự ý chỉnh nguồn/queue/OTA hoặc phát hành, chỉ theo chỉ đạo cụ thể. Khi giao công cụ, hướng dẫn trực tiếp trong chat từng thao tác và file kết quả, không bắt đọc TXT. Lưu mốc tích lũy đúng dự án, kèm hash, diff, bằng chứng thật và trạng thái còn thiếu; không làm lại các phần đạt nếu không có lý do.

OTA V1 26.11.25.2 vẫn giữ nguyên, không thay đổi trong bàn giao. Lịch sử đầy đủ lưu [QUANGNV_PROJECT_STATE.md](./QUANGNV_PROJECT_STATE.md), checkpoint chính và hàng đợi. Không công khai mã nguồn nghiệp vụ, khóa, tài liệu người dùng. Chỉ lưu con trỏ và metadata ở GitHub.
