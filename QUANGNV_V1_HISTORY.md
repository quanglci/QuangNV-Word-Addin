# QuangNV Word V1 1.0.8 · Sổ đối chiếu phiên bản

Cập nhật 16/12/2026. Mốc đang dùng là R46-test6 / build22. [Mở hồ sơ hiện hành](QUANGNV_V1_HANDOVER.md) · [Checkpoint](QUANGNV_V1_CHECKPOINT.json) · [Bảng SHA-256 bộ cài](QUANGNV_V1_BUILDS.json)

## Cách đọc

Mỗi dòng mô tả công việc ở mốc đó. Một bản đã đóng gói có thể vẫn chờ nghiệm thu Word. Xem trạng thái mới nhất trong sổ hiện hành. Các mã R thuộc V1. D040 và D041 là đầu vào từ dự án từ điển. V2 có hồ sơ riêng.

- [Sổ gốc đến R14](https://github.com/quanglci/QuangNV-Word-Addin/blob/af37081ddf1a0f0b9c16555c7b434eb72f9e2fde/QUANGNV_V1_HANDOVER.md) và [checkpoint cùng thời điểm](https://github.com/quanglci/QuangNV-Word-Addin/blob/af37081ddf1a0f0b9c16555c7b434eb72f9e2fde/QUANGNV_V1_CHECKPOINT.json) giữ các mốc trước R11, các quyết định về thể thức, mẫu, in và phát hành. Đọc như tài liệu lịch sử.
- Nguồn phục dựng R11–R28 được đối chiếu theo từng thẻ. Thứ tự cha con của các commit phục dựng không chứng minh thứ tự phát hành. Phải đối chiếu cả biến thể.
- Hồ sơ gói khôi phục R14–R28 ghi nhận 17/17 bộ cài đóng gói lại trùng SHA-256 từ đầu ra biên dịch đã lưu. Chưa xác minh biên dịch sạch từ đầu cho mọi bản.

## Lịch sử thay đổi

| Mốc | Thay đổi và bằng chứng |
|---|---|
| R11 | Hoàn thiện chữ ký. Có gói nguồn Compact và thẻ phục dựng. |
| R12 | Điều chỉnh chất lượng in. Cần phân biệt mô phỏng với đối chiếu bản in giấy. |
| R13 WriterFix | Nền đóng gói để khôi phục các bản sau. Giữ gói Compact riêng. |
| R14 Integrated | Xử lý in hai lượt, trang ngang dọc xen kẽ, chuẩn hóa và ngắt trang. Sổ cũ dừng ở chờ biên dịch. Đợt sau đã có EXE. |
| R15 BreakFix | Sửa xóa ngắt trang. Còn phản ánh phải chọn đoạn. |
| R16 Caret | Xóa ngắt theo vị trí con trỏ. Người dùng xác nhận thao tác được. |
| R17 Labels | Đổi nhãn lệnh ngắt phần và thông tin số tờ in. Có bộ cài riêng. |
| R17 Symbols Icons | Quản lý ký tự hay dùng và biểu tượng nhóm Ribbon khi thu nhỏ. Thẻ R17 trỏ đến biến thể này. Lưu riêng các bản thử UI, UI2, Symbols. |
| R18 WordSymbols | Lấy ký tự từ Word và quản lý danh sách. Còn lỗi đọc ký tự. |
| R19 SymbolFix | Sửa nhận diện ký tự. Người dùng vẫn gặp lỗi nhận diện khi chèn từ Word. |
| R20 SymbolPicker | Thay cách chọn ký tự. Người dùng xác nhận thêm được. |
| R21 CompactMenu | Thu gọn menu bằng XML Ribbon, giữ VBA và DLL của R20. |
| R22 QuickGrid | Bảng chọn nhanh, mục hay dùng và cài đặt. Nền Word để gộp soát lỗi vào AI. |
| R23 D040 | Thử nút Soát tiếng Việt riêng. Luồng mở HTML gây bất tiện. |
| R24 D040 | Thử duyệt trong Word. Giữ làm mốc so sánh. |
| R25 AI | Quay về nền R22, gộp Offline vào Soát lỗi bằng AI. Không nối tiếp giao diện nút riêng R23–R24. Bản thử trong Word được lưu riêng. |
| R25.1 | Bảo vệ cụm “chuyển sang”. Có bộ cài và thẻ riêng. |
| R26 | Mở rộng ngữ cảnh và nhận diện lỗi Telex. |
| R27 | Chỉ mục cặp từ và dữ liệu D041. |
| R28 | Ưu tiên cụm đã đối chiếu với nguồn Hoàng Phê. Bản vá tô từng tiếng còn tách riêng ở mốc này. |
| R29 | Điều chỉnh ba tệp dữ liệu Offline, giữ VBA, DLL và Ribbon. Còn tô theo cụm. |
| R30 | Giảm xung đột trong nhóm âm dễ lẫn. Mô phỏng đạt 60/68 cặp điều chỉnh, không báo trên 68 câu đối chứng của nhóm này. |
| R31 → R31-build1 → R31-test1 → R31-field1 | VBA Offline ưu tiên cụm dài, tô tiếng khác đáp án, 105 mục ngữ cảnh. Có gói biên dịch, kết quả đọc lại Word, bộ cài TEST và đối chiếu ảnh. |
| R32-build1 → R32-data1 → R32-test1 | 111 quy tắc và 40 cụm bảo vệ trong bước đầu. Rà lại dữ liệu, giữ mã VBA giữa bước build và data. Đã đối chiếu kết quả biên dịch Word và đóng gói. |
| R33-test1 | Sinh và xếp hạng quy tắc từ ngữ liệu, đối chiếu từ điển. Giữ VBA R32. Dựng lại trùng mã băm. |
| R34-test1 | Giữ bảng R33, thêm 136 mục đơn, 1.311 cặp, 677 cụm ba tiếng, 686 cặp bảo vệ. Tổng 2.810 mục. Dựng lại trùng mã băm. |
| R35-dev1 | Mốc phát triển sau R34. Lọc 179 mục trùng và 2 xung đột, thêm 413 trường hợp lặp ký tự. Tập chọn ngưỡng tăng từ 477 lên 483/989. Đã chuyển sang TEST. |
| R35-test1 | Dựng lại từ nguồn riêng và nền R32 theo hồ sơ kỹ thuật. Chỉ đổi dữ liệu Offline và phiên bản mẫu. Bảng dùng 1.999.890 byte, còn 110 byte. Chưa ký số, chưa nghiệm thu Word, không OTA. |
| R36-dev1 | Lọc 22 cặp trùng gợi ý và mức cảnh báo, thêm 16 dạng lặp ký tự. |
| R36-test1 | Cùng nguồn sản phẩm với dev1. Bổ sung đối chiếu 38 thành phần và kiểm tra tên riêng. |
| R37-dev1 | 28 cặp được rút gọn sau kiểm tra chỉ mục, thêm 71 trường hợp đặt dấu. |
| R37-test1 | Giữ mã sản phẩm dev1, bổ sung đối chiếu gói và 32 câu đúng. |
| R38-dev1 | Thử ngữ cảnh mới, mất một đáp án XQuAD âm đầu. |
| R38-dev2 | Giới hạn bảo vệ cụm từ, giữ đủ đáp án cũ trong 20 nhóm. |
| R38-test1 | Dữ liệu dev2, thêm mô phỏng theo vị trí, kiểm tra và bàn giao. |
| R39-print1 | In cùng khổ một tập, chọn tờ kéo trước theo trang. |
| R39-clear1 | Xóa màu có dấu của QuangNV toàn văn bản. |
| R39-word1 | Cân đối hai khối đầu văn bản, TTYT và UBND. |
| R39-offline1 | Bổ sung quy tắc ngữ cảnh, gõ nhầm, kiểm tra 20 nhóm. |
| R39-offline2 | Dò từ và cụm lặp riêng, chỉ đánh dấu. |
| R39-build1 | Gói tạo TEST bằng Word Windows, chờ kiểm tra bản biên dịch. |
| R39-build2 | Sửa đường dẫn khi gọi csc sau 11 lỗi CS1504, chờ chạy lại trên Windows. |
| R39-classic1 | Trở lại gói biên dịch nhỏ, nhận kết quả trong một ZIP. |
| R39-classic2 | Kiểm tra ZIP nhận lại và chuẩn bị bước đóng gói EXE riêng. |
| R39-test1 | Đã đối chiếu kết quả Word và C#, đóng gói và khôi phục EXE Universal TEST. |
| R40-ui1 | Chuyển nút xóa màu và dùng hồ sơ máy in đã hiệu chỉnh. |
| R40-word1 | Chuẩn hóa tiêu đề, căn trích yếu và xác minh đổi tên cơ quan. |
| R40-proof1 | Kiểm thử Offline và xử lý từng vị trí lỗi lặp. |
| R40-build1 | Hai gói biên dịch Windows, chờ kết quả thực tế. |
| R40-repack1 | Khớp thứ tự tài nguyên khi phục hồi bằng Python. |
| R40-test1 | Đã kiểm tra EXE, nguồn và khôi phục đúng bản Windows. |
| R41-print1 | Bỏ mặt đệm đầu lượt hai cho bản in thủ công lẻ, 1 trang/mặt. |
| R41-build1 | Khôi phục hai bộ biên dịch, chờ kiểm thử Windows và giấy. |
| R41-test1 | Đối chiếu bộ cài với kết quả Windows. Nhận phản hồi chiều mặt sau trang ngang. |
| R42-layout1 | Sửa chiều mặt sau của cặp trang ngang. |
| R42-build1 | Đồng bộ hướng từ gáy giữa bản in và xem trước, đóng gói cho Windows. |
| R42-test1 | Khớp bộ cài Windows, kiểm tra chiều mặt sau XPS trên x86 và x64. Chờ in giấy. |

## R42-test1 · Bộ cài Windows đã xác minh · 14/12/2026

Đã nhận GUI_LAI_R42.zip. Bộ cài `QuangNV_Setup_1.0.8_R42_Universal_TEST.exe` có 54.481.920 byte và SHA-256 `8f9143eb65684fba64add8cfebabac8e9b0e87836bd8b4778bb512a0f2a4337b`, trùng với SHA256.txt và Build.log trên máy người dùng.

- Nhật ký x86 và x64 đều đạt R42_LANDSCAPE_PAIR_PASS và R42_XPS_BACK_ROTATION_PASS. Kiểm tra thứ tự in từ 1 đến 1.000 trang cũng đạt. Ứng dụng được biên dịch với 6 cảnh báo CS0618 về FormattedText.
- Đã kiểm 49 đầu vào, 19 mã băm đầu ra, 8 mô-đun, 5 biểu mẫu và 38 tài nguyên. Hai tệp thay đổi so với R41 là QuangNV.Home.dll và QuangNV.dotm. Kiểm tra độc lập trên mô hình gồm 16.380 tổ hợp hướng và 5.070 trường hợp ghép tờ.
- Mốc nguồn riêng `a40627b4f9f7f4af80958eddfbd8c9f343acb393`. Mã SHA-256 gói `QuangNV_R42_TEST_Source.zip` là `a97c2017dd37653586714e905e57e7d2a275ba19dca64f2acc79473910583011`. Đã kiểm Git, khôi phục từ bản nền và đầu ra Windows, đối chiếu từng byte của EXE và đọc lại tệp đã lưu. Gói chứa đủ 3/3 mốc R42 trong 70 thẻ có mã nguồn và bảng ánh xạ 31 bộ cài. Phạm vi các bản cũ theo hồ sơ kiểm kê.

**Nghiệm thu giấy đang chờ kết quả.** In trong Word với hai mặt thủ công, một trang/mặt, A4 tự động. Thử cặp 9–10 và lật theo gáy trái. Hai mặt ngang đạt khi đọc được cùng hướng mà không phải xoay lại tập giấy. Sau đó kiểm tra đủ 11 trang với một lần nạp lại. Chưa ký số, chưa phát hành OTA.

## R42-build1 · Chiều trang ngang theo gáy · 14/12/2026

Người dùng báo khi in hai mặt thủ công, trang 10 ngược chiều so với trang 9 và 11. Tiêu chí nghiệm thu là **lật tờ 9/10 theo gáy và đọc được cả hai mặt cùng hướng**. Trang ngang ưu tiên đầu trang về gáy trái của văn bản. Cần kiểm tra trên máy và với chiều lật thực tế.

- R42-layout1 (`1745cb1649a3484e6524e88302082f7b03ab25d6`) xử lý mặt sau cặp ngang trong luồng in và xem trước.
- R42-build1 (`d17021d4d3e1cb577884e6e193458d32fc03511e`) xác định mặt theo tờ đã ghép, kể cả một trang ngang đứng riêng và in phạm vi tùy chọn. Với chế độ hai mặt thủ công, 1 trang/mặt, A4/A5 tự động, chương trình dùng hướng nạp dọc. Ở mẫu 11 trang, lượt đầu vẫn là 10, 8, 6, 4, 2, lượt hai là 1, 3, 5, 7, 9, 11. Chỉ trang 10 nhận thêm phép xoay 180°. Nạp lại nguyên tập một lần.
- Mô phỏng 16.380 tổ hợp hướng và hiệu chỉnh, chạy lại 5.070 trường hợp thứ tự in. Trên hai PDF dùng để in ngay, ảnh trang 10 khớp phép xoay 180° so với R41 và ảnh 10 trang khác trùng bản trước. Gói Windows có phép thử XPS bằng dấu góc ở hai hướng hiệu chỉnh, chờ kết quả khi chạy gói trên Windows.
- Nguồn và bản biên dịch giữ riêng. Gói chính `QuangNV_R42_Tao_EXE_TEST.zip` có SHA-256 `4f041c2d48d416660bde9277cce4875fc3acc327fd9b45a052fbe0680db6a2aa`. Gói nhỏ `QuangNV_R42_Bien_dich.zip` có SHA-256 `f93f2e45a8c5f23550237e30bf3879163796edd495c8387b2c0202b345b65f25`. Gói `QuangNV_R42_Source.zip` có SHA-256 `3d2ed690dfe03b275a46b2cd444ac7a1c0c770ddf60a06040414ab886b29405c`. Đã lưu 2/2 mốc R42. Kiểm tra lại bộ cài sau khi nhận `GUI_LAI_R42.zip`.

Đóng Word, giải nén gói chính và chạy TAO_R42.cmd. Thử riêng trang 9–10 với khổ tự động, sau đó thử toàn bộ 11 trang trên cùng máy, khay và cách lật như lần trước. Ghi nhận chiều mặt trước, mặt sau và số lần nạp lại. Bản R42 đang ở bước tạo EXE trên Windows và thử in giấy.

## R41-test1 · Kết quả bộ cài Windows

Đã nhận GUI_LAI_R41.zip và dựng lại QuangNV_Setup_1.0.8_R41_Universal_TEST.exe đúng SHA-256 `2624d31feceaa9902881a8fe46f69219d20f46d814eed9f9edf50d6e527646fd`. Đã kiểm 38 tài nguyên, trong đó 36 trùng R40. Nhật ký kiểm thử x86 và x64 đạt, có cảnh báo CS0618. Thẻ nguồn riêng `e59e18ff9fdc2ef3fb7036f658ccac7f50755669`. Gói QuangNV_R41_TEST_Source.zip đã được khôi phục và đối chiếu. R41-test1 là bộ cài gần nhất có mã băm Windows được xác minh. Ghi nhận phản hồi về chiều trang 10 dẫn tới R42.

## R41-build1 · 14/12/2026

Phản hồi R40 về in hai mặt thủ công sai thứ tự với 11 trang A4, 8 dọc và 3 ngang. Mô phỏng tái hiện lệch cả 5 cặp nếu máy bỏ mặt trắng đầu lượt hai. Chưa có xác nhận nguyên nhân trên giấy.

- R41-print1 (`217f87ecadb91f9251012ef2237d8473954c1d37`) áp dụng cho một bản thủ công, một trang mỗi mặt, số trang chọn lẻ từ 3 trở lên. Với mẫu 11 trang, lượt đầu in 10, 8, 6, 4, 2. Nạp lại nguyên tập một lần lên giấy mới cùng khổ, tờ có trang 2 vào trước. Lượt hai in 1, 3, 5, 7, 9, 11. Cần máy kéo tờ cuối lượt đầu trước và còn giấy mới trong cùng khay. Tắt đảo thứ tự. Giữ hồ sơ hiệu chỉnh. Hàng đợi Canon LBP2900 A4 dọc chưa có hồ sơ dùng mặc định thử nghiệm mặt trắng lên, đầu trang trước. Máy khác chưa có hồ sơ vẫn có thể cần chọn chiều. Chưa kiểm tra trên máy thật.
- R41-build1 (`28f44b379f8b55dd91a7c9a69876fe6018ad8b1b`) giữ nguyên VBA, Ribbon, từ điển, chế độ một mặt, tự động và cách ghép nhiều bản. Mô phỏng độc lập 2.535 lựa chọn trang với hai chế độ giữ và bỏ mặt trắng. Kiểm tra mô phỏng 38 tài nguyên. Đã khôi phục nguồn riêng gồm 66 thẻ, đủ hai mốc R41 và 29 ánh xạ bộ cài cũ. Hai ZIP tạo lại trùng từng byte. Chưa biên dịch Windows, chưa OTA. R40-test1 là EXE gần nhất đã xác minh.

**Tệp riêng và SHA-256**

- QuangNV_R41_Tao_EXE_TEST.zip — `a71eb3fa0cf2bfa31d3110dd8616a9a68503daea26a9026cd96c438eeb4df5fc`
- QuangNV_R41_Bien_dich.zip — `cdc82b42eb58383d25c4eb2aff73a032e3553e905f6e3d715317e6f6aff3b76a`
- QuangNV_R41_Source.zip — `e8f35424d4809ba120d3e373f6720776593c8463d6bbf3a61068a90871f6efd1`

Trên Windows giải nén gói tạo EXE, đóng Word và chạy TAO_R41.cmd. Đối chiếu GUI_LAI_R41.zip với nguồn trước khi nâng mốc TEST. Thử tài liệu 5, 11 và 12 trang trước khi in số lượng lớn. Không đưa tài liệu người dùng lên kho công khai. Phạm vi nguồn các phiên bản cũ vẫn còn khoảng trống.

## R40-test1 · 14/12/2026

Đã xác minh bộ cài `QuangNV_Setup_1.0.8_R40_Universal_TEST.exe` (54.477.312 byte) và đọc lại cả EXE lẫn gói nguồn riêng. SHA-256 bộ cài `6efdf93efb0cc41b5213feac221be7dc1a7c4ae539746b02d61d6570b857beb1` trùng kết quả Windows. Nếu đã cài đúng bản này thì không cần cài lại.

- R40-repack1 (`ee86174a34d3add9c90672ffd84290faf71fbe5d`) đồng bộ thứ tự ghép ba tài nguyên của công cụ phục hồi Python với Windows. Giữ nguyên mã ứng dụng R40-build1.
- R40-test1 (`6a7901f728f8126f85ff42c46f0b61453008d6c2`) kiểm 49 đầu vào, 19 mã băm đầu ra, 8 mô-đun đọc lại và 38 tài nguyên. Có 35 tài nguyên giữ nguyên so với R39. Ba tệp thay đổi là QuangNV.Home.dll, QuangNV.dotm và vi_rules.tsv. Nhật ký kiểm thử x86 và x64 đạt. Còn cảnh báo CS0618 về FormattedText.
- Gói nguồn riêng `QuangNV_R40_TEST_Source.zip` có SHA-256 `128bda4b38c385471b14eed2b87131821a48f08515f4e6fb3e019604f6c99311`. Bên trong có 64 thẻ nguồn, đủ 6/6 mốc R40 và bảng đối chiếu 29 bộ cài. Đã kiểm Git và phục hồi R38, R39, R40 dùng đầu ra biên dịch lưu sẵn. R40 khớp từng byte. Chưa xác minh đủ mọi phiên bản cũ. Xem BAN_GIAO_R40_TEST.md trong gói để khôi phục.
- Mô phỏng so với R39 cải thiện gợi ý đúng VSEC từ 1.608 lên 1.613 trên 3.341 lỗi, XQuAD đổi phụ âm từ 605 lên 681 trên 1.196 lỗi. Còn cảnh báo nhầm. Kiểm tra 3.840 phương án ghép mặt và hai mẫu. Chờ thử Word sau cài, sửa bằng AI thực tế và in giấy. Hồ sơ máy in khớp dùng một lần nạp lại và bấm Tiếp tục in. Cấu hình chưa khớp vẫn cần chọn thủ công. Chưa ký số, chưa OTA.

## R40-build1 · 14/12/2026

Đã lưu 4 mốc nguồn R40 và hai gói biên dịch Windows. Chưa có EXE R40 đã xác minh. R39-test1 vẫn là bộ cài gần nhất đã đối chiếu. Không OTA. Giữ riêng nguồn và các tệp kết quả.

- R40-ui1 (`f47246d1964dad5f56366950b303c75577bb1be7`) Đưa nút xóa màu vào dòng 3 Tiện ích văn bản, bỏ nút trên Home. Dùng lại thứ tự hiệu chỉnh cho máy in có cấu hình khớp. Chưa kiểm tra Windows.
- R40-word1 (`cb973e0539d757f4eba0c7707afefacac2f73fe0`) Xác minh đúng thay đổi tên cơ quan trước bước vẽ kẻ. Căn trích yếu, xử lý dòng lẻ không đổi cỡ chữ và giữ dấu chấm Kính gửi.
- R40-proof1 (`7f42279a56f5e57af4effab9536a80e5d6524d01`) 79.724 quy tắc Offline. So sánh mô phỏng VSEC đạt 1.613 so với 1.608, phụ âm 681 so với 605. Bổ sung kiểm tra ngữ cảnh từng chỗ lặp cho cặp đã được AI xác minh.
- R40-build1 (`9cb69ec3286da87d1354a91cf1721feb24ca3c47`) Gói Windows tự tạo EXE TEST và gói biên dịch nhỏ. Kiểm tra biên đoạn, điều kiện lặp, hai XML và 38 tài nguyên mô phỏng. Chờ Word thật.

**Cách tạo bản TEST** — Dùng QuangNV_R40_Tao_EXE_TEST.zip, đóng Word, giải nén toàn bộ rồi chạy TAO_R40.cmd. Khi thành công thư mục kết quả sẽ chọn EXE R40. Nếu không tải được gói chính, dùng QuangNV_R40_Bien_dich.zip và BIEN_DICH_R40.cmd để biên dịch như R39. Cả hai quy trình cần lưu riêng GUI_LAI_R40.zip để tiếp nhận, đối chiếu và lưu bằng chứng. Trường hợp dừng kiểm tra LOI_R40.zip hoặc Start.txt. Không chạy bộ cài nền trong Bo_dich.

**Kết quả mô phỏng so với R39** — Số gợi ý đúng trên VSEC tăng từ 1.608 lên 1.613 trong 3.341 lỗi. XQuAD biến đổi phụ âm tăng từ 605 lên 681 trong 1.196 lỗi. Tập bỏ dấu giữ 556/1.202. Không phát sinh cảnh báo mới trên câu đối chứng đã kiểm tra, vẫn còn cảnh báo cũ. Mô hình kiểm tra ngữ cảnh khớp 7 vị trí lặp và giữ hai ví dụ đúng. Mô phỏng ghép trang đạt 3.840 trường hợp và 2 mẫu cụ thể. Chưa nghiệm thu trực tiếp trong Word, qua AI hay in giấy. Máy chưa có hồ sơ hiệu chỉnh phù hợp vẫn cần chọn cách nạp thủ công. Kiểm phần đầu công văn ngay lượt chuẩn hóa đầu và so với lượt hai.

**Khôi phục** — Gói nguồn riêng có 62 thẻ có tệp nguồn, 28 ánh xạ bộ cài cũ. Đã kiểm tra git fsck, khôi phục R39 và dựng lại hai gói R40 khớp từng byte. Xem R40/BAN_GIAO_R40.md và restore.sh. Chưa xác nhận đủ nguồn cho toàn bộ phiên bản lịch sử.

- QuangNV_R40_Tao_EXE_TEST.zip — SHA-256 `eaa98f0bbd7103fa5e6c7511cc68ea6287494db547962f989fabbf3fc6fd0728`
- QuangNV_R40_Bien_dich.zip — SHA-256 `5c116c2818968b8d542bbc3ff7bdb821ba1ea95f49b80f95ded069d371546269`
- QuangNV_R40_Source.zip — SHA-256 `e9706f820673b21fbe9d1cac5eda83b83249b98a710519d4a2b566b4dc53fbf0`

## R39-test1 · 14/12/2026

Đã đóng gói riêng **QuangNV_Setup_1.0.8_R39_Universal_TEST.exe** (54.403.584 byte) từ kết quả biên dịch Word và C# của R39-classic1, bằng quy trình R39-classic2. Giữ nguyên mã chức năng. Đây là TEST chưa ký, chưa phát hành OTA. Các mục chờ ZIP dưới đây ghi lại lịch sử trước khi có kết quả này.

- SHA-256 EXE `7eecfbfe9f494c1722c8c245f7a3e3584f8b1a4de2e898182808ab94bbd64e7b`.
- Thẻ nguồn riêng R39-test1 tại `3842fe917aa1ec0d8a9c8c8923675ced78b95a96`. Gói QuangNV_R39_TEST_Source.zip có SHA-256 `2268fed6a440922d74d85b0a79d6ab55e9b5fc658c8e43db577c6c461443519b`.
- Đã đối chiếu 43 đầu vào, 17 mã băm đầu ra, 8 mô-đun VBA xuất lại và 5 biểu mẫu. Các tệp FRX chỉ khác thời điểm cập nhật. Nhật ký xác nhận biên dịch Word và kiểm tra COM. Bài tự kiểm tra x86 và x64 đều đạt, mỗi nền tảng có 6.000 kế hoạch in và 8.190 mẫu nạp giấy.
- Kiểm đủ 38 thành phần của EXE. Giữ 35 thành phần của R38, thay QuangNV.Home.dll, QuangNV.dotm và vi_rules.tsv. Kiểm thử độc lập 3.840 trường hợp ghép mặt và hai mẫu cụ thể. Bộ quy tắc Offline có 78.807 dòng.
- Đã đọc lại EXE và gói nguồn, kiểm SHA-256, git fsck, 58 thẻ có tệp nguồn và ánh xạ 28 bộ cài R14–R39. Tái tạo EXE khớp từng byte bằng nền R32, R38 và đầu ra biên dịch đã lưu. Xem restore.sh và R39/Release trong gói riêng. Chưa xác nhận đủ nguồn cho mọi phiên bản lịch sử.

**Tiếp theo** — Nghiệm thu trên bản sao trong Word sau cài. Kiểm tra bảng tên cơ quan và quốc hiệu, UBND hai dòng, soát Offline, xóa màu có dấu của QuangNV trên cả tài liệu và in hai mặt thủ công. Với 11 trang cùng khổ, một trang mỗi mặt, nạp lại cả tập một lần và chọn đúng tờ máy kéo trước. Kiểm tra cặp 1/2 đến 9/10 và 11/trắng, kể cả các trang ngang xen dọc. Chưa có kết quả in giấy hay nghiệm thu Word 32/64 bit. Không thay đổi V2.

## R39-classic2 · 14/12/2026

Theo yêu cầu chủ dự án, quay về cách biên dịch rồi gửi kết quả như R32. Dùng QuangNV_R39_Bien_dich.zip (607.979 byte) và BIEN_DICH_R39.cmd. Bước Word vẫn dùng trình biên dịch của R32 với mã phiên bản mới. R39 đổi cả Ribbon và in nên cần thêm bước C# trong cùng lần chạy. Không kèm bộ cài nền. Giữ nguyên năm nhóm chức năng của R39-build2.

- R39-classic1 (`1c08d8e5782b527360247c1cb8ba32b5cd799860`) tạo gói nhỏ, kiểm 43 đầu vào và thu kết quả biên dịch. Gửi riêng GUI_LAI_R39.zip, hoặc LOI_R39.zip nếu lỗi. Nếu chưa có ZIP, lấy Start.txt.
- R39-classic2 (`5f4d0767aec44ba3ca59ff0be6607a10e20be1e1`) tách công cụ tiếp nhận và đóng gói EXE TEST. Đã thử phát hiện ZIP lỗi cũ chỉ có hai tệp và mô phỏng kiểm tra 38 tài nguyên. Sau khi nhận kết quả mới, đối chiếu nguồn xuất lại, nhật ký, DLL và mẫu Word trước khi đóng gói. Không chạy tệp nhận lại. Xem R39/Classic/BAN_GIAO_R39_CLASSIC.md trong kho riêng.

Chưa nhận kết quả Windows mới, chưa có bộ cài R39 được xác minh. R38 vẫn là EXE gần nhất đã đối chiếu. Chưa nghiệm thu in giấy và Word 32/64 bit, không OTA.

## R39-build2 · 14/12/2026

R39-build1 dừng ở bước 2/4 trên Windows. Nhật ký ghi 11 lỗi CS1504, cả 11 tệp đều có trong Bo_dich\\Home. Chưa chạy đến Word và chưa tạo bộ cài R39.

Mốc riêng R39-build2 (`15a32a432c539e647742355311c7535927788b3e`) dùng đường dẫn tuyệt đối theo vị trí trình tạo, kiểm tra từng tệp trước khi gọi csc và đặt thư mục làm việc của csc tại thư mục mã Home. Gói QuangNV_R39_Build2_TEST.zip có đủ 36 tệp đầu vào khớp SHA-256. Chỉ Build39.cs thay đổi trong nhóm này. Giữ nguyên mã chức năng, VBA và từ điển. Đã đối chiếu 11 tên trong nhật ký và mô phỏng bốn đường dẫn Windows.

Giải nén riêng, đóng Word, chạy TAO_R39.cmd và đối chiếu GUI_LAI_R39.zip mới. Chưa xác nhận biên dịch trên Windows, chưa in thật. EXE gần nhất đã kiểm tra vẫn là R38. Chưa có bản OTA.

## R39-build1 · 14/12/2026

Đã nhận lệnh sửa 5 nhóm sau khi chủ dự án báo XONG. Tiếp tục từ mã riêng R39-build1 (`d9afd5906c7f956e68c39b224f70dbd79b18f9c8`). Bộ cài đã đối chiếu gần nhất là R38-test1. Gói tạo TEST trên Windows đã chuẩn bị, chưa có EXE R39 xác nhận, chưa nghiệm thu Word hay in thật. Không phát hành OTA.

- In thủ công cả tập cùng khổ, một lần lật nếu khay đủ chỗ. Chọn theo tờ máy kéo trước kể cả máy lưu cấu hình. Với 11 trang dọc và ngang, giữ các cặp 1/2 đến 9/10 và 11/trắng. Cần tắt bỏ trang trắng và đảo thứ tự trên máy. Mô phỏng 3.840 tổ hợp và hai trường hợp cụ thể.
- Bảng hành chính hai ô căn hai mép, đo lại dòng thực. Giữ tên đủ nếu vừa, rút gọn Trung tâm Y tế khu vực thành TTYT KHU VỰC trong tên cơ quan ban hành nếu cần, sau đó mới chia hai dòng. UBND có mẫu hai dòng. Không tự xóa đoạn cấp trên không xác định.
- Xóa màu soát lỗi trên hai thẻ, chỉ xóa màu trùng dấu QuangNV còn nhận biết, kể cả nền xanh nhạt. Kiểm tra Ctrl+Z và màu tự tô khi thử thật.
- Offline bổ sung 15.072 mục xét ngữ cảnh, gõ nhầm và bảo vệ. Giữ nguyên nội dung. Mô phỏng trên 20 nhóm không mất đáp án cũ. VSEC khớp 1.608/3.341 so với 1.604, cả hai còn 183 gợi ý ngoài đáp án. Mô phỏng chỉ vị trí có dò gần đúng đạt 1.890 so với 1.889. Dò lặp riêng phát hiện một cụm cần xem lại trên 2.890 câu đích. Không cộng các phép đo này với nhau.

Gói riêng QuangNV_R39_Tao_bo_cai_TEST.zip dùng TAO_R39.cmd trên Windows có Word, biên dịch C# và VBA, kiểm tra mã đọc lại và tạo EXE riêng khi đủ điều kiện. Không đổi bảo mật, không tự cài. Cần đối chiếu GUI_LAI_R39.zip cùng bộ cài thực trước khi cập nhật sổ EXE. Giữ cấu hình và chức năng đã ổn định. Xem SHA-256, mã các thẻ và trạng thái ở checkpoint.

## R38-test1 · 14/12/2026

Đã đóng gói bản TEST riêng từ R37-test1 qua R38-dev1 và R38-dev2. Chỉ cập nhật bảng Offline và phiên bản mẫu. VBA, Ribbon và 36 thành phần ngoài bảng và mẫu giữ nguyên. Nhánh Offline chỉ đánh dấu. Chưa nghiệm thu Word Windows 32/64 bit, chưa ký, không OTA. Ảnh ngày 14/12 không hiện phiên bản. R33 vẫn là mốc người dùng đã xác nhận thử.

Thuật toán tạo bảng xét nhóm thời gian, trạng thái, cụm ba tiếng và các âm dễ lẫn. Chọn thủ công một số nhóm theo loại lỗi quan sát được. Tập học và từ điển không nhập văn bản người dùng. Lọc 1.681 cặp trùng gợi ý khi xét riêng cặp. Thêm 1.356 mục cần xem lại và 228 mục bảo vệ. Bảng còn 1.026 byte trống.

| Phép đo mô phỏng | R37 | R38 |
|---|---:|---:|
| Bản chép cũ, đúng vị trí và đáp án | 32/42 | 38/42 |
| Bản chép cũ, chỉ xét vị trí khi thêm bước dò gần đúng | 36/42 | 42/42 |
| VSEC, đúng vị trí và đáp án | 1.600/3.341 | 1.604/3.341 |
| Câu đích VSEC có cảnh báo | 96/2.890 | 95/2.890 |
| 16 câu sai mới, đúng vị trí và đáp án | 11/16 | 12/16 |
| 32 câu đúng mới, số vị trí bị cảnh báo | 6 | 6 |

Không mất đáp án đúng trong 20 nhóm cũ. Vẫn còn 1.737 vị trí VSEC chưa khớp và 183 gợi ý ngoài đáp án. Bản chép cũ khác ảnh mới, từng dùng để phân tích lỗi. Phép đếm vị trí bổ sung mô phỏng dò âm cuối và từ gần giống, không xác nhận sửa đúng hoặc tô màu thực tế. Chưa đủ căn cứ suy rộng cho mọi văn bản.

### Khôi phục R38

Tệp riêng QuangNV_R38_Source.zip kèm 48 thẻ và ánh xạ 27 bộ cài. Đã đọc lại gói nguồn và EXE, kiểm đủ 10 mục SHA-256, kiểm tra git fsck, dựng R37 và R38 từ nền R32, đối chiếu R38 trùng từng byte và chạy lại mô phỏng theo BAN_GIAO_R38.md. Cả ba mốc R38 đều có nguồn và mã tham chiếu riêng. Chưa chứng minh đủ 100% lịch sử hoặc biên dịch sạch từ đầu. Các giới hạn kiểm kê cũ vẫn còn.

R39 ưu tiên kiểm tra trực tiếp trên bản sao trong Word 32/64 bit, loại bỏ cảnh báo nhầm do ngữ cảnh ngắn trên tập mới, đo tốc độ, kiểm tra màu, bảng, từ điển cá nhân, hoàn tác, Ribbon, chuẩn hóa và in xen kẽ. Giữ nguyên các chức năng khác.

## R37-test1 · 13/12/2026

Bản anh Quang xác nhận đã dùng trong Word vẫn là **R33**. R37-test1 kế thừa R36-test1, chỉ cập nhật dữ liệu Soát lỗi bằng AI → Offline và thuộc tính phiên bản trong mẫu. 36/38 thành phần giữ nguyên từng byte, VBA và Ribbon không đổi. Chưa chạy Word Windows 32/64 bit, chưa ký số, không OTA.

| Kết quả mô phỏng | R36 | R37 |
|---|---:|---:|
| VSEC đúng vị trí và đáp án | 1.595/3.341 | 1.600/3.341 |
| Câu đích VSEC có cảnh báo | 96/2.890 | 96/2.890 |
| Đặt sai dấu tự động trên 32 câu | 45/88 | 53/88 |
| Cảnh báo trên 32 câu đúng mới | 4 vị trí trong 2 câu | 4 vị trí trong 2 câu |

Trong 20 nhóm không mất đáp án đúng hoặc thêm cảnh báo trên câu đích. VSEC còn 1.741 vị trí chưa khớp và 184 gợi ý ngoài đáp án. Đánh dấu nhầm trong ngữ cảnh “làm nóng” và “cập bến” vẫn còn. Kết quả mô phỏng không đại diện mọi văn bản. Bảng còn 105 byte trống. R38 ưu tiên kiểm thử Word trên bản sao và giảm báo nhầm do chỉ mục cặp từ trên tập mới. Không viết luật riêng theo mẫu. Kiểm tra màu, bảng, liên kết, Track Changes, hoàn tác, tốc độ, Ribbon, in xen kẽ và chuẩn hóa.

### Khôi phục và kiểm kê

- Tệp riêng QuangNV_R37_Source.zip có 45 thẻ, gồm R37-dev1 và R37-test1. Kiểm tra SHA-256 theo checkpoint, giải nén và làm theo BAN_GIAO_R37.md. Đã đọc lại gói và EXE, kiểm tra bảng kê, git fsck, tái tạo bảng, đóng gói R36 và R37 từ R32, so R37 trùng từng byte và chạy lại mô phỏng. Chưa đồng bộ gói mới lên Drive.
- 26/26 bộ cài R14–R37 trong bảng kê đã đóng gói lại khớp SHA-256 bằng đầu ra biên dịch lưu sẵn. Có ánh xạ riêng từng thẻ. Chưa xác minh biên dịch sạch toàn bộ từ mã gốc.
- R17-Labels-recovered phục dựng từ R16 và hai XML của gói 01. Thẻ R17 vẫn là Symbols Icons. Bốn bản thử trong gói 04 có thẻ riêng, kiểm tra đủ 82, 80, 80 và 30 mục. R1-source-recovered dùng nền 1.0.8 và bản vá 17/17, chỉ đổi Module1.bas. Đã lưu riêng ảnh chụp cây 01_CURRENT của 1.0.8, R2 và R3.
- 24 gói FullSetup từ 1.0.2 đến R13 khớp mã băm lịch sử ở các mức xác minh khác nhau. 12 gói kiểm hết bảng kê, 3 gói 1.0.2 khớp ZIP nhưng thông tin nguồn gốc có 12/199 mục khác bản hiện hành, 9 gói chỉ khớp mã băm từ siêu dữ liệu do lỗi tải 403 (1.0.5, 1.0.7 R1, 1.0.8 R4, R5, R7, R8, R10, R10A, R10B). Chưa xác nhận đủ 100% toàn lịch sử, còn phải rà các mốc FIX, R9, bản vá và bản thử trung gian.

## R36-test1 · 13/12/2026

Đã lưu cả R36-dev1 và R36-test1 trong QuangNV_R36_Source.zip ở tệp riêng ChatGPT. Chưa đồng bộ R36 lên Drive. Tải lại gói và EXE, kiểm tra SHA-256 theo checkpoint, giải nén, chạy theo BAN_GIAO_R36.md. Git fsck đạt, 34 thẻ, tái tạo bảng, đóng gói từ nền R32 trùng từng byte và chạy lại mô phỏng. Chưa xác nhận đủ nguồn lịch sử, đặc biệt trước R11 và các biến thể R17.

Giữ VBA và 36 thành phần khác. Chỉ đổi bảng Offline và phiên bản mẫu. Bảng 1.999.589 byte. 20 nhóm không mất đáp án đúng hay thêm cảnh báo trên câu đối chứng. VSEC giữ 1.595/3.341 và 96/2.890 câu đối chứng có cảnh báo. Bộ bổ sung sau khi khóa bảng có 5 lỗi lặp chủ đích (3 lên 5), 7 lỗi khác (6 ở cả hai bản), 16 câu đúng có tên riêng, địa danh và mã (không cảnh báo). Chưa chứng minh tăng chất lượng chung. Chưa ký, chưa thử Word, không OTA.

R37 ưu tiên kiểm tra Word 32/64 bit trên bản sao, bảng, màu và hoàn tác, tốc độ, Ribbon, in xen kẽ và chuẩn hóa. Chỉ nâng cấp Offline sau khi đối chiếu báo nhầm trên tập mới.

## Chất lượng Offline

Kết quả mô phỏng theo hồ sơ R34. Mỗi vị trí phải đúng cả vị trí và đáp án. Cảnh báo trên câu đối chứng cần được duyệt trước khi kết luận là báo nhầm.

| Bộ kiểm tra | R33 | R34 | Câu đối chứng bị cảnh báo R33 → R34 |
|---|---:|---:|---:|
| VSEC | 1.503/3.341 | 1.591/3.341 | 112 → 96 trên 2.890 câu |
| XQuAD bỏ dấu | 556/1.202 | 556/1.202 | 90 → 86 |
| XQuAD âm đầu | 598/1.196 | 605/1.196 | 90 → 86 |
| Đa chủ đề mới | 8/12 | 8/12 | 0 → 0 |
| Sức khỏe chép từ ảnh | 32/42 | 32/42 | 2 → 2 |

R34 thêm 89 vị trí đúng nhưng mất 1 so với R33 trên VSEC. Còn 1.750 vị trí chưa khớp. Mẫu nhỏ mới chưa cải thiện. Giữ tập đánh giá độc lập, đo cả lỗi mới phát sinh. Không dùng số vùng tô trong ảnh thay cho số lỗi đúng. Không dùng bài của người dùng để học hoặc viết luật riêng.

### R35 so với R34

VSEC tăng từ 1.591 lên 1.595/3.341. Cả hai có 96/2.890 câu đối chứng bị cảnh báo. Không mất đáp án đúng trong 20 nhóm mô phỏng, nhưng có cảnh báo mới trên XQuAD. Trên bộ 28 câu tự soạn sau khi khóa bảng, cả hai khớp 13/16 lỗi, 2/28 câu đích có cảnh báo. Bộ này thiên về lỗi lặp ký tự. Chưa có căn cứ kết luận cải thiện đồng đều trên mọi chủ đề.

## Khôi phục và kiểm tra nguồn

1. Đối chiếu định danh bản và SHA-256. Gói nguồn riêng R11–R13 dùng bản Compact. R14–R28 dùng gói khôi phục 01 và gói 04 cho các biến thể thử. Với R17 Labels phải đối chiếu gói phục dựng, không dùng thẻ R17 thay thế.
2. Gói nguồn R33 đã khớp SHA-256 với bản lưu riêng. Đã clone vào thư mục sạch, chạy git fsck và thấy tệp nguồn trong cả 29 thẻ R11–R33-test1. Các thẻ cũ gồm phần phục dựng. Chưa xác nhận đạt 100% lịch sử.
3. Để khôi phục R34, dùng gói R33 và phần bổ sung R34. Khôi phục đầy đủ các phụ thuộc của Git bundle, kiểm tra thẻ R34-test1 và git fsck. Giữ UTF-8, LF, Python 3.11 trở lên. Kiểm tra nguồn và dữ liệu theo bảng kê riêng.
4. Khi cần tái tạo dữ liệu R34, dùng bộ dữ liệu R33, chạy lần lượt `python AI34/learn.py`, `python AI34/report.py`, `python AI34/audit.py`. Dựng bộ cài trong AI34 sạch bằng `python build.py` với EXE nền R32 đúng mã băm. Nếu đổi VBA, cần biên dịch và đọc lại trên Word theo quy trình Compile32.
5. Với R35-test1, dùng gói Git đầy đủ QuangNV_R35.bundle trong kho riêng V1. Chạy `git clone -b R35-test1 QuangNV_R35.bundle work`, vào work và chạy `git fsck --full`. Đọc AI35/BAN_GIAO_R35.md. Giải nén dữ liệu R33 tại gốc, đặt EXE nền R32 đúng tên trong cả AI34 và AI35. Dùng thư mục sạch, Python 3.11 trở lên, UTF-8 LF, không bật tối ưu -O.
6. Từ thư mục gốc chạy lần lượt `python AI35/learn.py`, `python AI35/test.py`, `python AI35/report.py`. Chạy `python build.py` lần lượt trong AI34 và AI35. Từ gốc chạy `python AI35/verify.py`. So khớp SHA-256 hai EXE với bảng kê. Đây là đóng gói từ nền đã biên dịch. Không coi là biên dịch mới toàn bộ.

## R43-build1 · 14/12/2026

Nhánh bảo toàn biểu mẫu hành chính trên nền R42-test1. Nguồn riêng `f20120a0800d44f036dab210bdaa4d798bacc400`, 71 thẻ; lưu và đọc lại nguồn cùng hai kit. Mô hình chọn cả hai báo cáo gốc, không chọn công văn đối chứng. Giữ bố cục gốc, định dạng thân bài an toàn. Chưa biên dịch hoặc thử trên Word; R42-test1 vẫn là EXE mới nhất đã xác minh. [Hồ sơ R43](QUANGNV_V1_HANDOVER.md) và checkpoint có SHA-256 và cách khôi phục. Chưa OTA, còn chờ nghiệm thu in giấy R42.

## R43-test1 · 14/12/2026

Kết quả Windows đạt, 49 đầu vào và 19 đầu ra khớp, 8 thành phần VBA đọc lại khớp mã nguồn, x86/x64 đạt theo log. Dựng lại EXE từ R42 và Installed43.dotm đúng SHA-256 Windows, chỉ mẫu đổi, 37 tài nguyên khác giữ nguyên. Nguồn riêng `7936e3e7468a6a61ce1dc5b01f016cfc97219f70`, 72 thẻ. Nguồn và EXE đã lưu và đọc lại. Chờ nghiệm thu chuẩn hóa trên Word và in giấy. Không OTA.

## R44-build1 · 14/12/2026

Sửa trực tiếp bố cục biểu mẫu đã nhận diện: từng dòng trong bảng, sáu tỷ lệ cột, lề an toàn, tiêu đề và kiểm tra trường PAGE. Giữ chữ, đường kẻ hiện có, bảng số liệu và bảng ký; cảnh báo trường hợp chưa xác minh, không khôi phục chữ đã mất. Nguồn riêng `72ffba0bf608312dc225f5599efeeab1a4c8d8cf`, 73 thẻ; cả ba gói đã lưu, đọc lại và dựng kit trùng byte. Kiểm tra mô hình đạt; Word Windows chưa biên dịch hoặc nghiệm thu. R43-test1 vẫn là EXE đã xác minh. Chưa OTA; in giấy còn chờ.

## R44-test1 · 14/12/2026

Kết quả Windows đạt theo log, 49 đầu vào, 19 đầu ra và 8 thành phần VBA đối chiếu khớp. EXE tái tạo đúng SHA-256 Windows; 37/38 tài nguyên giữ nguyên so với R43. Nguồn riêng `104a33b397c8d40b2737ad9d09052972e0409711`, 74 thẻ, 33 ánh xạ EXE. Nguồn và EXE đã lưu và tải lại trùng byte; khôi phục bundle và tái tạo EXE đạt. Chờ nghiệm thu chuẩn hóa Word và in giấy; không OTA.

## R45-build1 · 14/12/2026

Ảnh R44 cho thấy bước lề và số trang bị bỏ qua. R45 thêm preflight co cột theo tỷ lệ cho bảng đơn giản vượt nhẹ vùng in, phân loại Header/Footer trống, PAGE-only và phức tạp, giữ nội dung khác, xác minh trường PAGE và ghi nguyên nhân cụ thể. Nguồn riêng `88a9c75603911fde4466d2c63a83ecb8871d2c77`, 75 thẻ và 33 ánh xạ EXE cũ. 7 ca bảng, 10 ca stories, mô hình 3 báo cáo và hồi quy in đạt; các module ngoài nhánh biểu mẫu giữ nguyên. Gói đã lưu và đọc lại; dựng kit trùng byte. Chưa biên dịch Word hoặc nghiệm thu, R44-test1 vẫn là EXE mới nhất đã xác minh. Không OTA, không đổi V2.

## R45-build2 · 14/12/2026

R45-build1 import 8 VBA thành phần nhưng Compile không xác minh được. Sửa tên dành riêng Scale thành fitRatio, bổ sung chẩn đoán vị trí lỗi, giữ nguyên thuật toán. Nguồn riêng `b80be51c0463ad9e6bf16e8eb74bbe6003b3b815`, 76 thẻ; gói đã lưu, đọc lại, dựng trùng byte. Chưa biên dịch native, R44-test1 vẫn là EXE đã xác minh. Không OTA.

## R45-test1 · 14/12/2026

Build2 biên dịch Windows thành công theo log. 49 đầu vào, 19 đầu ra và 8 thành phần VBA đối chiếu khớp. EXE tái tạo trùng SHA-256, 37/38 tài nguyên giữ nguyên từ R44. Nguồn riêng `f3c412511e24a422303bfbe7f660bb02615addd6`, 77 thẻ, 34 ánh xạ EXE. Nguồn và EXE lưu riêng, đọc lại đúng mã băm. Chờ nghiệm thu thực tế chuẩn hóa và in giấy. Không OTA.

## R46-build1 · 14/12/2026

Đã lưu mốc khảo sát và bản nguồn triển khai trên nền R45-test1. Nguồn riêng `1bfa58b6cf2a30e667175de753cca41f111e3ae6`, 78 thẻ. Đối chiếu 49 đầu vào bộ dựng, dựng lại ZIP trùng byte. Đã bổ sung kiểm thử Word trên bản sao báo cáo trước đóng gói, chờ kết quả Windows. Chưa có EXE R46. Xem mã băm và quy trình trong hồ sơ V1 hiện hành.

## R47-setup1 · 14/12/2026

Đã đóng gói một EXE cài theo người dùng và gỡ qua Control Panel. Cài mới dùng nguyên R45-test1, máy có V1 hợp lệ chỉ được thêm mục gỡ. Lưu 4 mốc dev và 1 mốc TEST, dựng lại 5/5 EXE trùng byte, 83 thẻ nguồn tích lũy. Giữ mốc R46-build1 để nghiệm thu trên Word. Chưa chạy cài/gỡ thật trên Windows. Mã nguồn riêng của mốc giao `9797ae0837b6520b6de71bef0ae6d7b6d42e3c3c`.

## Mốc cũ ngày 14/12/2026 · Đã thay bằng R46-test6

Tiếp tục từ R47-setup1 để nghiệm thu cài và gỡ qua Control Panel trên Windows. Trình gỡ xử lý thành phần V1 đang nạp trong Word, giữ bản sao lưu, cấu hình cá nhân và tệp đã sửa. Phần chuẩn hóa tiếp tục từ R46-build1 sau khi có kết quả Word trên báo cáo thành tích.

## R46-test6 / build22 · 15–16/12/2026

Ngày 15/12, chủ dự án xác nhận chuẩn hóa đạt ở test6. Ngày 16/12, khôi phục kho Git từ build1 và các gói gốc trên Drive, kiểm tra lại 23 ZIP và 6 EXE trùng SHA-256. Thẻ TEST và bản dựng tương ứng có cùng mã nguồn. [Kho Git riêng và hướng dẫn khôi phục](https://drive.google.com/file/d/1yaWj5bgKx5V7AxdhdSm0H6Q3cGiWIsqP/view) có 106 thẻ, gồm 29 mốc R46. Giữ cả build5, build14 và build14a để tra cứu. Chi tiết mã băm và commit từng bản ở checkpoint.

| Bộ cài | Nguồn | Bằng chứng | Commit riêng |
|---|---|---|---|
| [R46-test1](https://drive.google.com/file/d/1DJnOtxqJhFpPutgOnl25uW5i5YnGit-P/view) | [R46-build9](https://drive.google.com/file/d/15WFLkP1lpviBhzIcB_FLUawKl0sYKlzf/view) | [Kết quả Word](https://drive.google.com/file/d/1duTsgQmXKo1Vp_N0NxhNV_fIzwNEWZ59/view) | `e2fb4261e9a3` |
| [R46-test2](https://drive.google.com/file/d/1y3Fmv9-y3S2lFJZNVoZKGQVWvG9hNisH/view) | [R46-build10](https://drive.google.com/file/d/1Ky4SM2pXbmCUfRcLh2C4lofwT2A1wQe0/view) | [Kết quả Word](https://drive.google.com/file/d/1gm5XsJ6FcdSl0nMngrVSTTMepjUXBQg5/view) | `ee06fafed7fc` |
| [R46-test3](https://drive.google.com/file/d/1rInz0UiL7tqvhy24VpzJxt2w3y9NLUAL/view) | [R46-build12](https://drive.google.com/file/d/1LW43dyscQHjeE8XpAy6mVpdMvoViT_kW/view) | [Kết quả Word](https://drive.google.com/file/d/1J9sufzAyTcnRuXbUGQeRbQNctSMJqqyj/view) | `aa6876e39343` |
| [R46-test4](https://drive.google.com/file/d/1fXi0EZrb5vJZI5SYkCgbcLXQ28SOmLeh/view) | [R46-build19](https://drive.google.com/file/d/1gBkcvyFymeKJ8H3Vl73ZKcsAW8qQbvDE/view) | [Kết quả Word](https://drive.google.com/file/d/1M11dpmo1ttJESW1yWiwZ1zAZSfek61SK/view) | `b4a5be26cdf3` |
| [R46-test5](https://drive.google.com/file/d/1tEuT97Sr2Q0hMj4dXypQe4iVjJOsw3zw/view) | [R46-build21](https://drive.google.com/file/d/1LTLC-1tYjFPclQfQEtbZkuUgvK1KivXi/view) | [Kết quả Word](https://drive.google.com/file/d/1aWxGvIzHhFMO4pJye71pfKQ5Yrh8XTsO/view) | `32eae00e9fb6` |
| [R46-test6](https://drive.google.com/file/d/1DmNxMxo5zg3KNIJFqh5RwmnD7WuzA8Yw/view) | [R46-build22](https://drive.google.com/file/d/1Hq3EIdQiB8VBscsa0_g3xVuCbt_YusE8/view) | [Kết quả Word](https://drive.google.com/file/d/1WJA_yadQx4745j2iy6hLutAMGthEBswE/view) | `132191d96747` |

Các commit sau build1 trong kho R46 là bản phục dựng ngày 16/12. Giữ nguyên nhánh R47. Chưa kiểm in giấy và chưa xác minh đủ các biến thể trước R46.

## R46-PrintFix1 · Khôi phục luồng in hai mặt · 16/12/2026

Chủ dự án báo chức năng in bản cuối hôm qua khác trước, yêu cầu in hai mặt thủ công lật nguyên tập một lần, không xác nhận sau lượt 2. Đối chiếu R42–R45 và R46-build22: toàn bộ Home source trùng từng byte; DLL Home trong EXE R45 và R46-test6 cùng SHA-256 `cc9d1fa6f22e81f9ba7818691be69566a976675227314dfd4993511e2c80c80d`. Hai điểm trong luồng hiện hành là hộp CompletionDialog theo dõi lượt 2 (có thể chờ lâu, yêu cầu đóng khi báo lỗi) và hộp lựa chọn khi hồ sơ máy in không khớp. Chưa quan sát trực tiếp cấu hình máy in của chủ dự án.

- Nền đã nghiệm thu R46-test6/build22 giữ nguyên. Chỉ sửa SmartPrint.cs và DuplexUi.cs, bổ sung kiểm thử SelfTest.cs. Khi Windows nhận lệnh lượt 2, đóng giao diện ngay, không hỏi xác nhận hoàn thành; vẫn xử lý lỗi gửi lệnh và không tự in lại. Giữ nguyên luồng lập kế hoạch, XPS, xoay mặt sau, ngắt theo hướng, một mặt và hai mặt tự động. Máy đã hiệu chỉnh dùng cấu hình lưu; Canon LBP2900 A4 dọc một bản 1-up đủ điều kiện dùng preset cũ cho cả trang chẵn và lẻ. Máy chưa có cấu hình phải chọn trước lượt 1, sau lật giấy chỉ bấm Tiếp tục in. Không thể suy ra giấy đã nạp bằng bộ đếm thời gian.
- [Gói đầy đủ nguồn + bộ dựng R46-PrintFix1](https://drive.google.com/file/d/1ZLZKbY7yJM65WGJxtQu1yFE_df4KSRx4/view) (39471176 byte, SHA-256 `ecc45f29d12700ad2bd1e7e17a52a178821bcdf0aa7ad78daae86d711383f94a`). Đã lưu Drive riêng, đọc lại đối chiếu. [Kho nền](https://drive.google.com/file/d/1yaWj5bgKx5V7AxdhdSm0H6Q3cGiWIsqP/view) giữ nguyên. Delta Git `R46_PrintFix1_delta.bundle` trong kit, SHA-256 `69446d65896b4eeb630383bcf0cf9a41953e0ada9660cd9c51365755b8b3ace4`, commit `02e3697298bcc454cacd6717734c62a5dca76cf5` từ test6, đã thử fetch lên kho phục hồi và git fsck đạt.
- Kiểm 37 đầu vào, mô hình đóng gói xác minh 38 tài nguyên chỉ Home.dll được phép đổi. Template DOTM nghiệm thu giữ SHA-256 `7c8bee379e18114b1e75fe4ea1b6e1e64d6160d0ceac84a98c489e3764198999`, không dựng lại VBA. Mô phỏng hướng giấy 16.380 tổ hợp và thứ tự 5.070 trường hợp đạt. Chưa biên dịch C# trên Windows, chưa tạo EXE hoặc in giấy. Không OTA; V2/R47 không đổi.
- Giải nén gói, đóng Word, chạy TAO_PRINTFIX.cmd. Khi thành công nhận EXE mới và GUI_LAI_R46_PrintFix1.zip. Gửi ZIP kết quả để xác minh. Nếu lỗi gửi LOI_R46_PrintFix1.zip hoặc Start.txt. Kiểm giấy 5/11/12 trang, ngang dọc, một lần lật và không xác nhận cuối. Bản cài ổn định vẫn là R46-test6.

## R46-PrintFix2 · Giữ đúng bản sửa in R42 gần nhất · 16/12/2026

Theo yêu cầu chủ dự án giữ nguyên chức năng của bản sửa in trước, đối chiếu R42-test1 (mốc cuối sửa chiều ngang và gáy) từ R42_Verification.json. SHA-256 Home.dll đã xác minh trên R42 là `cc9d1fa6f22e81f9ba7818691be69566a976675227314dfd4993511e2c80c80d`, trùng DLL lấy trực tiếp từ EXE R46-test6. Toàn bộ mã Home R42 và R46-test6 giống nhau. PrintFix2 thay thế PrintFix1 (giữ riêng nguồn mốc cũ): bỏ mở rộng preset Canon cho trang chẵn, giữ đúng điều kiện FreshLast của R42. Giữ nguyên thứ tự, hướng, kích thước, XPS, Ribbon, hồ sơ máy in và mọi chức năng khác. Chỉ chuyển chọn cách nạp chưa hiệu chỉnh trước lượt 1 và bỏ hộp xác nhận sau lượt 2. Chủ dự án lật giấy một lần và bấm Tiếp tục in, sau khi Windows nhận lệnh lượt 2 tự đóng.

- [Nguồn và bộ dựng PrintFix2](https://drive.google.com/file/d/1ZDfUSXbb3nc2EjtENhvK45xMSK3anQPC/view), SHA-256 `ae9290565b09de2ae2fade03b8ada0576629c9e6ef72027da911097746ce80f4`, 39473768 byte. Drive đọc lại khớp; trong kit đã có delta Git cả PrintFix1 và PrintFix2, SHA-256 `7a9a9d8fd33b4b154d6675c8861584966d76d592897c4fb3ab74dba40db1aa3b`; fetch thử trên bản sao mới của kho R46, Git fsck đạt; commit `467e8c7d2959e64a97615059ba7d76ea1bb14ba0`. Bản test6 gốc giữ nguyên.
- Kiểm tra tĩnh đối chiếu toàn bộ nguồn R42: chỉ SmartPrint.cs, DuplexUi.cs và SelfTest.cs khác; lập kế hoạch, XPS, driver, xem trước, COM Ribbon giữ nguyên từng byte. Kiểm 37 đầu vào, mô hình 38 tài nguyên chỉ đổi Home.dll, mô phỏng 16.380 tổ hợp hướng và 5.070 trường hợp thứ tự đạt. Chưa biên dịch Windows hoặc in giấy. Dùng PrintFix2, chạy TAO_PRINTFIX.cmd, trả GUI_LAI_R46_PrintFix2.zip hoặc lỗi. V2/R47 không đổi, không OTA.

## R46-PrintFix2 TEST · Windows build thành công · 16/12/2026

Nhận [GUI_LAI_R46_PrintFix2.zip](https://drive.google.com/file/d/1dovtI2VfzTr6D0tJc6W_RtWZeSQ-xvfc/view), SHA-256 `4cc514f254f2bd9aaa88e2b8bfaf80010db13513d6337fc73caf796e0ce1bf8d`. CRC đạt, 37/37 đầu vào đúng kit, 6/6 đầu ra khớp. HomeAudit đạt 25 callback COM giữ nguyên; x86 và x64 đạt R46_PRINTFIX2_UI_PASS, R42_LANDSCAPE_PAIR_PASS, R42_XPS_BACK_ROTATION_PASS, R41_FRESH_LAST_PASS lengths=1000, 6.000 kế hoạch/trị parity, 8.190 common-feed patterns và các kiểm thử cũ. 5 cảnh báo CS0618 FormattedText, không chặn build. Các kiểm thử fixture không chứng minh giấy in thực tế.

- [EXE TEST đã xác minh](https://drive.google.com/file/d/1snrIbwsFTn8qQfGOaJzHYTegzGsL2fvK/view), 63182848 byte, SHA-256 `6511a1c74124ef62c56c474c1451a2b8956bde973c10f41e87443f08057deef8`. Tái tạo độc lập từ EXE test6 và Home.dll Windows, trùng mã băm Windows, manifest và bảng 38 tài nguyên. Chỉ Home.dll thay đổi, 37/38 tài nguyên giữ nguyên từng byte, gồm mẫu Word đã nghiệm thu `7c8bee379e18114b1e75fe4ea1b6e1e64d6160d0ceac84a98c489e3764198999` và từ điển. Nguồn được bảo toàn đúng PrintFix2.
- [Kho nguồn TEST hoàn chỉnh](https://drive.google.com/file/d/10gY3Q23ilteQeVFoLLiT4roM3N3IQhwz/view), SHA-256 `47a4d38fce9e3f0acade91e3ae0b001616f674a191e1bb8c753ea8a52f1ea44c`. Gồm kit nguồn gốc, ZIP kết quả, script phục hồi, kết quả kiểm và delta Git test1. Thẻ `R46-printfix2-test1` commit `9cec4cf00132236dc0c18d1054c2adaae53b2565`, fetch vào kho phục hồi và Git fsck đạt. Đã tải lại các tệp Drive để đối chiếu.
- Cài EXE TEST mới, kiểm in 5/11/12 trang dọc ngang xen kẽ, giữ đúng thứ tự và chiều, lật/nạp lại nguyên tập một lần, bấm Tiếp tục in, không xác nhận sau khi Windows nhận lượt hai. Kiểm thêm in một mặt và chuẩn hóa trên bản sao mẫu. Chưa nghiệm thu giấy. R46-test6 giữ vai trò nền ổn định, chưa OTA, chưa ký số, V2/R47 không thay đổi.

## R46-PrintR16 · Khôi phục chức năng in R16 · 16/12/2026

Chủ dự án yêu cầu rõ chức năng in về đúng R16, chức năng khác giữ bản hiện tại. Đối chiếu thẻ R16 Caret `d9ef5e6fbddf9fbccc52da85bff1c1f265744c70` phục dựng từ gói BUILD_REVIEW; R15 và R16 trùng mã Home. Chưa tải lại EXE R16 lịch sử. Phục hồi nguyên byte 8 tệp in (AllSheetsPreview, DuplexUi, Planner, PrintSubmission, PrinterStatus, SmartPrintBridge, SmartPrint, VectorPrint) và 2 fixture SelfTest/VectorPrintFixture. Giữ 24 tệp đầu vào hiện tại ngoài phạm vi in, gồm VBA, Ribbon, Progress, UnifiedBridge, từ điển. Dùng nền EXE R46-test6 vì mẫu Word đã nghiệm thu và 37 tài nguyên ngoài Home.dll giống PrintFix2. Không ghép thuật toán in sau R16.

- R16 nguyên bản có tối đa 50 tờ/tập, lựa chọn nạp khi chưa hiệu chỉnh, hộp theo dõi lượt 2 tự đóng khi có trạng thái phù hợp và xác nhận giữa các tập. Giữ đúng hành vi này theo yêu cầu mới nhất, kể cả các giới hạn in cũ.
- [Kit nguồn đầy đủ R46-PrintR16](https://drive.google.com/file/d/1-tc4yuImWccPLHqCK7V4EOoxUj1Yu_dq/view), 39689662 byte, SHA-256 `21b7de0e49ef6d47aa749758353eea837b4de04978a790bffab611d0ac9a19d7`; đọc lại Drive trùng. Delta bundle có cả PrintFix1/2/test1 và PrintR16, SHA-256 `b582e202214fe9144d8d0e3cd9614c53aa7f184900509f5d857e28be19a371cd`, fetch và Git fsck đạt, commit `5f7f273a38129f8d0b5d9031fc6c9178273cb358`.
- Kiểm 38 đầu vào, 10 tệp khớp R16 và 24 tệp khớp R46. Mô hình đóng gói 38 tài nguyên chỉ Home.dll đổi. Bộ dựng Windows kiểm mã băm, COM/Ribbon và fixture R16; giữ DOTM và từ điển. Chưa compile Windows, chưa in giấy. Chạy TAO_PRINTFIX.cmd, nhận QuangNV_Setup_1.0.8_R46_PrintR16_TEST.exe và gửi GUI_LAI_R46_PrintR16.zip. PrintFix2 TEST và test6 giữ riêng, R47/V2/OTA giữ nguyên.

## R46-PrintR16 TEST · Biên dịch Windows đạt · 16/12/2026

Nhận [GUI_LAI_R46_PrintR16.zip](https://drive.google.com/file/d/1O_2ljDqjrU3fYACIJkcFNwLZzTZSdL1W/view), SHA-256 `6c8180d505d946ee066599772482969a0abe468b7ebb3a0dd646b10df8b54321`. Đối chiếu 38/38 đầu vào, 6/6 đầu ra; R16_EXACT_SOURCE_PASS runtime=8 tests=2 retained=24, HomeAudit 25 callback giữ nguyên, x86/x64 đều đạt fixture gốc R16 (6.000 kế hoạch, 6.000 parity, 8.190 common-feed, XPS và writer). 5 cảnh báo FormattedText CS0618, không chặn build. Không suy rộng sang nghiệm thu in giấy.

- [Bộ cài EXE TEST](https://drive.google.com/file/d/1T8XxyUqXU-exrGBTQtnXaNWSaNyP6KOK/view), 63176704 byte, SHA-256 `a3c55b00c9009ae320406ddc5b66f73ae8f6a9b31934de3266650716d37974d4`. Tái tạo độc lập trùng SHA-256 Windows. Manifest và bảng 38 tài nguyên khớp từng mục, 37 giữ nguyên, chỉ Home.dll đổi. Giữ mẫu Word chuẩn hóa và từ điển từng byte.
- [Kho nguồn TEST đầy đủ](https://drive.google.com/file/d/14spMOamDheJvTlb43qy-3FkAbCSJViwS/view), SHA-256 `34191fa8d587bc0f2ff9de6c525df1164ae4a14add158b3eb5b63543a2994f2e`; gồm kit gốc, kết quả Windows, script tái tạo, delta Git và kiểm chứng. Commit `2cbe66f13fb9081e62baa6a768ecd99ac14b0099`, thẻ R46-printr16-test1, bundle SHA-256 `d7ee1520ffc28e139b165e8277e315f2fb26c5606c3135e577ade5d2ec94309e`, Git fsck đạt. Đã đọc lại cả 3 file Drive trùng byte.
- Cài và nghiệm thu in thực tế theo R16 trên cùng máy in; đánh giá chuẩn hóa trên bản sao. Giữ nguyên các mốc R46-test6, PrintFix2 và V2/R47. Chưa ký số, OTA không đổi.

## R46-PrintR16Quick · Một lần lật giấy, không nhập ở lượt 2 · 16/12/2026

Chủ dự án phản hồi bản PrintR16 TEST vẫn yêu cầu hai lựa chọn khi nạp lại giấy trên Canon LBP2900 (Copy 1). Sửa luồng thao tác, không thay thuật toán ghép trang/vector R16. Nhận diện Canon LBP2900 và hậu tố Windows (Copy n), A4 dọc: mặc định BLANK_UP|HEAD|R0 (thứ tự lùi R16), ưu tiên cấu hình nạp đầy đủ đã lưu. In lượt 1, lật cả tập một lần, chỉ nhấn Tiếp tục in lượt 2; không có dropdown hoặc thông báo xác nhận sau lượt 2. Giữ xử lý lỗi và chống gửi lặp; nhận lệnh không đồng nghĩa in giấy xong. Máy/hướng/khổ chưa có cấu hình chọn trước lượt 1, không đoán cách nạp. Một tập cùng hướng tối đa 1000 tờ (giới hạn XPS), không chia cứng 50 tờ; trên 50 báo kiểm sức chứa khay trước khi in. Khổ không tương thích in riêng. Giữ mặt trắng R16; driver phải không bỏ trang trắng.

- [Kit nguồn và tạo EXE TEST](https://drive.google.com/file/d/10Cw9Oehzy-EvPJBduIpUnY2yxR0Ka0RR/view), 39899789 byte, SHA-256 `ef8e873f6db53ca3532a029ee4fe47f269799d6724d7b6c2ea72054bb650e713`; metadata Drive khớp SHA-256, kho riêng của chủ dự án. Commit nguồn `c72b20f10d9e85517676f6d5515a116acfc313dc`, thẻ R46-printr16quick, delta bundle SHA-256 `a3b51d1ddff9770d6a316bf2a20194af304511b525d4b2fe01835fcbe429699a`, fetch và kiểm tra kết nối Git đạt.
- 38/38 đầu vào; chỉ 3 tệp nguồn thay đổi (SmartPrint.cs, DuplexUi.cs, SelfTest.cs), 7 tệp R16 còn lại và 24 tệp ngoài phạm vi in khớp SHA-256; mô hình đóng gói 38 tài nguyên chỉ Home.dll đổi. Kiểm thử native cũ R16 giữ nguyên, bổ sung nhận diện alias, cấu hình đã lưu, một lần nạp, không ô nhập lượt 2. Chưa biên dịch Windows/chưa nghiệm thu in giấy, không tăng số bộ cài đã xác minh. R46-test6/build22 vẫn là nền chuẩn hóa đã nghiệm thu; giữ nguyên V2, R47 và OTA.
- Tiếp theo: chạy TAO_PRINTFIX.cmd trên Windows, gửi GUI_LAI_R46_PrintR16Quick.zip; kiểm in thực tế Canon Copy 1 cả chẵn/lẻ và ngang/dọc xen kẽ, giữ độ nét, kích thước, thứ tự; kiểm chuẩn hóa hồi quy.

## R46-PrintR16Quick TEST · Biên dịch Windows đạt · 16/12/2026

Nhận [GUI_LAI_R46_PrintR16Quick.zip](https://drive.google.com/file/d/1A5xIvMNmzOGlbiV8ls5q2SIp5SZkYiqP/view?usp=drivesdk); SHA-256 `5fb555c32e1d4970b01d206b80ce3ede152cd23cdbdc0ca2487af4c9ea1a19cb`. 38/38 đầu vào, 6/6 đầu ra, x86/x64 đều đạt QNV_R16_QUICK_PASS và fixture R16 (6.000 plan/parity, 8.190 common-feed, XPS, writer), 25 callback COM không đổi. Năm cảnh báo FormattedText CS0618 không chặn build. Không suy rộng thành nghiệm thu bản in giấy.

- [QuangNV_Setup_1.0.8_R46_PrintR16Quick_TEST.exe](https://drive.google.com/file/d/1JyF3g09_ede7aTAVgMrWqw9Yz-cVhOgY/view?usp=drivesdk), 63177728 byte, SHA-256 `ec21d3c0ca73202ef27fea835d539e0640893775110c8567a2ab9ee2c06a8841`; tái tạo độc lập trùng chính xác bộ cài Windows. 38/38 tài nguyên đối chiếu manifest, 37 giữ nguyên gồm mẫu Word chuẩn hóa và từ điển; chỉ Home.dll thay đổi.
- [QuangNV_R46_PrintR16Quick_TEST_Source.zip](https://drive.google.com/file/d/1n_TB4SgXjK5lZKK67fT4TtK8EZcGSWgs/view?usp=drivesdk), SHA-256 `64cd6c1634bc0a65dbea5386f27698cc69db8618b84eb8f7ce4afc533776ba8d`; đầy đủ kit nguồn, ZIP native, script tái tạo và delta Git, commit `b579bc4dccced638567b195aa9df17a83ace4709`, thẻ R46-printr16quick-test1, bundle SHA-256 `209a37b8afae679aa8441cb7035d2573343e7bcf29705cc5f07d62a11f3b3f3a`. Git fetch và kiểm tra kết nối đạt. Cả 3 tệp Drive riêng đã đối chiếu SHA-256.
- Nghiệm thu thực tế Canon LBP2900 (Copy 1), A4 dọc: in chẵn/lẻ, ngang/dọc đan xen; lật nguyên tập một lần, lượt 2 chỉ nhấn tiếp tục, không xác nhận sau lượt 2; kiểm thứ tự, chiều và chất lượng in. Kiểm lại chuẩn hóa trên bản sao. R46-test6/build22 là nền đã nghiệm thu chuẩn hóa, V2/R47/OTA giữ nguyên.

## R46-PrintOrderFix · Sửa lệch thứ tự tài liệu lẻ trang · 16/12/2026

Chủ dự án báo in hai mặt bản PrintR16Quick sai thứ tự; tài liệu test lưu metadata 11 trang, hai section A4 dọc/ngang. R16Quick gửi pass2 bắt đầu bằng mặt trắng; nếu driver bỏ trang trắng thì có thể lệch mọi cặp sau (giả thuyết từ mã, chưa xác minh giấy). Sửa duy nhất luồng in. Với chỉ mặt trắng cuối tập, in mặt sau thật trước; Canon LBP2900 (Copy 1) A4 dọc mặc định last-first: lượt 1 10,8,6,4,2; lật/nạp nguyên 5 tờ một lần lên giấy mới còn trong khay (tờ trang 2 vào trước), nhấn tiếp tục; lượt 2 1,3,5,7,9,11, cuối tự lấy tờ mới, không gửi mặt XPS trắng. Tài liệu chẵn giữ R16; chỉ mặt trước không cần nạp lại; mặt trắng giữa các bản cần driver không bỏ trắng, cảnh báo trước khi in. Giữ XPS, phép xoay, khổ giấy R16; không hỏi sau lượt 2. Máy chưa biết cấu hình chọn trước lượt 1.

- [QuangNV_R46_PrintOrderFix_Tao_EXE_TEST.zip](https://drive.google.com/file/d/1t3ul5tA7-YCEfxdrBIGFZcQJV1X9DauI/view?usp=drivesdk), 40109730 byte, SHA-256 `30e5cf3cc3d698759d058598021f805d5ba5c2595eb5d07e6d0acf270f5245f0`; Drive riêng, metadata SHA-256 khớp. Commit nguồn `e95d24a7ae73d6990eeb7994cdbbe994e4b8752d`, thẻ R46-printorderfix, delta bundle `306d7ead2f8c332ba2d44ecd326313e57710a3da59d1d16b5ce8310eb8d82559`, fetch và kiểm tra kết nối Git đạt. Không lưu tài liệu người dùng trong kho nguồn.
- Chỉ SmartPrint.cs, DuplexUi.cs, Planner.cs, SelfTest.cs đổi so với R16 (Planner thêm trong lượt này); 6 nguồn R16 khác, 24 nguồn R46 ngoài in giữ nguyên hash. Kiểm 38 đầu vào, mô hình 38 tài nguyên chỉ đổi Home.dll. Mô phỏng lẻ 1–1000 trang và hai thứ tự nạp; bài native QNV_ORDERFIX_PASS được thêm vào gate Windows. Chưa biên dịch và chưa nghiệm thu in giấy. R46-test6/build22 vẫn là nền chuẩn hóa, V2/R47/OTA không đổi.
- Tiếp theo chạy TAO_PRINTFIX.cmd, gửi GUI_LAI_R46_PrintOrderFix.zip, thử tài liệu 11 trang trên Canon, kiểm đủ 6 tờ và đúng cặp/chiều. Nếu còn sai cần quan sát cặp trang từng tờ thay vì đoán tiếp.

## R46-PrintSpineFix · Mép trên trang ngang luôn về gáy · 16/12/2026

Chủ dự án chốt quy tắc cho tài liệu bất kỳ có trang ngang/dọc xen kẽ: mép trên trang ngang ở gáy, kể cả mặt sau. Tiếp tục PrintOrderFix, giữ cải tiến in tài liệu lẻ không gửi mặt trắng ở đầu lượt hai. In thủ công 2 mặt, một trang/mặt, cùng khổ A4/A5 dùng hướng nạp dọc vật lý chung, kể cả tất cả trang ngang; giữ kích thước gốc. Trang ngang mặt trước -90°, mặt sau +90° nhìn theo mặt sau: cùng mép gáy vật lý. Phân biệt vai trò mặt trước/sau từ kế hoạch tờ, không dựa số trang hoặc lượt in; hiệu chỉnh máy in 180° tính riêng. Xem trước dùng cùng phép xoay. In một mặt, tự động hai mặt, N-up, đổi khổ khác giữ đường cũ. Một lần nạp, không đảo tờ và không xác nhận lượt 2; trường hợp mặt trắng giữa các bản vẫn cần driver giữ trắng. Máy chưa có cấu hình chọn trước lượt 1.

- [QuangNV_R46_PrintSpineFix_Tao_EXE_TEST.zip](https://drive.google.com/file/d/1U_EYWYpxbIqJij6NTmNeFXkLHz0Q4YUh/view?usp=drivesdk), 40119281 byte, SHA-256 `f10bfeffc6c8a67dda6eb326d9404468319219707be7d16bf20b806a1615f5b9`. Drive riêng, mã băm metadata khớp. Commit nguồn `fcb71d542750a83d09fe9cfd99264bd956ab24f3`, thẻ R46-printspinefix, delta bundle `ae175e88f29cbf935aabd8188d9719b7cdc9c1b0d8661862fec166c37ba27aa4` fetch và kiểm tra kết nối Git đạt. Nguồn PrintOrderFix trước đó giữ riêng.
- Tái dùng phép xoay XPS, preview và fixture R42. 24 nguồn R46 ngoài in không đổi SHA-256; mô hình 38 tài nguyên chỉ đổi Home.dll. Kiểm mô hình 2046 tổ hợp hướng trang 1–10, cả hai mặt và hiệu chỉnh, giữ mô phỏng in lẻ 1–1000. Gate Windows bổ sung QNV_SPINE_PASS, R42_XPS_BACK_ROTATION_PASS. Chưa biên dịch Windows/chưa in giấy, không tăng số bộ cài đã xác minh. R46-test6/build22, V2, R47 và OTA giữ nguyên.
- Tiếp theo dùng kit PrintSpineFix thay cho PrintOrderFix, chạy TAO_PRINTFIX.cmd, gửi GUI_LAI_R46_PrintSpineFix.zip; test 11 trang, văn bản chẵn, trang ngang ở cả hai mặt, toàn ngang; mép trên trang ngang về gáy và đúng cặp trang.

## Việc còn mở

- Bảng R38 đã dùng 1.998.974/2.000.000 byte. Cần xếp hạng, loại trùng và kiểm soát xung đột trước khi mở rộng. Word tra ngữ cảnh ngắn. Tên riêng và thuật ngữ còn có thể bị tô nhầm.
- Nghiệm thu trên Word 32/64 bit với tài liệu mới, bảng, trường, siêu liên kết, Track Changes, màu có sẵn, hoàn tác và thời gian chạy. Offline chỉ đánh dấu, không gọi API hoặc tự thay chữ.
- Giữ các mục nghiệm thu cũ về in trang ngang dọc xen kẽ, in hai lượt và chuẩn hóa. Chưa kết luận đã khắc phục nếu thiếu bằng chứng. Không sửa các phần này trong lượt nâng cấp Offline.
- Lưu nguồn và đầu vào riêng theo từng phiên bản. Chỉ công khai hồ sơ tiến độ và mã băm bộ cài. Không đưa dữ liệu người dùng lên GitHub. Không thay đổi OTA, V2 hoặc phát hành.
