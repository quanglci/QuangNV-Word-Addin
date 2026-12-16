# QuangNV Word Add-in V1 — R46-PrintSpineFix ĐÃ CHỐT

**Mốc duy nhất phát triển tiếp: R46-PrintSpineFix, ngày 16/12/2026.** Chủ dự án đã nghiệm thu in và chốt bản này. Kiểm thử biên dịch Windows 32/64 bit đạt; bộ cài đã được xác minh. Chuẩn hóa kế thừa R46-test6/build22, không thay các chức năng khác.

[Quy tắc bắt buộc](QUANGNV_V1_RULES.md) · [Checkpoint hiện hành](QUANGNV_V1_CHECKPOINT.json)

## Bắt đầu phiên làm việc mới
- Khôi phục đúng bản đã chốt từ kho Google Drive riêng của chủ dự án. Tên gói nguồn: QuangNV_R46_PrintSpineFix_ACCEPTED_Source.zip. Tên bộ cài đã chốt: QuangNV_Setup_1.0.8_R46_PrintSpineFix_TEST.exe. Không coi tên TEST là chưa nghiệm thu: chủ dự án đã chốt chức năng in.
- Không thay đổi bất kỳ chức năng nào ngoài phạm vi được chủ dự án yêu cầu. Kiểm tra hồi quy và lưu hồ sơ theo phiên bản trước khi bàn giao. Chỉ xin phép khi cần đổi ngoài phạm vi.
- In hai mặt đã chốt: một lần lật/nạp nguyên tập, không đảo tờ, không hỏi thông tin lượt 2; đầu trang ngang nằm về gáy.
- Giữ nguyên V2/R47/OTA. Chưa có xác nhận kiểm chuẩn hóa lặp lại riêng trên PrintSpineFix, nhưng các tài nguyên chuẩn hóa đã giữ nguyên khi đóng gói.

## Lịch sử trước mốc chốt
Hồ sơ trước đây được bảo toàn nguyên vẹn tại revision lịch sử; thông tin mốc cũ là tham chiếu, không phải nền hiện hành.
- [Hồ sơ bàn giao lịch sử](https://github.com/quanglci/QuangNV-Word-Addin/blob/a9eefd190826f42db61a71c92877f552d1def31f/QUANGNV_V1_HANDOVER.md)
- [Checkpoint lịch sử](https://github.com/quanglci/QuangNV-Word-Addin/blob/a9eefd190826f42db61a71c92877f552d1def31f/QUANGNV_V1_CHECKPOINT.json)
- [Sổ phiên bản lịch sử](https://github.com/quanglci/QuangNV-Word-Addin/blob/a9eefd190826f42db61a71c92877f552d1def31f/QUANGNV_V1_HISTORY.md)
- [Bảng bộ cài lịch sử](https://github.com/quanglci/QuangNV-Word-Addin/blob/a9eefd190826f42db61a71c92877f552d1def31f/QUANGNV_V1_BUILDS.json)

Chi tiết nguồn và mã băm bản chốt được lưu trong kho riêng thay vì công khai liên kết lưu trữ.

## Công việc tiếp theo — R46-FormInsert (16/12/2026)
- Đã thêm mã nguồn TEST cho hai lệnh Quốc hiệu, Tiêu ngữ và Nơi nhận (Hành chính/Đảng), trong nhóm Tiện ích văn bản. Dùng quy tắc định dạng hiện có; không gọi chuẩn hóa toàn văn bản.
- Gói nguồn và bộ dựng đầy đủ: `QuangNV_R46_FormInsert_Tao_EXE_TEST.zip`, lưu tại kho Drive riêng của chủ dự án; đối chiếu bộ nguồn, giao diện cũ, nguồn in và từ điển đã đạt kiểm tra tĩnh.
- Chưa biên dịch VBA trên Word, chưa sinh EXE, chưa nghiệm thu; giữ nguyên mốc R46-PrintSpineFix. Bước tiếp: chạy `TAO_R46_FormInsert.cmd`, gửi ZIP kết quả, kiểm thử trực tiếp và hồi quy. Bố cục phức tạp hoặc thiếu căn cứ nhận diện cần kiểm tra thay vì chèn sai.
