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

## R46-FormInsert AutoBuild — 16/12/2026
Chủ dự án yêu cầu biên dịch chuẩn, hiệu quả, đơn giản. Gói mới `QuangNV_R46_FormInsert_AutoBuild_TEST.zip` thay quy trình dựng tương tác bằng một lệnh `TAO_EXE.cmd`; tài liệu kiểm thử có sẵn trong kho riêng, chỉ chạy trên bản sao tạm. Giữ các cổng biên dịch, hồi quy và đối chiếu tài nguyên. Mã ứng dụng và tài nguyên in không đổi so với FormInsert TEST. Kiểm tra tĩnh đạt; chưa có kết quả biên dịch Word hoặc bộ cài mới. Mốc chốt PrintSpineFix không đổi.

## R46-FormInsert AutoBuild2 — 16/12/2026
AutoBuild1 đã biên dịch VBA thật thành công nhưng dừng tại bài hồi quy báo cáo thành tích vì mẫu đầu vào cũ có bố cục không khớp mốc R46. Đã lưu log lỗi riêng. Gói `QuangNV_R46_FormInsert_AutoBuild2_TEST.zip` thay mẫu hồi quy bằng bản kiểm thử R46 có bố cục chữ ký cố định; chỉ đổi đầu vào kiểm thử và tên ZIP kết quả, giữ nguyên mã ứng dụng, bộ in và mọi cổng kiểm tra. Chạy `TAO_EXE.cmd`, không chọn tệp thủ công. Chờ kết quả kiểm thử Word, chưa phát hành EXE.

## R46-FormInsert AutoBuild3 — 16/12/2026
AutoBuild2: VBA biên dịch đạt; kiểm thử chuẩn hóa báo cáo thành tích, near-match và bốn loại văn bản đối chứng đều đạt. Kiểm thử hai tính năng mới dừng với COM 40040, chưa xác định thao tác chính xác. AutoBuild3 chỉ sửa phần chèn thể thức mới bằng cơ chế đường kẻ XML đã dùng trong chuẩn hóa, bổ sung kiểm tra theo giao dịch độc lập và log chi tiết. Kiểm thử tính năng mới trước khi chạy đủ hồi quy cũ để giảm thời gian nếu lỗi. Gói `QuangNV_R46_FormInsert_AutoBuild3_TEST.zip` và log lỗi đã lưu riêng. Kiểm tra tĩnh đạt; chưa có EXE, chưa nghiệm thu. Bản chốt và chức năng cũ giữ nguyên.

## R46-FormInsert AutoBuild4 — 16/12/2026
AutoBuild3 native VBA compile đạt; kiểm thử mới dừng ở CHINH_QUYEN/new_header, draw:D (lỗi kiểu dữ liệu VBA). AutoBuild4 bỏ lời gọi trung gian của đoạn tạo đường kẻ trong tính năng mới, thực hiện từng bước ngay trong giao dịch chèn với chẩn đoán cụ thể; cơ chế XML hiện có và toàn bộ mã cũ giữ nguyên. Gói `QuangNV_R46_FormInsert_AutoBuild4_TEST.zip` và log lỗi đã lưu riêng. Chưa nghiệm thu, chưa có EXE; chạy TAO_EXE.cmd, kiểm thử tính năng mới trước và toàn bộ hồi quy sau khi đạt.

## R46-FormInsert AutoBuild5 — 16/12/2026
AutoBuild4 native VBA compile đạt; đường kẻ XML đã tạo và kiểm tra bảo toàn văn bản, định dạng đoạn qua được. Lỗi kiểu dữ liệu tại xác minh hình học. AutoBuild5 tách kiểm tra thuộc tính hình, chuyển kiểu COM rõ ràng, giữ kiểm tra hình học và số lượng đường kẻ. Chỉ sửa phần tính năng mới. Gói `QuangNV_R46_FormInsert_AutoBuild5_TEST.zip` và log lỗi đã lưu riêng. Chưa nghiệm thu, chưa có EXE; chạy TAO_EXE.cmd, kiểm thử tính năng mới trước, đầy đủ hồi quy khi đạt.

## R46-FormInsert AutoBuild6 — 16/12/2026
AutoBuild5 native VBA compile đạt; kiểm tra hình học qua, lỗi kiểu dữ liệu sau đó. Rà soát xác định hai lời gọi InStr dùng chế độ so sánh mà thiếu tham số vị trí bắt đầu. AutoBuild6 sửa và kiểm tra từng dòng vừa chèn ngay trong ô đích. Mã cũ, bộ in và toàn bộ cổng kiểm thử giữ nguyên. Gói `QuangNV_R46_FormInsert_AutoBuild6_TEST.zip` và log lỗi đã lưu riêng. Kiểm tra tĩnh đạt, chưa nghiệm thu hoặc có EXE.

