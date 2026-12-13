# QuangNV Word Add-in V1 · 1.0.8 R33 TEST

Cập nhật ngày 13/12/2026. Mốc tiếp theo là R34.

## Mở chat mới

> MỞ V1 — https://github.com/quanglci/QuangNV-Word-Addin/blob/main/QUANGNV_V1_HANDOVER.md — Tiếp tục từ R33-test1 lên R34. Chỉ nâng cấp Soát lỗi bằng AI → Offline cho nhiều loại văn bản. Giữ nguyên các chức năng khác.

## Trạng thái R33

- R33-test1 kế thừa R32-test1. Đã dựng lại bộ cài thử với cùng mã SHA-256. Chưa ký số và chưa xác nhận chạy thực tế trong Word trên Windows. Chưa phát hành OTA.
- Phần Offline dùng quy tắc ngữ cảnh ngắn. Chỉ đánh dấu vị trí nghi lỗi, không tự thay chữ hoặc gọi API. Vàng dành cho lỗi có độ tin cậy cao, xanh nhạt dành cho trường hợp cần xem lại.
- Khôi phục bằng gói nguồn và hồ sơ kỹ thuật R33 trong kho riêng của dự án. Đối chiếu phiên bản và mã băm theo hồ sơ riêng trước khi sửa. Giữ nguyên bản gốc từng mốc.

## Công việc R34

1. Đánh giá trên văn bản mới thuộc nhiều lĩnh vực. Tách tập học, tập chọn ngưỡng và tập kiểm thử. Không viết quy tắc riêng theo từng bài mẫu.
2. Xét từ ở cả hai phía, ranh giới cụm và câu. Kiểm tra tên riêng, thuật ngữ và các câu đúng dễ bị báo nhầm. So sánh số lỗi bắt đúng, bỏ sót và báo nhầm với R33.
3. Kiểm tra tốc độ, định dạng, bảng và hoàn tác trong Word. Giữ nguyên Ribbon, in, chuẩn hóa, ký tự đặc biệt và các chức năng khác. Không thêm nút riêng hoặc mở HTML. Tách biệt V2 và dự án từ điển.
4. Sau mỗi mốc, cập nhật hồ sơ V1 và checkpoint trên GitHub, lưu mã nguồn, kiểm thử và bộ cài trong kho riêng. Ghi rõ phần chưa kiểm thử.

[Checkpoint V1 hiện tại](QUANGNV_V1_CHECKPOINT.json) · [Lịch sử sổ đến R14](https://github.com/quanglci/QuangNV-Word-Addin/blob/af37081ddf1a0f0b9c16555c7b434eb72f9e2fde/QUANGNV_V1_HANDOVER.md) · [Checkpoint lịch sử](https://github.com/quanglci/QuangNV-Word-Addin/blob/af37081ddf1a0f0b9c16555c7b434eb72f9e2fde/QUANGNV_V1_CHECKPOINT.json)
