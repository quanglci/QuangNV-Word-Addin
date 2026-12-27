# V1 1.0.9 R46 AutoBuild46L30 TEST — 27/12/2026

- Parent Auto46L29 TEST (SHA-256 `24c8825110e03350508e9e119be3f5056f340f10c568154fb79053e7c5e3453e`); Windows L29 chưa có nghiệm thu, mốc dự phòng Auto46K.
- Thêm nhóm Hỗ trợ người dùng ở cuối tab Thể thức Văn bản: Góp ý (email có xác nhận), Cẩm nang sử dụng, Tải phần mềm, Điều khoản sử dụng (ngoại tuyến). Hai Ribbon XML chỉ thêm nhóm, giữ nhóm cũ.
- Điều khoản 1.0 hiển thị trước khởi tạo wizard; không chấp thuận hoặc đóng hộp thoại thì thoát. Gate thứ hai ngay đầu InstallAt. Tác giả và thông tin liên hệ được đưa vào nội dung; dự thảo cần rà soát trước phát hành.
- 96/96 đầu vào kiểm tra tĩnh đạt; 87/94 đầu vào trước giữ nguyên byte; toàn bộ module VBA cũ, 8 cặp mẫu tích hợp, Home/in/chuẩn hóa/QR/trộn/bìa giữ nguyên; 7 kiểm tra tham chiếu (Canon, tiền, catalog, GTTL, QR, merge, watchdog L30) PASS. Bổ sung hai cổng native bắt buộc; không bỏ cổng cũ.
- Mã nguồn đầy đủ `QuangNV_L30_TEST.zip` đã lưu kho Drive riêng, đối chiếu SHA-256 từ Drive: `c51b96a7b61a36f3d4b746d9b34f55fa142c62ff3fe991441cdd9d28734743e2`. Không công khai đường dẫn kho mã nguồn.
- Cẩm nang 20 trang, 18 chương, Word/PDF lưu kho riêng, SHA khớp. Thư mục phát hành đã tạo riêng; phân phối cẩm nang ra ngoài đang chờ phê duyệt rõ ràng về đối tượng truy cập; không đưa TEST, mã nguồn hoặc log vào thư mục phát hành. Link tải chính thức chưa có EXE nghiệm thu.
- Windows native, UI trực tiếp, cài/gỡ và EXE L30: PENDING. Giải nén mới, đóng Word/Excel/VBE, chạy TAO_EXE.cmd; gửi GUI_LAI_R46_Auto46L30.zip hoặc LOI_R46_Auto46L30.zip. Kiểm tra từ chối/X/Esc không thay đổi bản cũ, đồng ý mới cài, 4 nút, hồi quy bìa/QR/in/trộn, cài/gỡ.
- Không thay V2, R47, OTA; không lưu GPT Library.
