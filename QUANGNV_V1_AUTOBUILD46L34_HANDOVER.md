# QuangNV Word Add-in V1 — 1.0.9 R46 AutoBuild46L34 TEST — 27/12/2026
- Nền L33 đã được chủ dự án xác nhận nghiệm thu Windows, EXE L33 giữ nguyên ở thư mục công khai. Gói nguồn cha L33 SHA-256 60c01bcd3d908dcf0351075c85c99ab7ab5ddede7c87c72936981a35faf45de5.
- Hai XML Ribbon 2006/2009: gộp nhóm Cập nhật phần mềm vào Hỗ trợ người dùng; cả Thiết lập văn bản và Hỗ trợ người dùng mỗi nhóm chỉ có một menu lớn. Thiết lập có menu đơn vị đang chọn, Quản lý đơn vị (5 lệnh), Tùy chọn thể thức (3 lệnh). Hỗ trợ có Góp ý, Cẩm nang sử dụng, Tải phần mềm, Điều khoản sử dụng; phân cách Cập nhật phần mềm, Kiểm tra cập nhật, dòng phiên bản chỉ đọc và checkbox thông báo. Không thêm lệnh OTA, giữ nguyên mọi ID/callback hoạt động; chỉ bỏ size của control trong menu, dòng phiên bản là button read-only có callback getLabel cũ. Dùng cấu trúc menu theo RibbonX hai thế hệ; cần xác minh thực tế trong Word.
- QNV_Update.bas byte-identical; toàn bộ VBA khác giữ nguyên, chỉ URL PDF trong QNV46_Support.bas đổi sang L34 TEST công khai. Bốn nút hỗ trợ, Google Forms, điều khoản và liên kết EXE giữ nguyên.
- Cẩm nang 22 trang/20 chương, 40 link nội bộ và 3 ngoài. Trang 1,2,3,4,19,21,22 cập nhật và kiểm tra render; 15/22 trang còn lại giống từng pixel với L33. Word/PDF lưu riêng, bản sao PDF L34 TEST công khai: https://drive.google.com/file/d/1wtBhCTPXeMCuYydhSftt2qy-YkX2I3UI/view. EXE công khai vẫn là L33: https://drive.google.com/file/d/1whQfsm1tetYhfGi61l_NAVaw-mLcjsg9/view.
- Static 96/96 input SHA, 87/96 byte-identical; mọi callback và các phần Ribbon ngoài 3 nhóm giữ nguyên; 6 bộ hồi quy tham chiếu và watchdog PASS. Các cổng native cũ giữ nguyên; chưa kiểm thử Word/Windows L34. Không công bố EXE L34 trước nghiệm thu.
- Không sửa V2/R47/OTA. Không lưu GPT Library.

## Lưu trữ xác minh
- Mã nguồn đầy đủ đã lưu kho Drive riêng, SHA-256 `7c2be6741dc2ae0ad2c850376ce393a06e661da2b55b9e41b8f9a18ac3090c31`, 46596943 byte, ZIP kiểm tra đạt. Word/PDF lưu riêng; PDF TEST phân phối có quyền anyone/reader.