## R46-FormInsert AutoBuild7 — 16/12/2026
AutoBuild6: chủ dự án báo đã chèn được nhưng hộp Nơi nhận và nội dung nhập bị mất dấu. AutoBuild7 thay InputBox bằng MSForms Unicode, thêm ô thẩm quyền ký, chức vụ chọn/tự nhập theo Hành chính/Đảng, họ tên; chèn tại ô phải khối cuối văn bản với định dạng theo quy tắc hiện có. Nếu đã có chữ ký, không ghi đè; để trống thông tin ký để chèn riêng Nơi nhận. Giữ nguyên toàn bộ mã trước phần FormInsert, Ribbon, nguồn in và từ điển; kiểm tra tĩnh đạt. Gói `QuangNV_R46_FormInsert_AutoBuild7_TEST.zip` chứa nguồn và bộ dựng đầy đủ, lưu riêng trên Drive. SHA-256 `28db5e34ef72ebede7c0aa4f0fc98a2d1e8ac055c7818b5a7419fece6456b387`. Chạy `TAO_EXE.cmd` với cổng Unicode, chữ ký, Undo/Redo và toàn bộ hồi quy cũ; chưa có EXE Build7, chưa nghiệm thu. Mốc in đã chốt giữ nguyên.

## R46-FormInsert AutoBuild8 — 16/12/2026
Theo demo đã được chủ dự án đồng ý: biểu mẫu Unicode thêm thể thức đầu/cuối hoặc toàn bộ cho Hành chính và Đảng; cơ quan chủ quản, cơ quan ban hành, loại văn bản, số/ký hiệu, địa danh/ngày hiện tại có thể chỉnh, trích yếu, nơi nhận, thẩm quyền/chức vụ/họ tên. Ghi nhớ lựa chọn gần đây cục bộ theo hệ văn bản. Phó Giám đốc mặc định KT. GIÁM ĐỐC (các chức vụ phó hành chính tương ứng có mặc định, sửa/xóa được); không áp dụng máy móc cho Đảng. Chỉ bổ sung vào bố cục nhận diện an toàn, giữ thành phần đã có; thao tác toàn bộ dùng một UndoRecord. Mã cũ, nguồn in, từ điển, bộ cài nền và các menu ngoài hai menu thêm thể thức không đổi. Đã kiểm tra tĩnh và lưu mã nguồn riêng `QuangNV_R46_FormInsert_AutoBuild8_TEST.zip`, SHA-256 `d77dc657dd97d07d5ca5f3b145ad44597802b2a683c8b670a830c92e1e851d8e`. Chưa có EXE hoặc nghiệm thu native. Chạy TAO_EXE.cmd, giữ toàn bộ kiểm thử cũ và bổ sung Unicode, cơ quan/ngày/trích yếu, mặc định KT., ký bổ sung, không trùng và Undo/Redo toàn bộ. Mốc chốt R46-PrintSpineFix giữ nguyên.

## R46-FormInsert AutoBuild9 — 16/12/2026
AutoBuild8: Word native VBA compile PASS (COMPILE_COMMAND_DISABLED_AFTER_EXECUTE); fixture dừng CHINH_QUYEN/unicode_form, 80041222 (4642). Kiểm thử trước đó gộp nhiều điều kiện, chưa xác định chính xác trường sai. AutoBuild9 dùng tiêu đề cửa sổ ASCII QuangNV (tránh đường dẫn ANSI của VBE), ComboBox editable không tự hoàn thiện, vẫn bắt buộc đối chiếu Unicode từng trường nhập, nhãn, nút và tiêu đề, log mã ký tự nếu sai; bổ sung chẩn đoán trường cơ quan/ngày/thẩm quyền. Không sửa thuật toán chèn hay chức năng khác, giữ toàn bộ cổng kiểm thử. Gói riêng `QuangNV_R46_FormInsert_AutoBuild9_TEST.zip` có cả log Build8, SHA-256 `257408e04cec26e1cd10a2bcb6dd91b9032ca8599695ccc2350d725107cb7303`. Chưa nghiệm thu, chưa có EXE; chạy TAO_EXE.cmd. Mốc in đã chốt giữ nguyên.

## R46-FormInsert AutoBuild10 — 16/12/2026
AutoBuild9 native Word VBA compile PASS; biểu mẫu Unicode và thẩm quyền ký Hành chính đã qua kiểm tra; dừng ở CHINH_QUYEN/full_insert/detail_agency (4650); hàm con trước đó giấu bước COM cụ thể. AutoBuild10 dùng cách ghi ô rỗng đã qua kiểm thử ở lệnh H/N/ký, tìm chính xác phạm vi văn bản trước dấu kết thúc ô khi bổ sung vào ô có nội dung; xác minh đầy đủ văn bản ô và đoạn mới. Trích yếu kiểm tra bảo toàn chính xác thân bài; thêm chẩn đoán bước chèn và đường kẻ. Chạy riêng 12 ca cơ quan, số, ngày, tên loại, công văn, đầu trang đã có (2 hệ); kiểm thử toàn bộ cũ chạy riêng 2 hệ, không dừng chỉ vì lỗi hệ thứ nhất. Cổng đóng gói yêu cầu tất cả đạt, không bỏ kiểm thử cũ. Legacy VBA trước phần FormInsert, form Unicode, Ribbon, nguồn in, từ điển và bộ nền PrintSpineFix giữ nguyên từng byte. Gói riêng `QuangNV_R46_FormInsert_AutoBuild10_TEST.zip` (kèm log Build8/9), SHA-256 `fb20ddf7b71b9c954ce31f1be446b4b800d44719c1c96a34500798899cbe5823`. Kiểm tra tĩnh đạt; chưa chạy Word native Build10 hoặc tạo EXE. Chạy TAO_EXE.cmd, gửi ZIP kết quả. Không thay mốc đã chốt.

