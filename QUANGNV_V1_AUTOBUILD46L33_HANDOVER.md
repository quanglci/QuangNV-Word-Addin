# V1 1.0.9 R46 AutoBuild46L33 — nghiệm thu chủ dự án, phát hành 27/12/2026

Các ghi nhận ở phần dưới trước mục Phát hành là tình trạng lúc đóng gói TEST.
Nền nguyên gốc L32 SHA-256 486052fe1b229c93b02ac0a5e187012a9a1fc7c89e44f3047f74617c35cac7bd.
- Theo yêu cầu phân phối: trang Cẩm nang chỉ có liên kết PDF L33 và thư mục PDF mới nhất; không có link Word. Bản Word gốc lưu riêng. Trang Tải phần mềm chỉ có liên kết thư mục bộ cài EXE, không link PDF thông báo/cẩm nang/ZIP. Nội dung trạng thái/hướng dẫn hiển thị nội bộ, không có tải ngoài EXE.
- Thư mục cẩm nang chỉ có PDF L32 (để giữ link cũ) và L33; tệp L33 đã đối chiếu SHA-256. Các bản Word/phân phối cũ và thông báo PDF ở thư mục tải đã chuyển đến kho riêng, không xóa. Thư mục bộ cài EXE hiện trống vì chưa nhận EXE đã nghiệm thu.
- Mục tiêu quyền: người có link, Viewer, cho tải PDF và EXE chính thức. Tại thời điểm đóng gói, quyền Drive vẫn riêng tư; cần bật và xác minh quyền bằng tài khoản sở hữu. Không cấp quyền cho kho cha/mã nguồn, bảng phản hồi.
- Cẩm nang 22 trang/20 chương, 40 liên kết nội bộ, 3 ngoài; cập nhật chương 19 và nhãn L33, 18/22 trang render giống hệt L32. Lưu Word/PDF đầy đủ trong kho riêng, chỉ PDF trong phân phối. Điều khoản 1.1 và cơ chế cài đặt giữ nguyên; Google Forms và URL ổn định không đổi.
- 96/96 đầu vào SHA, 89/96 byte-identical, Ribbon và mọi module VBA khác giữ nguyên; chỉ thay QNV46_Support, các nhãn build. 7 kiểm tra tham chiếu PASS; native Windows L33 PENDING. Không phát hành EXE TEST hoặc nguồn. Không đổi V2/R47/OTA, không lưu GPT Library. Fallback Auto46K.

## Lưu trữ đã xác minh
- SHA-256 nguồn đầy đủ L33: `60c01bcd3d908dcf0351075c85c99ab7ab5ddede7c87c72936981a35faf45de5`; Drive riêng, 46.055.310 byte, ZIP kiểm tra đạt.
- [PDF cẩm nang L33](https://drive.google.com/file/d/14-i-0JGh_t6GErohPHrYazd6HqtIohYX/view) · [Thư mục chỉ PDF](https://drive.google.com/drive/folders/1GG16QmUKoF_VrWB7waSt7A5iyiT7H5-R) · [Thư mục chỉ EXE](https://drive.google.com/drive/folders/1g7cmMhXerWa927YK7Yf-PdktCAwKLsV1). Quyền công khai đã xác minh ngày 27/12/2026 (xem cập nhật bên dưới); không đưa mã nguồn lên phân phối.

## Cập nhật quyền phân phối 27/12/2026
- Hai thư mục và PDF L33: `anyone/reader`, `allowFileDiscovery=false`. PDF mở bằng tài khoản khác, có nút tải xuống và thông báo Google Drive không yêu cầu đăng nhập. Thư mục EXE trống, chờ bản EXE nghiệm thu Windows.
- Nguồn, Word gốc và kho lưu trữ riêng đã kiểm tra owner-only; không công khai bản TEST, dữ liệu góp ý; V2/R47/OTA không đổi.

## Phát hành chính thức theo xác nhận của chủ dự án — 27/12/2026
- Chủ dự án xác nhận đã cài đặt, kiểm thử và nghiệm thu L33 trên Windows, đồng ý phát hành file EXE. Không có log GUI_LAI để kiểm tra độc lập; ghi nhận nghiệm thu do chủ dự án xác nhận.
- [QuangNV_Add-in_Setup_1.0.9_R46_AutoBuild46L33.exe](https://drive.google.com/file/d/1whQfsm1tetYhfGi61l_NAVaw-mLcjsg9/view?usp=drivesdk), 72.752.640 byte, SHA-256 `3f0b9f836376e96cc449d85049fe001524f09e238f0b7890bf7413219f1b74ea`. Bản gốc TEST lưu riêng, bản công khai chỉ đổi tên bỏ hậu tố TEST, binary và nhãn nội bộ giữ nguyên.
- Thư mục tải công khai chỉ chứa EXE trên; quyền anyone/reader, không cho chỉnh sửa; xác minh can_download=true. Cẩm nang PDF, Forms, mã nguồn đã lưu giữ nguyên. Không thay V2/R47/OTA hoặc dùng GPT Library.
