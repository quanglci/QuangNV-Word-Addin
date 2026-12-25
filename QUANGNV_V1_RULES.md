# Quy tắc phát triển QuangNV Word V1 — 24/12/2026

Chủ dự án đã nghiệm thu in hai mặt thủ công 2 và 4 bản trên Canon 2900 và chốt R46 AutoBuild46H. Đây là mốc duy nhất tiếp tục phát triển; các bản PrintSpineFix, R46-test6/build22 và các bản ứng viên trước chỉ là lịch sử. Giữ nguyên giao diện và thuật toán in Auto46H.

1. Chỉ thay đổi đúng tính năng/phạm vi chủ dự án yêu cầu; các chức năng khác đã ổn định phải giữ nguyên cả hành vi, giao diện và kết quả.
2. Không tự ý làm lại hoặc quay về nền cũ. Nếu bắt buộc sửa ngoài phạm vi vì phụ thuộc kỹ thuật, phải xin phép chủ dự án trước.
3. Đối chiếu nguồn và kiểm thử hồi quy các chức năng ngoài phạm vi; không tuyên bố nghiệm thu khi chưa có chứng cứ thực tế.
4. Lưu đầy đủ mã nguồn từng phiên bản, bộ cài, kết quả kiểm thử và quy tắc vào kho Google Drive riêng của chủ dự án; cập nhật hồ sơ GitHub. Không ghi đè mốc chốt; không lưu GPT Library và không công khai nguồn hoặc link kho Drive riêng.
5. Bảo toàn in hai mặt: lật/nạp nguyên tập một lần, không đảo tờ; lượt 2 chỉ nhấn tiếp tục in, không xác nhận sau lượt 2; đầu trang ngang về gáy kể cả xen kẽ và mặt sau.
6. Không tự ý thay V2, nhánh R47 hay OTA.

## Phương án sử dụng mô hình bắt buộc — QuangNV 1.0/V1

| Công việc | Chế độ |
|---|---|
| Trao đổi, đề xuất tính năng | Instant |
| Đọc hồ sơ bàn giao | Instant |
| Phân tích lỗi đơn giản | Instant |
| Sửa mã nguồn nhỏ | Instant |
| Sửa thuật toán chuẩn hóa phức tạp | Thinking |
| Sửa chức năng in phức tạp | Thinking |
| Kiểm thử hồi quy, đóng gói bộ cài | Thinking hoặc Codex |

Chủ dự án yêu cầu V1 thực hiện hoàn toàn theo phương án này. Mặc định Instant; nếu công việc cần chế độ khác, thông báo để chủ dự án chuyển mô hình. Đọc phần nguồn liên quan, làm gọn, tránh lặp lại; không đánh đổi kiểm thử, chất lượng hoặc an toàn để tiết kiệm quota. Nền AutoBuild46H đã chốt và quy tắc giữ nguyên chức năng ngoài phạm vi vẫn bắt buộc. Không đổi V2 ở mốc này.

## Quy tắc dựng bộ cài
Một lệnh TAO_EXE.cmd, đủ 93 tệp đầu vào (gồm 8 cặp mẫu Word/Excel tích hợp), không yêu cầu chọn tệp kiểm thử thủ công. Sử dụng bộ mẫu có sẵn trên bản sao tạm, giữ cổng biên dịch Word thật, kiểm thử hồi quy và kiểm tra tài nguyên ngoài phạm vi. Chỉ tạo EXE khi đạt; nếu lỗi, lưu log và ZIP chẩn đoán. Không tự cài đặt hoặc thay đổi tài liệu người dùng.

## Quy tắc giao diện hộp thoại bắt buộc từ 25/12/2026
- Với mọi tính năng mới và cửa sổ được chỉnh sửa giao diện trong V1, thanh tiêu đề thật của cửa sổ chỉ ghi tên hoặc mục đích chính xác của bảng, bằng tiếng Việt đầy đủ dấu. Tuyệt đối không có chữ "QuangNV" trên thanh tiêu đề của hộp thoại tính năng.
- Tuyệt đối không hiển thị chữ "QuangNV" trong thân hộp thoại tính năng: không đặt ở tiêu đề phụ, nhãn, thông báo, cảnh báo, hướng dẫn hoặc nút bấm. Chỉ hiển thị nội dung cần thiết đúng mục đích; không lặp lại tiêu đề cửa sổ. Quy định áp dụng cả thanh tiêu đề và nội dung do phần mềm tạo, không sửa dữ liệu văn bản của người dùng.
- Từ Auto46L6, thông báo tính năng mới ưu tiên `TT_ThongBaoTheoTieuDe` với tiêu đề Unicode chính xác; kiểm tra tiêu đề native thực tế, toàn bộ nội dung hiển thị không mang tên thương hiệu và không có nhãn tiêu đề trùng. Không phát hành nếu vi phạm. 
- Các ví dụ bắt buộc: Xóa màu soát lỗi; Tạo mã QR; Số tiền bằng chữ; Trộn văn bản thông minh; Kết quả trộn văn bản.
- Không tự động sửa các hộp thoại cũ ngoài phạm vi được yêu cầu, không đổi tên sản phẩm/Ribbon/trình cài đặt hoặc thông tin bản quyền. Không thay đổi V2, R47 hay OTA.