## R46 AutoBuild10Label — 16/12/2026
Chủ dự án yêu cầu đổi nhãn `Thêm thể thức văn bản` thành `Thêm Quốc hiệu, tiêu ngữ`. Đã đổi đúng nhãn qnv46InsertHead ở cả customUI.xml và customUI14.xml; không đổi các chức năng, mã VBA hay kiểm thử Build10. Gói đầy đủ riêng `QuangNV_R46_FormInsert_AutoBuild10Label_TEST.zip`, SHA-256 `639ebf3574b2ca77e39cf38fd07247d4e04481c7764cb0b0520dbd439bb8d8b1`. Chưa có kết quả Word native Build10; nếu đang chạy Build10 giữ nguyên lần chạy, tích hợp nhãn khi đóng gói bản kế tiếp, không buộc biên dịch lại riêng chỉ vì nhãn. Mốc in giữ nguyên.

## R46 FormInsert AutoBuild11 — 16/12/2026
Áp dụng cả chèn đầu, cuối và toàn bộ văn bản Hành chính/Đảng: sáu tiêu đề Unicode riêng trong biểu mẫu; nhãn cơ quan theo hệ; danh sách loại văn bản viết thường theo kiểu tiêu đề; bỏ ô nhập số/ký hiệu, tự tạo dòng số để trống số ban hành cho hệ thống ký số, mã loại và ký hiệu cơ quan gợi ý theo lịch sử nhận diện đầu trang cùng cơ quan hoặc viết tắt dự kiến khi chưa có lịch sử. Không ghi đè số đã có. Giữ tên Ribbon đã yêu cầu. Mã VBA cũ trước phần FormInsert và nguồn in đã chốt giữ nguyên; kiểm tra tĩnh và SHA-256 đạt. Gói mã nguồn và bộ dựng đầy đủ `QuangNV_R46_FormInsert_AutoBuild11_TEST.zip`, SHA-256 `9ce6bbbe75be033811be9361e9704b79669f23c79b9aee6d9cc14dc93c3a6819`, lưu riêng trên Drive. Cổng kiểm thử 14 ca chi tiết, 6 tiêu đề, giữ toàn bộ hồi quy trước. Chưa chạy Word native AutoBuild11, chưa có EXE hoặc nghiệm thu. Chạy TAO_EXE.cmd, gửi ZIP kết quả. Không thay đổi mốc in đã chốt, V2 hoặc R47.

## R46 FormInsert AutoBuild12 — 16/12/2026
Theo yêu cầu chủ dự án: viết tắt theo cụm tên cơ quan (TYT, BVĐK, TTYTKV, v.v.), ưu tiên mã lịch sử đã nhận diện cùng cơ quan, dự phòng chữ đầu tên mới; công văn hành chính khi chưa có mã bộ phận thêm -... và tô vàng đúng ba chấm, ký hiệu chưa biết dùng ...; số ban hành vẫn để trống. Ngày ban hành mặc định trống, lựa chọn ngày hiện tại hoặc tùy chọn ngày/tháng/năm qua các ô chọn độc lập (không OCX lịch); địa danh vẫn cần nhập. Cả Hành chính và Đảng. Ribbon Tiện ích văn bản đổi thứ tự Ngắt trang, Thêm ký tự đặc biệt, Xóa màu soát lỗi, Thêm Quốc hiệu tiêu ngữ, Thêm Nơi nhận người ký; không đổi callback hay biểu tượng. Mã cũ trước FormInsert và nguồn in đã chốt giữ nguyên từng byte. Kiểm tra tĩnh/manifest đạt, 18 ca độc lập và toàn bộ hồi quy giữ nguyên trong cổng Word native. Mã nguồn và bộ dựng đầy đủ `QuangNV_R46_FormInsert_AutoBuild12_TEST.zip`, SHA-256 `4f19787910d46cd059523b567794229b4c3f5fbf3ed518c9fb0d680c1c90b885` đã lưu riêng trên Drive; chưa kiểm tra Word native hoặc tạo EXE. Chạy TAO_EXE.cmd, gửi ZIP kết quả. Không đổi mốc chốt, V2 hoặc R47.
