# QuangNV V1 — 1.0.9 R46 AutoBuild46L25 TEST (26/12/2026)

Bằng chứng Windows từ L24: 94 đầu vào, native in/C# Canon, 13 VBA import + compile, QR/text tools, mail merge Word/PDF PASS; bài kiểm tra bìa đầu tiên báo 4605 (no previous section), không tạo EXE. L24 thất bại, log gốc giữ riêng.

L25 xử lý nguyên nhân có khả năng cao: tạo chữ bìa trước, sau đó tách section tại ranh giới thân bài, làm mới bố cục và chỉ ngắt link header/footer đã kiểm tra. Retry hữu hạn, kiểm tra trước khi xóa bìa và kiểm tra lại nội dung/body page numbering; vẫn hoàn tác khi lỗi. Ghi rõ stage của lỗi Word, bổ sung fixture số trang; chạy cover gate sớm hơn, mọi cổng cũ vẫn bắt buộc. 10 kiểu bìa, ảnh, Ribbon, VBA nghiệp vụ cũ/in/merge/OTA không đổi.

Đối chiếu tĩnh 94/94 đạt; native L25 chưa chạy. Nguồn đầy đủ và hồ sơ lưu Drive riêng, 42711327 byte, SHA-256 `f01c9a1dcd327bb369ce0d82b7bf73004cc698e1ad930163eebd1875d0cdffd4`. Không công khai nguồn/link Drive riêng. Chạy TAO_EXE.cmd, gửi GUI_LAI_R46_Auto46L25.zip hoặc LOI_R46_Auto46L25.zip. V2, R47, OTA, mốc Auto46K không đổi.
