# QUANGNV V1 — SỔ DỰ ÁN VÀ BÀN GIAO RIÊNG

**Cập nhật mốc 06/12/2026 — FIX15 R1 Full Setup TEST kiểm 38/38 payload; chủ dự án xác nhận Undo thêm mẫu Đảng/Hành chính vẫn lỗi, chưa nghiệm thu; chuẩn bị chẩn đoán.** Chủ dự án trực tiếp quyết định mọi công việc. Đây là nhánh V1, không phải LCI Office 2.0/V2.

## 1. Mở lại dự án

```text
MỞ V1 — https://github.com/quanglci/QuangNV-Word-Addin/blob/main/QUANGNV_V1_HANDOVER.md — [yêu cầu]
```

Đọc [checkpoint V1 mới nhất](./QUANGNV_V1_CHECKPOINT.json) trước khi làm. Kho riêng [QuangNV_V1](https://drive.google.com/drive/folders/1qV0dGTTwmmBcoSAJsvrAMTqvzdLb7TLS). Không dùng checkpoint/nguồn V2 để sửa V1, không trộn nhánh. V2 có [sổ bàn giao riêng](./QUANGNV_V2_HANDOVER.md).

## R3 hoàn tất: Undo gốc đạt, ca mẫu chưa có nội dung — 06/12/2026

- [Báo cáo R3](https://drive.google.com/file/d/1h9WP6VS1tkE5-5ys05858aiNRuvg9LoC/view), 86.490 byte, SHA-256 `26b3c312bfc5fdf5fe640e891b256e1d9cffcbdede8562658379ec9aae334a1a`, Drive kích thước/hash khớp, chỉ chủ sở hữu. COMPLETED, Word 16.0 build 16.0.20625, một tiến trình, 0 tài liệu và Protected View lúc đầu. QuangNV.dotm nạp, tệp trên đĩa 1.235.387 byte đúng SHA-256 `fc1e97091321a04175824e5a7e2bb7a17cca8e6ac13c1d999bda073523f62252`; chưa chứng minh VBA trong bộ nhớ.
- Hai đối chứng Word gốc đều UNDO_REDO_MATCH_RECORDED_FIELDS: văn bản độ dài UTF16 1→24→1→24; nhóm văn bản/bảng/lề 1→45→1→45, bảng 0→1→0→1, lề trên 56,7→59,7→56,7→59,7 pt. Undo và Redo đều true, 4 trường so sánh đạt mỗi lần. Không lặp kiểm tra này.
- Ca mẫu Đảng trên tài liệu thử: NO_BODY_CHANGE, trước/sau độ dài 1 và 0 bảng, nút Undo không bật, undo_return=null. Rà lại R3: Assert-Owned kiểm duy nhất tài liệu hoạt động, Measure-UndoRedo dừng trước Document.Undo khi hash nội dung không đổi. Chưa quan sát được mẫu chèn, chưa đo Undo Add-in; không suy ra lỗi đã hết hoặc nguyên nhân đã rõ. Phản hồi FAIL hai nhóm mẫu trước vẫn giữ. Chỉ cần chủ dự án xác nhận tài liệu thử cuối có mẫu hiện lên hay thông báo gì; không yêu cầu chạy lại CMD/biên dịch ở bước này. Chưa sửa Add-in, không có bộ cài mới; V2/AI/Analytics/OTA giữ nguyên.

## R2 dừng xác minh DOTM; chuẩn bị chẩn đoán R3 — 06/12/2026

- [Báo cáo mới](https://drive.google.com/file/d/1iQH_xtncrK06B3LIibEjSXaTLdntVABt/view), 2.276 byte, SHA-256 `5185cbab5aa37afe76ef8f3714ee2fb93ec7d8ccfbf5e70811db0baf3f3beb94`: Word 16.0 build 16.0.20625, kết nối lần đầu, qua ASSERT_IDLE, QuangNV.dotm Installed=true, SHA-256 null, STOPPED tại VERIFY_INSTALLED_DOTM. Script R2 bỏ qua ngoại lệ đọc hash; chưa biết nguyên nhân chính xác và không có bằng chứng sai phiên bản. Chưa thực hiện Undo.
- [Bộ chẩn đoán R3](https://drive.google.com/file/d/11RSkscHEkIkMlgIR4p08E78lb9dRsBnW/view), 10.005 byte, SHA-256 `c5ed4c9e79a8dd2e5c491e4b8c0eb39bddbeb28e69c7a0ed241ffae07487228a`, 5 mục, 4/4 hash, CRC đạt. Đọc đường dẫn do Word cung cấp, chỉ đọc tệp cục bộ QuangNV.dotm, ghi HRESULT theo phương thức, phân biệt hash khớp/khác/chưa đọc được/mâu thuẫn; không ghi đường dẫn cá nhân. Hai đối chứng native độc lập với hash; chỉ thử mẫu do người dùng thao tác khi có duy nhất một Add-in đúng tên đang nạp, gắn nhãn phiên bản chưa xác minh khi cần. Khớp hash trên đĩa không chứng minh VBA trong bộ nhớ. Giữ mọi điều kiện bảo vệ tài liệu thử; không thay quyền, bảo mật, Add-in, bộ cài hoặc OTA. Kiểm tĩnh nguồn và archive; chưa kiểm parser PowerShell hay chạy Windows. Hai tệp Drive đã xác minh kích thước/hash và quyền chủ sở hữu. Tiếp theo chạy R3 và gửi báo cáo JSON, chưa biên dịch lại hay sửa V1/V2/AI/Analytics.

## Báo cáo R2 đã kết nối Word — 06/12/2026

- [Báo cáo R2 ASSERT_IDLE](https://drive.google.com/file/d/1gXz6zddq_gFIpdi5Ld-mAUXUFi2hm2ou/view), 1.937 byte, SHA-256 `3d1888e4abf555bbc1482d4944843107f01efad70236b689cdf913136d89dedc`, Drive hash/kích thước khớp, chỉ chủ sở hữu. CONNECTED lần 1, một tiến trình Word, STOPPED tại ASSERT_IDLE, RuntimeException 0x80131501. Đọc trực tiếp Assert-Idle dòng 48–50: dừng nếu Documents.Count hoặc ProtectedViewWindows.Count khác 0; chưa biết cửa sổ nào. Chưa xác minh DOTM, hai đối chứng null, chưa thử Undo. Lỗi kết nối đã qua, chưa xác định nguyên nhân lỗi Undo Add-in.
- Tiếp theo: lưu/đóng toàn bộ tài liệu kể cả tài liệu trắng và Protected View, giữ Word màn hình bắt đầu không tạo tài liệu, chạy lại CMD R2 nguyên bản một lần và gửi JSON. Nếu vẫn dừng, gửi ảnh hoặc chẩn đoán số lượng cửa sổ; không vượt kiểm tra. Không sửa nguồn/bộ cài, không biên dịch lại, không đổi V2/AI/Analytics/OTA.

## Báo cáo chẩn đoán Undo R15 và sửa kết nối R2 — 06/12/2026

- [Báo cáo chủ dự án](https://drive.google.com/file/d/1ZyZQdLIxO5ByouL9GiDxMkHXUqwNlxoz/view) 1.194 byte, SHA-256 `b9d38742dd3afcdef7993f5b9bd1ef668d332f20f897c166c50c6d4f7c1057cc`: STOPPED, Word=null, addins rỗng, exact_r15_loaded=false (chưa xác minh, không phải kết luận sai bản), hai đối chứng null, cases rỗng. MethodInvocationException HRESULT -2146233087 là lỗi bao ngoài, chưa có mã lỗi trong; dừng trước khi ghi thông tin Word. Chưa thử Undo trong báo cáo; không phủ nhận phản hồi FAIL của chủ dự án. Microsoft ghi nhận ROT đăng ký khi Office mất tiêu điểm, chỉ là giả thuyết cho lần này.
- [Gói chẩn đoán R2](https://drive.google.com/file/d/1p0p4RQdF_IzCXnRHlPoLRTptyZi2D1Mc/view) 8.298 byte, SHA-256 `2464c6a1328bb37d8c0723161b13ce37eb5277a94c3c4fa134d44a35a9bdcb41`, 5 mục, 4/4 hash và CRC đạt. Thêm kiểm một tiến trình Word cùng phiên, hướng dẫn chuyển tiêu điểm, tối đa ba lần kết nối có tương tác, stage và mã HRESULT trong; PowerShell STA với chính sách hiện tại. Giữ các kiểm tra tài liệu thử, hash DOTM, đối chứng và một lần thêm mẫu. Không tự mở/đóng Word, sửa chính sách, cài đặt hay chạy macro từ script. Windows chưa chạy. Hai tệp đã xác minh hash, kích thước, chỉ chủ sở hữu. Chạy CMD mới và gửi cùng tên báo cáo JSON; không yêu cầu lặp Ctrl+Z thủ công. Không có bản sửa Add-in R15 R2, không đổi V1 hiện cài, V2, AI, Analytics hoặc OTA.

## Phản hồi thử nghiệm Undo R15 — 06/12/2026

- Chủ dự án xác nhận lại: thêm được mẫu Đảng và Chính quyền/Hành chính nhưng Undo không xóa mẫu vừa thêm. Ghi nhận FAIL đối với yêu cầu Undo, không coi R15 đã nghiệm thu; chưa có số đo tốc độ. Không yêu cầu lặp thử Ctrl+Z hoặc compile/cài mới theo phỏng đoán.
- Đọc đúng full nguồn R15 SHA-256 `9655050c994b62876c6ed40cb22f762d182e7d9f477ddf0a1d405ece05a41d23`, Module1 `850f9b313e946c7bb9a402f797f818ceea3f291f000e22ba505d14acc646da7e`. Rà 95 tệp nguồn XML/VBA/C#/Go/form, không tìm thấy từ khóa UndoClear/ClearUndo. Hai Ribbon cùng gọi TT_CreateFromTemplate; nhánh trống xây và chuẩn hóa ngay trong nhóm Undo, phục hồi thiết lập kiểm lỗi/phân trang sau nhóm; nhánh có nội dung lấy FormattedText từ draft sống, sửa định dạng đoạn và đường kẻ, đóng draft sau EndCustomRecord. Chưa chứng minh thao tác nào phá lịch sử Undo thực tế.
- [Gói chẩn đoán R15](https://drive.google.com/file/d/1x3SD73ct4Cg4maztw_GK1sUVnKezfCVf/view), `QuangNV_V1_R15_ChanDoan_Undo.zip`, 7.186 byte SHA-256 `cf3fbf60dd9d1d093c8d833781b9d7b252a06adf1ab514bce6693fb569266cfb`, CRC đạt, 4/4 hash, 5 mục; Drive hash/kích thước khớp, chỉ chủ sở hữu. Không thay mã Add-in/installer. CMD kiểm đúng hash DOTM R15, đối chứng native text và custom record text/table/layout, chỉ một lần người dùng thêm mẫu Báo cáo Đảng vào tài liệu thử, tự gọi Document.Undo(1), chỉ thử Redo nếu khớp trước đó. Không gửi nguyên văn, chỉ hash/đếm/trạng thái; không sửa dữ liệu cũ, không thay bảo mật, không mạng. Windows chưa chạy. Cần gửi `runs/<run>/QuangNV_R15_UNDO_Report.json`, nếu lỗi gửi ảnh/log; không bypass. Không phải bản sửa hoàn chỉnh. R15 R2 sẽ chỉ chuẩn bị sau khi đủ căn cứ xác định nguyên nhân. V2/AI/Analytics/OTA không đổi.

## Mốc Full Setup TEST FIX15 R1 (06/12/2026)

- Chủ dự án gửi `QuangNV_V1_FIX15_R1_KetQua.zip`; [lưu riêng kết quả](https://drive.google.com/file/d/1DrosuILKsaUZEX2wV5nY0DrZV5-06onC/view), 1.190.931 byte, SHA-256 `7f5bd1867e09cbbeb0f54365bc32b8f845d31653edb08e80202352042e7342d4`, CRC đạt 5 mục. Log VBA EXIT 0, COMPILE_COMMAND_DISABLED_AFTER_EXECUTE; 12/12 hash đầu vào, 1/1 đầu ra, 6/6 mã nguồn chuẩn hóa, 12/12 luồng tài nguyên form; ThisDocument chỉ có thuộc tính. Không yêu cầu biên dịch lại.
- Tích hợp đúng vbaProject.bin SHA-256 `fb07e425a0544af5e0626e002df9192c97822eed1a6e2e6f13a7f57cbec8f007` vào DOTM nền FIX14; 40/40 phần OPC khác giữ nguyên, hai Ribbon nguyên byte, 51 quan hệ nội bộ, 0 quan hệ ngoài. DOTM 1.235.387 byte SHA-256 `fc1e97091321a04175824e5a7e2bb7a17cca8e6ac13c1d999bda073523f62252`. Nguồn setup 50/51 mục giữ nguyên, chỉ manifest đổi thông tin DOTM và mô tả. Go 1.23.2 test Linux, vet Windows 386/amd64 và build Windows 386 GUI đều exit 0. Không chạy EXE.
- [Bộ cài Universal TEST R15](https://drive.google.com/file/d/1c4uYLwsKWJQZW_BwMyeW55SMev25ojZ7/view), `QuangNV_Setup_1.0.1_FIX15_R1_Universal_TEST.exe` 33.935.872 byte SHA-256 `c9c052f256bc84891b2e3cb3407619a73e6bb298c08727d9edac9f36b74b2dd9`; đọc tĩnh 38/38 payload nhúng đúng kích thước/hash; 37 mục giữ nguyên FIX14, chỉ word_startup/QuangNV.dotm thay; 9 tài nguyên PE giữ nguyên, asInvoker, chưa ký. Không phải chứng nhận an toàn/hoạt động thực tế.
- [Mã nguồn tích lũy và hồ sơ build](https://drive.google.com/file/d/10rSx4y23Wz6Yz4IdFf8-ibyyGAWoSHe3/view), 13.733.023 byte SHA-256 `9655050c994b62876c6ed40cb22f762d182e7d9f477ddf0a1d405ece05a41d23`, 212 mục, 211/211 manifest/CRC đạt. Bằng chứng ở 02_EVIDENCE/FIX15_BUILD. 3/3 tệp Drive khớp kích thước/hash, riêng tư chỉ chủ sở hữu. Các mốc FIX14, nguồn review và bộ CMD giữ nguyên lịch sử.
- Bước tiếp: chủ dự án kiểm thử R15 trong môi trường thử nghiệm, giữ bản R14 để hoàn nguyên; thử cả 2 nhóm mẫu trên tài liệu trống/có nội dung, Ctrl+Z/nút Undo và Ctrl+Y/Redo, tốc độ, nội dung trước/sau con trỏ, chức năng cũ. Dừng khi có cảnh báo bảo vệ; không vô hiệu hóa bảo mật. 624 ca Word, cài/nâng cấp/rollback chưa chạy ở môi trường này; chưa đo tốc độ hoặc xác nhận đã hết lỗi Undo, chưa có AV EXE cuối/ký số. Không đổi OTA, V2, AI hoặc Analytics; không phát hành chính thức.

## Mốc bộ biên dịch VBA FIX15 R1 theo chỉ đạo chủ dự án (06/12/2026)

- Chủ dự án xác định R15 là sửa lỗi V1, không phát triển tính năng mới; yêu cầu quy trình biên dịch CMD và bộ cài chuẩn. Chỉ thực hiện luồng biên dịch chuẩn trong môi trường Word phát triển riêng, không thay chính sách Office/Windows/AV, không chạy lại hoặc đóng gói lại đối tượng từng bị chặn; không suy diễn đã có kết luận bảo mật độc lập hoặc nghiệm thu.
- [Bộ biên dịch VBA R15](https://drive.google.com/file/d/127Vi2tKfyUFILZF15b6CKSDoSba7_Ixx/view) — `QuangNV_V1_FIX15_R1_BUILD_VBA.zip`, 234.167 byte, SHA-256 `0bd9c94e771bcd0eb6a82bb0c999ab8826a382e08ec0b5ff0474d7cfcd028370`, CRC đạt, 31 mục, 30/30 hash manifest, 12/12 đầu vào; 11 giữ nguyên R14, chỉ Module1.bas đúng SHA-256 FIX15 thay đổi. Helper BuildVBA.vbs nguyên byte R14, luồng điều phối đổi tên/hash, giới hạn chờ đóng Word và đối chiếu byte bản sao đầu ra. Không có tùy chọn bypass ExecutionPolicy, không sửa Trust Center, không cài đặt/đăng ký/chạy macro ứng viên. Drive hash/kích thước khớp, chỉ chủ sở hữu. Các gói REVIEW ONLY trước giữ làm lịch sử.
- Thao tác chủ dự án: giải nén ZIP mới trong môi trường phát triển riêng, lưu và đóng Word, chạy `BUILD_FIX15_R1.cmd`, gõ BUILD, xem kết quả và đóng Word bình thường, gửi `runs/<run>/QuangNV_V1_FIX15_R1_KetQua.zip`. Dừng nếu có cảnh báo hoặc bị chính sách chặn, gửi log/ảnh. Không yêu cầu nhập từng tệp thủ công. Chưa có Word/Windows ở môi trường tạo gói; chưa chạy CMD, chưa nhận kết quả biên dịch, chưa có EXE R15. Sau khi xác minh readback mới tích hợp một DOTM, giữ 37/38 thành phần khác, kiểm toàn bộ payload và nghiệm thu thực tế. 624 ca Word NOT_RUN, không đổi V1 hiện cài, V2, AI, Analytics, OTA; giữ cảnh báo lịch sử và điều kiện phát hành.

## Mốc chuẩn bị CMD FIX15 R1 (06/12/2026)

- Chủ dự án yêu cầu bộ biên dịch một lần bấm dạng CMD như trước. Đối chiếu đúng Build.cmd/Build-FIX14.ps1 và VBS tham chiếu của FIX14; giữ nguyên 22/22 mục từ Build_Input_REVIEW_ONLY. Tạo CMD kiểm tra đầu vào chỉ đọc, không mở Word, chạy compiler, cài đặt, gửi mạng hoặc đổi bảo mật. `KIEM_TRA_FIX15_R1.cmd` kiểm 22 hash, mã 20 nghĩa là hash khớp nhưng chưa được build. Không yêu cầu chủ dự án lặp kiểm tra này nếu không cần xác nhận bản tải.
- [Gói CMD REVIEW ONLY](https://drive.google.com/file/d/1pfEC7vhDDXG4SOWaQLx__hstjKnqejXU/view) 215.745 byte, SHA-256 `503700aa95ec508d0d934fb1893ddd49398114f7e1bf85db8bd9f30d3836befb`, 28 mục, 27/27 hash, CRC đạt; Drive xác minh kích thước/hash và quyền chủ sở hữu. Thêm bản dự thảo điều phối `review/Build-FIX15.ps1.txt` và `review/BUILD_FIX15_R1.cmd.txt` có chốt dừng vô điều kiện, chưa có manifest được phê duyệt và VBS thực thi. Không đổi đuôi/chạy để vượt bảo mật. CMD/PowerShell chưa chạy thử Windows; kiểm tra tĩnh thôi. Chưa cung cấp CMD biên dịch chạy được.
- Khi có kết luận thẩm định độc lập và môi trường Word cách ly được phép, hoàn thiện gói CMD biên dịch một lần bấm, thu `QuangNV_V1_FIX15_R1_KetQua.zip`, xác minh readback và tích hợp DOTM vào 38 thành phần, giữ 37 mục còn lại. Không thay V1 đang sử dụng, V2, AI, Analytics, OTA; 624 ca Word NOT_RUN, chưa EXE FIX15, giữ mọi điều kiện bảo mật và phát hành.

## Mốc chuẩn bị đóng gói FIX15 R1 (06/12/2026)

- Chủ dự án yêu cầu đóng gói bản fix để cài máy gốc. Chỉ chuẩn bị đầu vào và kiểm tra tĩnh theo điều kiện bảo mật hiện hành; chưa có EXE FIX15.
- [Gói đầu vào biên dịch REVIEW ONLY](https://drive.google.com/file/d/1CKDc9tS0AEoH6pi3DOGwc8XLERqqaEZh/view): 208.182 byte, SHA-256 `e4d4586a9c675c5164885935cf36d9a02e2468307fbfc7c6dc321e8b1338471a`, CRC đạt, 22 mục, 21/21 hash manifest, kích thước và hash Drive khớp, quyền chủ sở hữu. 12 đầu vào logic, 11 giữ nguyên FIX14, chỉ Module1.bas thay đúng ứng viên FIX15. Trình biên dịch lưu tham chiếu dạng văn bản .txt, không có launcher hoặc tệp cài thực thi.
- Kiểm trực tiếp EXE FIX14 đúng SHA-256 `2ba3aefe84b096c50fea4ca46036bb4da286cc1fe4dccffa88309401fd332525` bằng đọc tĩnh cấu trúc PE32/Go embed.FS: 38/38 thành phần nhúng khớp SHA-256 và kích thước manifest, 37 mục trùng manifest FIX13, chỉ DOTM khác. Bằng chứng chi tiết trong evidence/FIX14_Embedded_Payload_Verification.json. Không chạy EXE; tính toàn vẹn không phải chứng nhận an toàn.
- Chỉ sau thẩm định bảo mật và môi trường được phép mới biên dịch VBA Word, nhận `QuangNV_V1_FIX15_R1_KetQua.zip`, xác minh readback, tích hợp đúng DOTM và giữ 37 thành phần còn lại, tạo ứng viên `QuangNV_Setup_1.0.1_FIX15_R1_Universal_TEST.exe`. Chưa biên dịch, chưa tạo EXE, chưa kiểm thử Word (624 ca NOT_RUN), không đổi bộ cài đang dùng/OTA/V2/AI/Analytics. Không cài gói REVIEW ONLY trên máy gốc.

## Mốc ứng viên sửa thêm mẫu — FIX15 R1 (06/12/2026)

- Chủ dự án phản hồi thêm mẫu được nhưng chậm, Ctrl+Z và nút Undo của Word không xóa mẫu. Đọc đúng nguồn tích lũy FIX14 R1 (SHA-256 `ea4575f2a8ab5e0762490612a243fcd30c32d0e5961ea4169a292e71600fd39a`, CRC đạt); hai nhóm mẫu đi chung luồng VBA. Chưa chứng minh nguyên nhân runtime.
- Ứng viên nguồn dùng Range.FormattedText thay nhập XML vào tài liệu chính, giữ kiểm tra cấu trúc/quan hệ ngoài FIX14, chuẩn bị tài liệu tạm trước nhóm Undo và đóng sau khi kết thúc nhóm; kiểm tra quyền sở hữu nhóm, vị trí con trỏ, văn bản và bố cục cũ. Giảm số lần Repaginate bắt buộc trên nhánh có nội dung từ 5 xuống 3 theo luồng mã, không phải tốc độ đo thực tế. Nhánh trống giảm 2 xuống 1 lần phân trang ở tầng ngoài, chuyển cài đặt kiểm lỗi ra ngoài nhóm Undo và tránh ghi lại nền trắng mặc định. Khi lỗi chỉ thử Undo trong nhóm còn thuộc đúng tài liệu; không tự Undo lịch sử thường sau khi đóng nhóm. Các thay đổi chỉ là ứng viên, cần kiểm chứng Word.
- [Kho riêng FIX15 R1](https://drive.google.com/drive/folders/1bozjcG8WikylLqmHaVEASnQDAaIYWCLE), [nguồn tích lũy SOURCE REVIEW ONLY](https://drive.google.com/file/d/1oGgprPgiT2Ccl6FR38I639V4AHpqMjGA/view) — 13.477.151 byte, SHA-256 `43737981e9b40a3d16559f3fcf1780558591c097f884d80f974b6efd068d7be1`, CRC đạt, 195 mục, 194/194 hash manifest; kích thước/SHA-256 Drive khớp, chỉ chủ sở hữu. Module1 SHA-256 `850f9b313e946c7bb9a402f797f818ceea3f291f000e22ba505d14acc646da7e`. Diff, kiểm tĩnh 21/21 và ma trận hồi quy trong thư mục 02_EVIDENCE/FIX15_SOURCE_REVIEW. 619 thủ tục (610 giữ nguyên, 6 sửa, 3 thêm, không bỏ); 150/151 mục nguồn/tài nguyên giữ nguyên, cả 38 mẫu và 2 Ribbon giữ nguyên. Giữ hồ sơ nguồn/mã nhị phân FIX14, 608 ca cũ + 16 ca tập trung = 624 ca Word NOT_RUN.
- Bước tiếp: xem xét ứng viên, khi đủ điều kiện bảo mật mới biên dịch/kiểm thử Word x86/x64; ưu tiên cả Ctrl+Z/nút Undo và Ctrl+Y/Redo, hai loại mẫu trên tài liệu trống/có nội dung, bảo toàn lịch sử thao tác trước, định dạng/bố cục, thử nghiệm tốc độ đối chứng. Không khẳng định đã sửa được lỗi thực tế hoặc nhanh hơn; chưa tạo bộ cài, không chạy chuỗi bị giữ, không thay V2/AI/Analytics/OTA. Checkpoint `fix15_r1_source_review` là ứng viên chờ nghiệm thu; `latest_v1_build_record` vẫn FIX14.

## Mốc bàn giao mã nguồn tích lũy và hướng dẫn sử dụng — FIX14 R1 (04/12/2026)

- [Full mã nguồn tích lũy FIX14 R1](https://drive.google.com/file/d/1DjwgAUj_FCapMDnPvWvbe5NaZuk0cSI3/view): `QuangNV_V1_FIX14_R1_Full_MaNguon_BanGiao.zip`, 13.466.544 byte, SHA-256 `ea4575f2a8ab5e0762490612a243fcd30c32d0e5961ea4169a292e71600fd39a`, CRC PASS, 192 mục gồm 151 tệp nguồn/tài nguyên hiện hành và 8 ZIP nguồn gốc. Có VBA FIX14 (616 thủ tục, 38 mẫu, 2 Ribbon), C#/Go kế thừa, từ điển, hồ sơ nguồn/diff/hash và ma trận 608 ca Word NOT_RUN. Cây `01_CURRENT/` là nguồn hiện hành, không áp đè nguồn lịch sử. 22/38 đích manifest là nguồn/dữ liệu khớp; 16 đích nhị phân không đóng kèm. Không khẳng định cây build độc lập đầy đủ hoặc nghiệm thu.
- [Hướng dẫn sử dụng QuangNV Add-in V1 FIX14 R1](https://drive.google.com/file/d/1lCDK-P15NeK9wBUfa4SN3RSkRKu2Qs3J/view): `Huong_dan_su_dung_QuangNV_Addin_V1_FIX14_R1.docx`, 51.171 byte, SHA-256 `0d5e694b3c0ed45fb83f12707d58edba80a239e42a33dfdfa62c0563d8961f96`. 12 trang tiếng Việt, đối chiếu nguồn và tên nút; chưa có ảnh chụp Word thực tế, không thay thế nghiệm thu.
- Hai tệp lưu tại [kho FIX14 R1](https://drive.google.com/drive/folders/1ktWj3uPHtGexqg15_mFHmzMhrbopBltm); 2/2 SHA-256 và kích thước khớp bản gốc, quyền owner-only. Mốc tiếp tục nằm tại `latest_v1_source_handover` trong checkpoint.
- Chỉ lưu hồ sơ; không sửa mã nguồn, không biên dịch/cài đặt/chạy, không thay đổi bộ cài, V2 hay OTA. Chờ chỉ đạo hoặc phản hồi kiểm thử của chủ dự án. Không yêu cầu lại ZIP kết quả FIX14. Giữ nguyên điều kiện kiểm thử, bảo mật và phát hành.

## Mốc Full Setup TEST mới nhất — FIX14 R1 (04/12/2026)

- Chủ dự án yêu cầu bỏ dòng “Vị trí yêu cầu” khỏi thông báo thành công, chèn mẫu đúng tại con trỏ thay vì cuối trang, Ctrl+Z hoàn tác toàn bộ mẫu và Ctrl+Y khôi phục; giữ xác nhận với văn bản có nội dung, không hỏi với văn bản trống.
- Đã sửa mã nguồn: 615 → 616 thủ tục (611 cũ giữ nguyên, 4 sửa, 1 thêm); hai Ribbon, 38 mẫu, form và 11/12 đầu vào VBA giữ nguyên. Chèn theo con trỏ thu gọn ở nội dung chính, tạo đoạn độc lập, giữ nội dung trước/sau; hỗ trợ tách đoạn thông thường; từ chối vị trí không an toàn (trong bảng, danh sách, trường, liên kết, vùng khóa, vùng chọn), không tự đổi vị trí.
- Chuẩn bị XML mẫu trong bộ nhớ, đóng bản nháp trước khi mở nhóm Undo của tài liệu chính; gom đoạn, mẫu và đường kẻ, kiểm tra sở hữu/kết thúc nhóm. Nhánh văn bản trống không ghi/xóa biến báo cáo trong nhóm Undo. MSXML 6.0 và InsertXML phải được kiểm chứng trong Word; không khẳng định đã nghiệm thu Undo/Redo hoặc định dạng.
- [Kho FIX14 R1](https://drive.google.com/drive/folders/1ktWj3uPHtGexqg15_mFHmzMhrbopBltm), [mã nguồn và bộ biên dịch VBA](https://drive.google.com/file/d/1RqR36sU98UqOiWSZ6psjzclpojkt9grv/view), [hồ sơ xác minh](https://drive.google.com/file/d/1yE-1Sgi5vXxMJIr2svAbJBGuIWRLHljz/view). ZIP 216.717 byte, SHA-256 `86594dfbbf0e11d5438c3747d6337c805b9520980ca9c0a4e4a7453dcc5abe01`, 24/24 hash; 2/2 tệp lưu Drive đã đối chiếu hash, kích thước, riêng tư.
- 342 ca mô hình nối chuỗi đạt, chỉ kiểm tra hợp đồng nội dung, không phải kiểm thử Word. 608 ca Word (477 cũ +131 mới) NOT_RUN. Nguồn FIX13 cha đúng 65/65 hash; 38 payload cha đã kiểm byte nhúng.
- **Kết quả VBA đã nhận:** `QuangNV_V1_FIX14_R1_KetQua.zip`, 1.183.941 byte, SHA-256 `5c94b8be77eb259add4292b74185abb509300aca52a40e720ca05798d2fbef15`. CRC 5/5 mục đạt; log từ máy chủ dự án ghi `VBA EXIT 0`. Tệp `QuangNV_Dev_Readback.dotm` khớp SHA-256 và kích thước trong manifest kết quả. Không yêu cầu gửi ZIP hoặc biên dịch lại.
- **Full Setup TEST đã lưu:** `QuangNV_Setup_1.0.1_FIX14_R1_Universal_TEST.exe`, 33.930.240 byte, SHA-256 `2ba3aefe84b096c50fea4ca46036bb4da286cc1fe4dccffa88309401fd332525`. Tệp chứa đúng `QuangNV_V1_FIX14_R1_Integrated_REVIEW_ONLY.dotm` (1.229.739 byte, SHA-256 `fa0b6e8ab561570961ba0f24287c981539e13784b8d77fdbd3e6064b560f068c`; CRC 41/41 mục đạt). Mã VBA trong DOTM nhúng trùng từng byte với kết quả VBA từ máy chủ dự án; cả hai tệp Ribbon khớp hash đầu vào được ghi nhận.
- **Việc tiếp theo:** vẫn cần đối chiếu đầy đủ 38 thành phần nhúng, gồm 37 thành phần dự kiến giữ từ FIX13, và kiểm thử trong môi trường được phép. 608 ca Word chưa chạy; chưa xác nhận cài đặt, nâng cấp, hoàn nguyên, chữ ký hay kết quả thẩm định bảo mật cuối. Không coi TEST là bản phát hành. Không thay đổi V2 hoặc OTA.

## Mốc Full Setup TEST trước — FIX13 R1 (04/12/2026)

- Chủ dự án báo đã cài được FIX12 R1, nhưng phát sinh 7 nhóm lỗi. Đã sửa nguồn FIX13 R1, nhận kết quả biên dịch từ chủ dự án và **đóng gói Full Setup TEST FIX13 R1**; FIX12 R1 được giữ nguyên làm mốc trước.
- 01: manifest bộ cài theo phạm vi người dùng, mã thoát phản ánh kết quả thật; chưa xác minh PCA không xuất hiện trên Windows.
- 02: file hồi quy chủ dự án gửi có 2 bảng, 2 đối tượng vẽ và 1 section; sửa chèn đoạn riêng, dựng đường kẻ mẫu độc lập, đối chiếu nội dung/cấu trúc/đường kẻ, mã bước lỗi. Chưa chạy Word. Không lưu nội dung tài liệu vào kho công khai.
- 03–04: chỉ hỏi xác nhận khi văn bản đã có nội dung; mọi nút thông báo thêm mẫu căn theo chiều cao client và có khoảng đệm dưới.
- 05: giao diện kết quả chuẩn hóa Home: loại văn bản/căn cứ 8 pt, tiêu đề 11 pt, nội dung 10 pt, giảm khoảng cách, giữ đủ nội dung.
- 06: đường dẫn `ota-baseline-v1/latest.json` xác minh trả 404; feed cũ `ota-universal/latest.json` schema 1 khác schema 2 của BaselineV1. Đã sửa trạng thái thiếu kênh, không coi là cập nhật thành công, không tải bản không tương thích; cần chỉ đạo riêng nếu thiết lập feed tương thích.
- 07: bỏ ô QNV và căn lại thanh bên AI Config. Go AI Config và OTA Center đã cross-build Windows x86; Go test/vet x86/x64 đạt cho ba dự án Go. Không chạy EXE.
- VBA 615 thủ tục (611 cũ giữ nguyên, 3 sửa, 1 thêm); giữ toàn bộ 38 mẫu, 2 Ribbon; 477 ca Word (386 cũ +91 mới) NOT_RUN.
- [Kho FIX13 R1](https://drive.google.com/drive/folders/1Bhth9CpH0MxnU7Xs9wC1Y9NXc-NkGz3h), [nguồn mốc](https://drive.google.com/file/d/1X4goIMxzeT4rnLAD4B8mrue1NCVaX4Qo/view), [bộ biên dịch Windows](https://drive.google.com/file/d/1sUxVgMarT3DpebGEZcECD78ME1dTZ7f4/view), [hồ sơ hai đầu ra Go](https://drive.google.com/file/d/14aOLoEZA_yzFYOWaeO5Hm3KJqrcF4Scv/view), [xác minh](https://drive.google.com/file/d/1nYSDSEencBn1nG6k8qChI_zmLmSoBG0h/view). 4/4 tệp đã đối chiếu SHA-256, kích thước, quyền riêng tư.
- **Kết quả Windows đã nhận:** [ZIP gốc từ chủ dự án](https://drive.google.com/file/d/1IFEoBbkMquGdgc3x4iR5VJAlxemyKNES/view), CRC đạt, 15/15 đầu vào, 2/2 đầu ra khớp hash/kích thước. C# và VBA exit 0 theo log; 6/6 module đọc lại khớp sau chuẩn hóa, 12/12 luồng form giữ nguyên; ThisDocument chỉ có Attribute. DLL Home CLR flags 0x1.
- **DOTM tích hợp:** Drive ID 1nUXN7tLK7I-NYBF0FCRQEKXX6LvRYBj1, 1.223.506 byte, SHA-256 `9720f7ac3906a46b85592444754831dca285c0351bd9d23550f8a1bae1294b15`. 40/41 part nền FIX12 giữ nguyên, 51 quan hệ nội bộ, 0 external.
- **Full Setup FIX13 R1 Universal TEST:** Drive ID 1ABqhCxVcpYCF146t4az1Isq3jABM83I4, 33.924.096 byte, SHA-256 `c05051a6d74920d7b9706e77a878b4204bec606ae20d83911d6a3e31f0f1d751`. 38/38 byte nhúng được đối chiếu, 34 giữ nguyên FIX12 và đúng 4 đích thay (DOTM, Home DLL, AI Config, OTA Center). Go test Linux, vet Windows x86/x64, build Windows x86 PASS. RT_MANIFEST ID 1 đúng byte (asInvoker, uiAccess=false), giữ icon. Chưa chạy trên Windows, chưa ký, chưa nghiệm thu PCA, cài mới/nâng cấp/rollback, 477 ca Word NOT_RUN.
- **[Hồ sơ nguồn tích lũy cuối](https://drive.google.com/file/d/16LHkhpBMse1IXrz1hWxG3t8t6xfloR_8/view)**: 65/65 mục hash, CRC đạt; chứa mốc nguồn FIX13 chính xác, kit Windows bên trong, nguồn đóng gói cuối, manifest, log và các con trỏ cha FIX12/FIX11. [Báo cáo Full Setup](https://drive.google.com/file/d/1f6IbTiSR6cmm4IOGWZVKd0e9UmOxyTyX/view), [báo cáo readback](https://drive.google.com/file/d/1ftDY90cyoTxzBz1jCxcL79NVWHa8l--N/view). 6/6 tệp mốc bổ sung đã kiểm tra SHA-256/kích thước và quyền riêng tư.
- **Việc tiếp theo:** chờ chỉ đạo và kết quả kiểm tra thực tế của chủ dự án, nhất là file mẫu 30. HC(1).docx, mẫu trên trang trống/đã có nội dung, bố cục hộp thoại, PCA và AI Config. Không cần biên dịch lại. OTA chưa có feed ký tương thích nền 1.0.x; chỉ xử lý thông báo thiếu kênh, không coi kiểm tra OTA đã thành công. Không đổi V2/OTA, không phát hành chính thức.

## 2. Mốc Full Setup trước — FIX12 R1

Chủ dự án đã tổng hợp và yêu cầu sửa đồng loạt ba nhóm lỗi: (01) chuẩn hóa chữ đen, nền trắng, xóa màu đánh dấu soát lỗi; (02) thêm mẫu cả Hành chính/Đảng vào cuối trang thực tế đang có nội dung, tên mẫu/số trang trước và sau thao tác, nút Thêm mẫu xanh lá, bảo toàn nội dung cũ; (03) thông báo tiếng Việt có dấu, nút tiếng Việt. Đã sửa nguồn VBA (614 thủ tục; 575 cũ giữ nguyên, 30 sửa, 9 thêm); giữ 38 mẫu và 2 XML Ribbon. Vị trí chèn phức tạp có thể bị từ chối để tránh làm hỏng nội dung; nút hệ thống còn phụ thuộc locale. Chưa nghiệm thu thực tế.

- **[Kho mốc FIX12 R1 riêng](https://drive.google.com/drive/folders/1DYZ80SisSNqGnDJd6hPGMdQttyhxrSjC)**. [Nguồn tích lũy FIX12 R1](https://drive.google.com/file/d/10hbmxQTgfYAHS0d4ziF9eBZ55uSKv0lJ/view) (47/47 hash, chứa bộ VBA mới, nguồn setup, manifest/log, 97 ca mới; liên kết nguồn FIX11 cha chính xác). Không dùng lại VBA cũ.
- [Kết quả VBA từ máy chủ dự án](https://drive.google.com/file/d/1BuzSDRpAsVGp-JGo2yO1kFMUCVxoAyKc/view): 12/12 đầu vào, 1/1 đầu ra, 6/6 module nguồn sau chuẩn hóa, 12/12 stream form giữ nguyên; lệnh Compile được báo đã thực hiện, exit 0.
- DOTM tích hợp Drive ID 1uHRBMXIn7jwOUS9Pp1cedLwsj76S77NK, 40/41 part cũ giữ nguyên; 51 quan hệ nội bộ, 0 external.
- Full Setup Universal TEST Drive ID 1Jeqku4cgOp2P-aenlKnZxcqw6dJpjjz8, 33.912.832 byte; SHA-256 `9599c643774f9ba358c0dff1691fe6b2fb317d5ea27400d5dbf1a7843fb3ea04`. 38/38 đích kiểm byte nhúng, 37/38 trùng FIX11 R1. Go test Linux/vet x86+x64/build x86 PASS, không chạy EXE. Bản chưa ký, chưa nghiệm thu cài/rollback/Word x86/x64 hoặc AV cuối. [Báo cáo xác minh](https://drive.google.com/file/d/1e0_XBj7RCq6mFGhdJazrN2wGhgkEwPAt/view).
- 5/5 tệp mốc mới trên Drive khớp SHA-256 và kích thước, chỉ chủ sở hữu. 386 ca Word (289 cũ +97 mới) NOT_RUN. Không đổi V2, OTA, bản đang cài.

**Việc tiếp theo ở mốc lịch sử FIX12:** đã chuyển sang FIX13 R1; xem mốc mới nhất phía trên. Không yêu cầu build lại đầu vào đã đạt. Chỉ sửa theo yêu cầu cụ thể và lưu mốc mới; không phát hành khi chưa nghiệm thu.

## 3. Mốc lịch sử FIX11 R1 đã chốt

| Mốc | Trạng thái |
|---|---|
| 03/12 — FIX10 R2 | Nền V1 bất biến; các gói nguồn và lịch sử được lưu theo checkpoint. |
| 04/12 — FIX11 R1 | Bản vá 5 nhóm lỗi: chữ trắng mẫu văn bản; chèn mẫu vào Word hiện tại nếu tài liệu trống phù hợp; hiển thị hộp thoại; Ctrl+Z chỉ dấu cả Hành chính/Đảng; tối ưu tạo mẫu, khoảng trắng, soát offline, chuẩn hóa. Mức sửa nguồn, chưa khẳng định nghiệm thu. |
| 04/12 — Nguồn và nền | 605 thủ tục (593 cũ giữ nguyên, 10 sửa, 2 thêm), 38 mẫu và 2 Ribbon giữ nguyên. 11/11 tệp VBA/Ribbon kiểm tra đạt. DOTM nền của chủ dự án trùng SHA-256 FIX10 R2. |
| 04/12 — Windows readback | 27/27 hash đầu vào, 11/11 hash/kích thước đầu ra đạt; 10 đầu ra C# có exit 0 theo log; lệnh Compile VBA được báo đã thực hiện, chưa kiểm chứng runtime độc lập. |
| 04/12 — DOTM tích hợp | Thay đúng word/vbaProject.bin, 40/41 part giữ nguyên, 6/6 module/form đọc lại khớp sau chuẩn hóa, 12 luồng form không đổi. |
| 04/12 — Full Setup TEST | Đã đóng gói 38/38 thành phần, kiểm lại byte nhúng và hash EXE, lưu riêng tư. Go test/vet/build ghi nhận PASS; chưa nghiệm thu Windows/Word. |

## 4. Tệp mốc FIX11 R1 — giữ nguyên các bản cũ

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

## 5. Quy tắc giữ chức năng

- 38 mẫu (20 hành chính, 18 Đảng), Home và Thể thức Văn bản, A01–A21, Fix V7, KG/TITLE/PAGE/SECTION/UNICODE, FIX08–FIX10 R2 và FIX11 R1. Không bỏ chức năng hoặc làm lại toàn bộ.
- Đường kẻ nét đơn đen 0,5pt không bóng/hiệu ứng; giữ đúng vai trò, dấu sao và năm gạch Đảng; không thêm đường dưới trích yếu công văn. Không tự giảm cỡ tên cơ quan 14pt. Chữ ký hành chính bảy đoạn Exactly 13pt; không áp yêu cầu Single 13pt của V2. Giữ bố cục, biểu, Nơi nhận/chữ ký, nội dung, trường, bảng và dữ liệu.
- Đầy đủ quản lý đơn vị, tùy chọn, chuyển cấu hình, tiện ích Word, AI và từ điển, chế độ soát/sửa, tiến độ/kết quả, Universal setup, OTA, rollback/gỡ; giữ UI đã duyệt.
- V1 OTA đã công bố 26.11.25.2 là mốc riêng, không đồng nhất FIX11 R1. Không sửa feed hoặc V2 mặc định.

## 6. Tiếp tục theo chỉ đạo chủ dự án

**QUY ĐỊNH BẮT BUỘC: TỰ ĐỘNG LƯU HỒ SƠ BÀN GIAO (06/12/2026)**

Chỉ đạo bổ sung 06/12/2026: tự động lưu hồ sơ bàn giao trong quá trình thực hiện công việc được giao, ngay sau mỗi mốc có kết quả hoặc thay đổi đáng kể và trước khi kết thúc lượt làm việc, kể cả công việc chưa hoàn tất. Không chờ chủ dự án nhắc hoặc xác nhận riêng việc lưu. Lưu đúng kho riêng của dự án: mã nguồn tích lũy mới nhất nếu thay đổi, bản vá/diff, SHA-256, phiên bản, tệp/đường dẫn, bằng chứng kiểm thử thực tế, trạng thái đã làm/chưa làm, lỗi/vướng mắc, bước tiếp theo và đầu vào cần thiết. Giữ các mốc cũ, cập nhật đồng bộ sổ bàn giao và checkpoint đúng dự án, kiểm tra xung đột và xác minh lại kết quả lưu; chỉ lưu metadata/con trỏ không nhạy cảm trên GitHub, mã nguồn nghiệp vụ và bằng chứng riêng tư trong kho Drive riêng. Không báo đã lưu nếu chưa xác minh; nếu thiếu quyền hoặc công cụ, nêu rõ phần chưa lưu. Không tạo mốc giả hoặc sao lưu lặp khi không có tiến triển. Quyền tự động này chỉ dành cho lưu hồ sơ công việc được giao trong phiên đang thực hiện, không phải quyền tự động phát triển, chạy nền, bật lịch tự động, chuyển bản vá giữa V1/V2, vượt kiểm soát bảo mật, thay đổi OTA, phát hành hay sửa ngoài phạm vi chủ dự án giao. Giữ mọi trạng thái tạm dừng và điều kiện bảo mật/phát hành hiện hữu.


Chủ dự án đã thu hồi quyền tự chủ ngày 04/12. Chỉ thực hiện nhiệm vụ được giao. Mỗi lần bàn giao: ghi rõ phiên bản, tệp/đường dẫn, thao tác trực tiếp trong chat, kết quả cần gửi; không bắt đọc TXT. Không lặp kiểm tra đầu vào/biên dịch đã đạt nếu không có lý do cụ thể. Sửa đúng bản tích lũy, lưu nguồn/diff/hash và sổ sau mỗi mốc được yêu cầu.

**Việc còn lại:** Chờ chỉ đạo hoặc phản hồi thử nghiệm FIX14 R1. Chủ dự án báo đã cài FIX12 R1; chưa xác nhận nghiệm thu FIX14 R1; cần kiểm đủ 38 payload, 608 ca Word NOT_RUN, cài/upgrade/rollback x86/x64, hiệu năng, AV EXE cuối và ký số chưa nghiệm thu. Lịch sử cảnh báo V1/V2 được tách riêng, chưa có kết luận độc lập. Build đã thực hiện, không đồng nghĩa giải tỏa các điều kiện bảo mật/phát hành. Giữ bản TEST và chứng cứ; không chạy chuỗi bị cảnh báo, không vượt bảo vệ, không phát hành OTA. Không tự động phát triển.

## 7. Lịch sử tham chiếu

[Hồ sơ V1 gốc trước mốc FIX11 R1](https://github.com/quanglci/QuangNV-Word-Addin/blob/b2284e0e5db1c19495ffe8612f1738ac362f135d/QUANGNV_V1_HANDOVER.md), [lịch sử dự án đóng băng](https://github.com/quanglci/QuangNV-Word-Addin/blob/ce3f22b4518ef7fac51fb78bde4587273c2ff96c/QUANGNV_PROJECT_STATE.md). Các gói nền và hash cũ giữ tại checkpoint; không ghi đè.
