# OTA V1 — giai đoạn 01 / 28-12-2026

Nền bất biến: QuangNV Word Add-in 1.0.9 R46 L37 (chủ dự án đã cho phát hành).
- Nguồn L37 SHA-256 7dd5266b930872f5266f87da16e163287df246018c33c05ab21fcf06ba469bd6; CRC ZIP và 99 đầu vào kiểm tra lại PASS, 491 mục ZIP.
- EXE đã phát hành SHA-256 ddf0db63a95587de7dab2c5dc442b56cc536629221ea80d4b2f2ed41176b0fdd; kiểm lại 38/38 resource manifest, 36 nguyên byte, 16 mẫu tích hợp PASS.
- Center nhúng SHA-256 be98b8dd70b99495c888d9127b5668e14e1910e10749c7525529bc9d6c4ef398; launcher 713e40a3a2a7cf99811e463f85ff18a501decc98f6b338087a72ef0569e61196.
- Endpoint thật nhúng trong Center: ota-baseline-v1/latest.json trên main; kiểm tra API GitHub 404. Kênh cũ ota-universal/latest.json schema 1 giữ nguyên, blob 5a8c72029afdcd66431e71277b68986bb303ab2e.
- Khôi phục nguồn OTA lịch sử nguyên gói SHA-256 b176e61a18f19d27c4868a0b8c37ed0a326774239026f335ede5ed6ab0f9b286; đúng kênh và public key hiện diện nguyên văn trong binary Center L37. Không khẳng định source lịch sử tạo đúng binary hiện tại. Không thay thế updater L37 bằng binary cũ.

## Sản phẩm giai đoạn 01
- Feed schema 2, channel quangnv-baseline-v1, enabled=false, version=1.0.9, URL/hash/chữ ký trống (chưa phát hành OTA). Không có cách tự tải/cài từ feed này.
- Gate offline kiểm schema/kênh/URL/phiên bản tăng/hash/chữ ký RSA PKCS#1 v1.5 SHA-256 bằng public key hiện có. 14 unit test PASS với khóa giả lập; khóa riêng thực không yêu cầu gửi cho trợ lý; gate không cho kích hoạt production tại giai đoạn 01.
- KIEM_TRA_OTA_V1.ps1 thu receipt phiên bản, hash launcher/Center, DOTM, Control Panel, vị trí mặc định/tùy chọn; chỉ đọc, không lấy khóa AI, không sửa Word. Chưa chạy Windows; kiểm trên máy thử sau khi đóng Word.
- Lưu nguồn đầy đủ L37 bất biến, nguồn tham chiếu lịch sử và tất cả tệp phát triển mới trên Drive riêng. Không đưa mã nguồn vào GitHub công khai.

## Chặn phát hành OTA thực tế (giữ nguyên L37)
1. Manifest engine L37 còn ghi version 1.0.8; DOTM/Control Panel hiển thị 1.0.9 R46, assembly 1.0.9.37. Receipt cài thật cần đọc lại; parser cũ chỉ nhận 3 thành phần số, không phân biệt build L35/L37.
2. Wrapper ControlPanelSetup.Main không nhận --ota-install; NoWord cũng chặn Center/Launcher chạy. Center hiện hữu gọi --ota-install; không trỏ feed đến EXE L37, không bỏ chốt an toàn để lách.
3. Wrapper mới phải hỗ trợ giao thức OTA tiến độ/exit code xác thực, đóng Word tự nguyện, giữ điều khoản và đường dẫn NTFS đã chọn, bảo toàn tài nguyên/Registry/template/AI/thiết lập cá nhân, hoàn nguyên toàn giao dịch cả khi bước sau engine thành công thất bại. Cần khôi phục chính xác nguồn Center/engine và chứng minh phiên bản kỹ thuật tăng đơn điệu, không đổi nhãn UI ngoài yêu cầu.
4. Test Windows Word x86/x64, 1.0.8 -> ứng viên mới, L35/L37 cùng nhãn 1.0.9, vị trí mặc định & tùy chọn, bản TEST không được phát hành, mất mạng, hash/chữ ký sai, khóa tệp, rollback trước/sau commit, tiến độ, mở Word sau hoàn tất. Kiểm thử hồi quy in/chuẩn hóa/trộn/QR/AI. Ký bằng khóa RSA gốc tại máy chủ dự án, kiểm chữ ký thật, không chia sẻ private key.
5. Chỉ bật manifest production khi chủ dự án nghiệm thu và cho phát hành đích, dùng release asset bất biến; link EXE Drive chính thức giữ nguyên. Cẩm nang Word/PDF sẽ đồng bộ cùng ứng viên thực tế, chưa sửa nội dung L37 vì chưa đổi chức năng.
6. Không ảnh hưởng V2/R47/legacy OTA. Không GPT Library.

Trạng thái: STAGE01 / OFFLINE_GATE_PASS / WINDOWS_AND_SIGNED_UPDATE_PENDING / RELEASE_HOLD.

## Kết quả sau lưu
- Kho Drive riêng, ZIP đầy đủ 50.349.033 byte, SHA-256 a502a51c1c0b992567b1ae7e245a8a8ef395c75fe548687c19a752493f558865, xác minh owner-only và hash sau upload. Không công khai link kho nguồn.
- Nhánh ota-v1-stage01-l37 commit 3d908e21e5455584e186c9df779a4f7a45b0a6fe; main commit 5180faf5fb264702292cf1ad97718c574ee97a47 chỉ tạo endpoint trạng thái TẮT. Raw URL đọc lại thành công; blob f1d73a36710d362634db0b307ebcc027bf6dc38c. enabled=false; URL, hash và signature trống. Không phát hành asset. Legacy feed blob và L37 latest blob 0cccc402cc7edf490ad423d82ac55f9235dcdd3a không đổi.
- Chủ dự án có thể mở Word đang cài L37, chọn Cập nhật phần mềm -> Kiểm tra cập nhật, gửi ảnh kết quả. Chưa xác nhận hành vi Windows hoặc hết cache 404 trên máy người dùng. Không cần cài lại.
