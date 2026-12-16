# QuangNV Word Add-in V1 · 1.0.8 R46-test6 / build22

**Mốc tiếp tục ngày 16/12/2026 là R46-test6, nguồn build22.** Chủ dự án đã nghiệm thu chuẩn hóa trên Word. Giữ nguyên phần chuẩn hóa, vùng ký và các chức năng đang ổn định. R47-setup1 là nhánh cài đặt riêng. V2 và OTA giữ nguyên.

[Lịch sử](QUANGNV_V1_HISTORY.md) · [44 mã băm EXE](QUANGNV_V1_BUILDS.json) · [Checkpoint](QUANGNV_V1_CHECKPOINT.json)

## R46-PrintSpineFix · Mép trên trang ngang luôn về gáy · 16/12/2026

Chủ dự án chốt quy tắc cho tài liệu bất kỳ có trang ngang/dọc xen kẽ: mép trên trang ngang ở gáy, kể cả mặt sau. Tiếp tục PrintOrderFix, giữ cải tiến in tài liệu lẻ không gửi mặt trắng ở đầu lượt hai. In thủ công 2 mặt, một trang/mặt, cùng khổ A4/A5 dùng hướng nạp dọc vật lý chung, kể cả tất cả trang ngang; giữ kích thước gốc. Trang ngang mặt trước -90°, mặt sau +90° nhìn theo mặt sau: cùng mép gáy vật lý. Phân biệt vai trò mặt trước/sau từ kế hoạch tờ, không dựa số trang hoặc lượt in; hiệu chỉnh máy in 180° tính riêng. Xem trước dùng cùng phép xoay. In một mặt, tự động hai mặt, N-up, đổi khổ khác giữ đường cũ. Một lần nạp, không đảo tờ và không xác nhận lượt 2; trường hợp mặt trắng giữa các bản vẫn cần driver giữ trắng. Máy chưa có cấu hình chọn trước lượt 1.

- [QuangNV_R46_PrintSpineFix_Tao_EXE_TEST.zip](https://drive.google.com/file/d/1U_EYWYpxbIqJij6NTmNeFXkLHz0Q4YUh/view?usp=drivesdk), 40119281 byte, SHA-256 `f10bfeffc6c8a67dda6eb326d9404468319219707be7d16bf20b806a1615f5b9`. Drive riêng, mã băm metadata khớp. Commit nguồn `fcb71d542750a83d09fe9cfd99264bd956ab24f3`, thẻ R46-printspinefix, delta bundle `ae175e88f29cbf935aabd8188d9719b7cdc9c1b0d8661862fec166c37ba27aa4` fetch và kiểm tra kết nối Git đạt. Nguồn PrintOrderFix trước đó giữ riêng.
- Tái dùng phép xoay XPS, preview và fixture R42. 24 nguồn R46 ngoài in không đổi SHA-256; mô hình 38 tài nguyên chỉ đổi Home.dll. Kiểm mô hình 2046 tổ hợp hướng trang 1–10, cả hai mặt và hiệu chỉnh, giữ mô phỏng in lẻ 1–1000. Gate Windows bổ sung QNV_SPINE_PASS, R42_XPS_BACK_ROTATION_PASS. Chưa biên dịch Windows/chưa in giấy, không tăng số bộ cài đã xác minh. R46-test6/build22, V2, R47 và OTA giữ nguyên.
- Tiếp theo dùng kit PrintSpineFix thay cho PrintOrderFix, chạy TAO_PRINTFIX.cmd, gửi GUI_LAI_R46_PrintSpineFix.zip; test 11 trang, văn bản chẵn, trang ngang ở cả hai mặt, toàn ngang; mép trên trang ngang về gáy và đúng cặp trang.

## R46-PrintOrderFix · Sửa lệch thứ tự tài liệu lẻ trang · 16/12/2026

Chủ dự án báo in hai mặt bản PrintR16Quick sai thứ tự; tài liệu test lưu metadata 11 trang, hai section A4 dọc/ngang. R16Quick gửi pass2 bắt đầu bằng mặt trắng; nếu driver bỏ trang trắng thì có thể lệch mọi cặp sau (giả thuyết từ mã, chưa xác minh giấy). Sửa duy nhất luồng in. Với chỉ mặt trắng cuối tập, in mặt sau thật trước; Canon LBP2900 (Copy 1) A4 dọc mặc định last-first: lượt 1 10,8,6,4,2; lật/nạp nguyên 5 tờ một lần lên giấy mới còn trong khay (tờ trang 2 vào trước), nhấn tiếp tục; lượt 2 1,3,5,7,9,11, cuối tự lấy tờ mới, không gửi mặt XPS trắng. Tài liệu chẵn giữ R16; chỉ mặt trước không cần nạp lại; mặt trắng giữa các bản cần driver không bỏ trắng, cảnh báo trước khi in. Giữ XPS, phép xoay, khổ giấy R16; không hỏi sau lượt 2. Máy chưa biết cấu hình chọn trước lượt 1.

- [QuangNV_R46_PrintOrderFix_Tao_EXE_TEST.zip](https://drive.google.com/file/d/1t3ul5tA7-YCEfxdrBIGFZcQJV1X9DauI/view?usp=drivesdk), 40109730 byte, SHA-256 `30e5cf3cc3d698759d058598021f805d5ba5c2595eb5d07e6d0acf270f5245f0`; Drive riêng, metadata SHA-256 khớp. Commit nguồn `e95d24a7ae73d6990eeb7994cdbbe994e4b8752d`, thẻ R46-printorderfix, delta bundle `306d7ead2f8c332ba2d44ecd326313e57710a3da59d1d16b5ce8310eb8d82559`, fetch và kiểm tra kết nối Git đạt. Không lưu tài liệu người dùng trong kho nguồn.
- Chỉ SmartPrint.cs, DuplexUi.cs, Planner.cs, SelfTest.cs đổi so với R16 (Planner thêm trong lượt này); 6 nguồn R16 khác, 24 nguồn R46 ngoài in giữ nguyên hash. Kiểm 38 đầu vào, mô hình 38 tài nguyên chỉ đổi Home.dll. Mô phỏng lẻ 1–1000 trang và hai thứ tự nạp; bài native QNV_ORDERFIX_PASS được thêm vào gate Windows. Chưa biên dịch và chưa nghiệm thu in giấy. R46-test6/build22 vẫn là nền chuẩn hóa, V2/R47/OTA không đổi.
- Tiếp theo chạy TAO_PRINTFIX.cmd, gửi GUI_LAI_R46_PrintOrderFix.zip, thử tài liệu 11 trang trên Canon, kiểm đủ 6 tờ và đúng cặp/chiều. Nếu còn sai cần quan sát cặp trang từng tờ thay vì đoán tiếp.

## R46-PrintR16Quick TEST · Biên dịch Windows đạt · 16/12/2026

Nhận [GUI_LAI_R46_PrintR16Quick.zip](https://drive.google.com/file/d/1A5xIvMNmzOGlbiV8ls5q2SIp5SZkYiqP/view?usp=drivesdk); SHA-256 `5fb555c32e1d4970b01d206b80ce3ede152cd23cdbdc0ca2487af4c9ea1a19cb`. 38/38 đầu vào, 6/6 đầu ra, x86/x64 đều đạt QNV_R16_QUICK_PASS và fixture R16 (6.000 plan/parity, 8.190 common-feed, XPS, writer), 25 callback COM không đổi. Năm cảnh báo FormattedText CS0618 không chặn build. Không suy rộng thành nghiệm thu bản in giấy.

- [QuangNV_Setup_1.0.8_R46_PrintR16Quick_TEST.exe](https://drive.google.com/file/d/1JyF3g09_ede7aTAVgMrWqw9Yz-cVhOgY/view?usp=drivesdk), 63177728 byte, SHA-256 `ec21d3c0ca73202ef27fea835d539e0640893775110c8567a2ab9ee2c06a8841`; tái tạo độc lập trùng chính xác bộ cài Windows. 38/38 tài nguyên đối chiếu manifest, 37 giữ nguyên gồm mẫu Word chuẩn hóa và từ điển; chỉ Home.dll thay đổi.
- [QuangNV_R46_PrintR16Quick_TEST_Source.zip](https://drive.google.com/file/d/1n_TB4SgXjK5lZKK67fT4TtK8EZcGSWgs/view?usp=drivesdk), SHA-256 `64cd6c1634bc0a65dbea5386f27698cc69db8618b84eb8f7ce4afc533776ba8d`; đầy đủ kit nguồn, ZIP native, script tái tạo và delta Git, commit `b579bc4dccced638567b195aa9df17a83ace4709`, thẻ R46-printr16quick-test1, bundle SHA-256 `209a37b8afae679aa8441cb7035d2573343e7bcf29705cc5f07d62a11f3b3f3a`. Git fetch và kiểm tra kết nối đạt. Cả 3 tệp Drive riêng đã đối chiếu SHA-256.
- Nghiệm thu thực tế Canon LBP2900 (Copy 1), A4 dọc: in chẵn/lẻ, ngang/dọc đan xen; lật nguyên tập một lần, lượt 2 chỉ nhấn tiếp tục, không xác nhận sau lượt 2; kiểm thứ tự, chiều và chất lượng in. Kiểm lại chuẩn hóa trên bản sao. R46-test6/build22 là nền đã nghiệm thu chuẩn hóa, V2/R47/OTA giữ nguyên.

## R46-PrintR16Quick · Một lần lật giấy, không nhập ở lượt 2 · 16/12/2026

Chủ dự án phản hồi bản PrintR16 TEST vẫn yêu cầu hai lựa chọn khi nạp lại giấy trên Canon LBP2900 (Copy 1). Sửa luồng thao tác, không thay thuật toán ghép trang/vector R16. Nhận diện Canon LBP2900 và hậu tố Windows (Copy n), A4 dọc: mặc định BLANK_UP|HEAD|R0 (thứ tự lùi R16), ưu tiên cấu hình nạp đầy đủ đã lưu. In lượt 1, lật cả tập một lần, chỉ nhấn Tiếp tục in lượt 2; không có dropdown hoặc thông báo xác nhận sau lượt 2. Giữ xử lý lỗi và chống gửi lặp; nhận lệnh không đồng nghĩa in giấy xong. Máy/hướng/khổ chưa có cấu hình chọn trước lượt 1, không đoán cách nạp. Một tập cùng hướng tối đa 1000 tờ (giới hạn XPS), không chia cứng 50 tờ; trên 50 báo kiểm sức chứa khay trước khi in. Khổ không tương thích in riêng. Giữ mặt trắng R16; driver phải không bỏ trang trắng.

- [Kit nguồn và tạo EXE TEST](https://drive.google.com/file/d/10Cw9Oehzy-EvPJBduIpUnY2yxR0Ka0RR/view), 39899789 byte, SHA-256 `ef8e873f6db53ca3532a029ee4fe47f269799d6724d7b6c2ea72054bb650e713`; metadata Drive khớp SHA-256, kho riêng của chủ dự án. Commit nguồn `c72b20f10d9e85517676f6d5515a116acfc313dc`, thẻ R46-printr16quick, delta bundle SHA-256 `a3b51d1ddff9770d6a316bf2a20194af304511b525d4b2fe01835fcbe429699a`, fetch và kiểm tra kết nối Git đạt.
- 38/38 đầu vào; chỉ 3 tệp nguồn thay đổi (SmartPrint.cs, DuplexUi.cs, SelfTest.cs), 7 tệp R16 còn lại và 24 tệp ngoài phạm vi in khớp SHA-256; mô hình đóng gói 38 tài nguyên chỉ Home.dll đổi. Kiểm thử native cũ R16 giữ nguyên, bổ sung nhận diện alias, cấu hình đã lưu, một lần nạp, không ô nhập lượt 2. Chưa biên dịch Windows/chưa nghiệm thu in giấy, không tăng số bộ cài đã xác minh. R46-test6/build22 vẫn là nền chuẩn hóa đã nghiệm thu; giữ nguyên V2, R47 và OTA.
- Tiếp theo: chạy TAO_PRINTFIX.cmd trên Windows, gửi GUI_LAI_R46_PrintR16Quick.zip; kiểm in thực tế Canon Copy 1 cả chẵn/lẻ và ngang/dọc xen kẽ, giữ độ nét, kích thước, thứ tự; kiểm chuẩn hóa hồi quy.

## R46-PrintR16 TEST · Biên dịch Windows đạt · 16/12/2026

Nhận [GUI_LAI_R46_PrintR16.zip](https://drive.google.com/file/d/1O_2ljDqjrU3fYACIJkcFNwLZzTZSdL1W/view), SHA-256 `6c8180d505d946ee066599772482969a0abe468b7ebb3a0dd646b10df8b54321`. Đối chiếu 38/38 đầu vào, 6/6 đầu ra; R16_EXACT_SOURCE_PASS runtime=8 tests=2 retained=24, HomeAudit 25 callback giữ nguyên, x86/x64 đều đạt fixture gốc R16 (6.000 kế hoạch, 6.000 parity, 8.190 common-feed, XPS và writer). 5 cảnh báo FormattedText CS0618, không chặn build. Không suy rộng sang nghiệm thu in giấy.

- [Bộ cài EXE TEST](https://drive.google.com/file/d/1T8XxyUqXU-exrGBTQtnXaNWSaNyP6KOK/view), 63176704 byte, SHA-256 `a3c55b00c9009ae320406ddc5b66f73ae8f6a9b31934de3266650716d37974d4`. Tái tạo độc lập trùng SHA-256 Windows. Manifest và bảng 38 tài nguyên khớp từng mục, 37 giữ nguyên, chỉ Home.dll đổi. Giữ mẫu Word chuẩn hóa và từ điển từng byte.
- [Kho nguồn TEST đầy đủ](https://drive.google.com/file/d/14spMOamDheJvTlb43qy-3FkAbCSJViwS/view), SHA-256 `34191fa8d587bc0f2ff9de6c525df1164ae4a14add158b3eb5b63543a2994f2e`; gồm kit gốc, kết quả Windows, script tái tạo, delta Git và kiểm chứng. Commit `2cbe66f13fb9081e62baa6a768ecd99ac14b0099`, thẻ R46-printr16-test1, bundle SHA-256 `d7ee1520ffc28e139b165e8277e315f2fb26c5606c3135e577ade5d2ec94309e`, Git fsck đạt. Đã đọc lại cả 3 file Drive trùng byte.
- Cài và nghiệm thu in thực tế theo R16 trên cùng máy in; đánh giá chuẩn hóa trên bản sao. Giữ nguyên các mốc R46-test6, PrintFix2 và V2/R47. Chưa ký số, OTA không đổi.

## R46-PrintR16 · Khôi phục chức năng in R16 · 16/12/2026

Chủ dự án yêu cầu rõ chức năng in về đúng R16, chức năng khác giữ bản hiện tại. Đối chiếu thẻ R16 Caret `d9ef5e6fbddf9fbccc52da85bff1c1f265744c70` phục dựng từ gói BUILD_REVIEW; R15 và R16 trùng mã Home. Chưa tải lại EXE R16 lịch sử. Phục hồi nguyên byte 8 tệp in (AllSheetsPreview, DuplexUi, Planner, PrintSubmission, PrinterStatus, SmartPrintBridge, SmartPrint, VectorPrint) và 2 fixture SelfTest/VectorPrintFixture. Giữ 24 tệp đầu vào hiện tại ngoài phạm vi in, gồm VBA, Ribbon, Progress, UnifiedBridge, từ điển. Dùng nền EXE R46-test6 vì mẫu Word đã nghiệm thu và 37 tài nguyên ngoài Home.dll giống PrintFix2. Không ghép thuật toán in sau R16.

- R16 nguyên bản có tối đa 50 tờ/tập, lựa chọn nạp khi chưa hiệu chỉnh, hộp theo dõi lượt 2 tự đóng khi có trạng thái phù hợp và xác nhận giữa các tập. Giữ đúng hành vi này theo yêu cầu mới nhất, kể cả các giới hạn in cũ.
- [Kit nguồn đầy đủ R46-PrintR16](https://drive.google.com/file/d/1-tc4yuImWccPLHqCK7V4EOoxUj1Yu_dq/view), 39689662 byte, SHA-256 `21b7de0e49ef6d47aa749758353eea837b4de04978a790bffab611d0ac9a19d7`; đọc lại Drive trùng. Delta bundle có cả PrintFix1/2/test1 và PrintR16, SHA-256 `b582e202214fe9144d8d0e3cd9614c53aa7f184900509f5d857e28be19a371cd`, fetch và Git fsck đạt, commit `5f7f273a38129f8d0b5d9031fc6c9178273cb358`.
- Kiểm 38 đầu vào, 10 tệp khớp R16 và 24 tệp khớp R46. Mô hình đóng gói 38 tài nguyên chỉ Home.dll đổi. Bộ dựng Windows kiểm mã băm, COM/Ribbon và fixture R16; giữ DOTM và từ điển. Chưa compile Windows, chưa in giấy. Chạy TAO_PRINTFIX.cmd, nhận QuangNV_Setup_1.0.8_R46_PrintR16_TEST.exe và gửi GUI_LAI_R46_PrintR16.zip. PrintFix2 TEST và test6 giữ riêng, R47/V2/OTA giữ nguyên.

## R46-PrintFix2 TEST · Windows build thành công · 16/12/2026

Nhận [GUI_LAI_R46_PrintFix2.zip](https://drive.google.com/file/d/1dovtI2VfzTr6D0tJc6W_RtWZeSQ-xvfc/view), SHA-256 `4cc514f254f2bd9aaa88e2b8bfaf80010db13513d6337fc73caf796e0ce1bf8d`. CRC đạt, 37/37 đầu vào đúng kit, 6/6 đầu ra khớp. HomeAudit đạt 25 callback COM giữ nguyên; x86 và x64 đạt R46_PRINTFIX2_UI_PASS, R42_LANDSCAPE_PAIR_PASS, R42_XPS_BACK_ROTATION_PASS, R41_FRESH_LAST_PASS lengths=1000, 6.000 kế hoạch/trị parity, 8.190 common-feed patterns và các kiểm thử cũ. 5 cảnh báo CS0618 FormattedText, không chặn build. Các kiểm thử fixture không chứng minh giấy in thực tế.

- [EXE TEST đã xác minh](https://drive.google.com/file/d/1snrIbwsFTn8qQfGOaJzHYTegzGsL2fvK/view), 63182848 byte, SHA-256 `6511a1c74124ef62c56c474c1451a2b8956bde973c10f41e87443f08057deef8`. Tái tạo độc lập từ EXE test6 và Home.dll Windows, trùng mã băm Windows, manifest và bảng 38 tài nguyên. Chỉ Home.dll thay đổi, 37/38 tài nguyên giữ nguyên từng byte, gồm mẫu Word đã nghiệm thu `7c8bee379e18114b1e75fe4ea1b6e1e64d6160d0ceac84a98c489e3764198999` và từ điển. Nguồn được bảo toàn đúng PrintFix2.
- [Kho nguồn TEST hoàn chỉnh](https://drive.google.com/file/d/10gY3Q23ilteQeVFoLLiT4roM3N3IQhwz/view), SHA-256 `47a4d38fce9e3f0acade91e3ae0b001616f674a191e1bb8c753ea8a52f1ea44c`. Gồm kit nguồn gốc, ZIP kết quả, script phục hồi, kết quả kiểm và delta Git test1. Thẻ `R46-printfix2-test1` commit `9cec4cf00132236dc0c18d1054c2adaae53b2565`, fetch vào kho phục hồi và Git fsck đạt. Đã tải lại các tệp Drive để đối chiếu.
- Cài EXE TEST mới, kiểm in 5/11/12 trang dọc ngang xen kẽ, giữ đúng thứ tự và chiều, lật/nạp lại nguyên tập một lần, bấm Tiếp tục in, không xác nhận sau khi Windows nhận lượt hai. Kiểm thêm in một mặt và chuẩn hóa trên bản sao mẫu. Chưa nghiệm thu giấy. R46-test6 giữ vai trò nền ổn định, chưa OTA, chưa ký số, V2/R47 không thay đổi.

## R46-PrintFix2 · Giữ đúng bản sửa in R42 gần nhất · 16/12/2026

Theo yêu cầu chủ dự án giữ nguyên chức năng của bản sửa in trước, đối chiếu R42-test1 (mốc cuối sửa chiều ngang và gáy) từ R42_Verification.json. SHA-256 Home.dll đã xác minh trên R42 là `cc9d1fa6f22e81f9ba7818691be69566a976675227314dfd4993511e2c80c80d`, trùng DLL lấy trực tiếp từ EXE R46-test6. Toàn bộ mã Home R42 và R46-test6 giống nhau. PrintFix2 thay thế PrintFix1 (giữ riêng nguồn mốc cũ): bỏ mở rộng preset Canon cho trang chẵn, giữ đúng điều kiện FreshLast của R42. Giữ nguyên thứ tự, hướng, kích thước, XPS, Ribbon, hồ sơ máy in và mọi chức năng khác. Chỉ chuyển chọn cách nạp chưa hiệu chỉnh trước lượt 1 và bỏ hộp xác nhận sau lượt 2. Chủ dự án lật giấy một lần và bấm Tiếp tục in, sau khi Windows nhận lệnh lượt 2 tự đóng.

- [Nguồn và bộ dựng PrintFix2](https://drive.google.com/file/d/1ZDfUSXbb3nc2EjtENhvK45xMSK3anQPC/view), SHA-256 `ae9290565b09de2ae2fade03b8ada0576629c9e6ef72027da911097746ce80f4`, 39473768 byte. Drive đọc lại khớp; trong kit đã có delta Git cả PrintFix1 và PrintFix2, SHA-256 `7a9a9d8fd33b4b154d6675c8861584966d76d592897c4fb3ab74dba40db1aa3b`; fetch thử trên bản sao mới của kho R46, Git fsck đạt; commit `467e8c7d2959e64a97615059ba7d76ea1bb14ba0`. Bản test6 gốc giữ nguyên.
- Kiểm tra tĩnh đối chiếu toàn bộ nguồn R42: chỉ SmartPrint.cs, DuplexUi.cs và SelfTest.cs khác; lập kế hoạch, XPS, driver, xem trước, COM Ribbon giữ nguyên từng byte. Kiểm 37 đầu vào, mô hình 38 tài nguyên chỉ đổi Home.dll, mô phỏng 16.380 tổ hợp hướng và 5.070 trường hợp thứ tự đạt. Chưa biên dịch Windows hoặc in giấy. Dùng PrintFix2, chạy TAO_PRINTFIX.cmd, trả GUI_LAI_R46_PrintFix2.zip hoặc lỗi. V2/R47 không đổi, không OTA.

## R46-PrintFix1 · Khôi phục luồng in hai mặt · 16/12/2026

Chủ dự án báo chức năng in bản cuối hôm qua khác trước, yêu cầu in hai mặt thủ công lật nguyên tập một lần, không xác nhận sau lượt 2. Đối chiếu R42–R45 và R46-build22: toàn bộ Home source trùng từng byte; DLL Home trong EXE R45 và R46-test6 cùng SHA-256 `cc9d1fa6f22e81f9ba7818691be69566a976675227314dfd4993511e2c80c80d`. Hai điểm trong luồng hiện hành là hộp CompletionDialog theo dõi lượt 2 (có thể chờ lâu, yêu cầu đóng khi báo lỗi) và hộp lựa chọn khi hồ sơ máy in không khớp. Chưa quan sát trực tiếp cấu hình máy in của chủ dự án.

- Nền đã nghiệm thu R46-test6/build22 giữ nguyên. Chỉ sửa SmartPrint.cs và DuplexUi.cs, bổ sung kiểm thử SelfTest.cs. Khi Windows nhận lệnh lượt 2, đóng giao diện ngay, không hỏi xác nhận hoàn thành; vẫn xử lý lỗi gửi lệnh và không tự in lại. Giữ nguyên luồng lập kế hoạch, XPS, xoay mặt sau, ngắt theo hướng, một mặt và hai mặt tự động. Máy đã hiệu chỉnh dùng cấu hình lưu; Canon LBP2900 A4 dọc một bản 1-up đủ điều kiện dùng preset cũ cho cả trang chẵn và lẻ. Máy chưa có cấu hình phải chọn trước lượt 1, sau lật giấy chỉ bấm Tiếp tục in. Không thể suy ra giấy đã nạp bằng bộ đếm thời gian.
- [Gói đầy đủ nguồn + bộ dựng R46-PrintFix1](https://drive.google.com/file/d/1ZLZKbY7yJM65WGJxtQu1yFE_df4KSRx4/view) (39471176 byte, SHA-256 `ecc45f29d12700ad2bd1e7e17a52a178821bcdf0aa7ad78daae86d711383f94a`). Đã lưu Drive riêng, đọc lại đối chiếu. [Kho nền](https://drive.google.com/file/d/1yaWj5bgKx5V7AxdhdSm0H6Q3cGiWIsqP/view) giữ nguyên. Delta Git `R46_PrintFix1_delta.bundle` trong kit, SHA-256 `69446d65896b4eeb630383bcf0cf9a41953e0ada9660cd9c51365755b8b3ace4`, commit `02e3697298bcc454cacd6717734c62a5dca76cf5` từ test6, đã thử fetch lên kho phục hồi và git fsck đạt.
- Kiểm 37 đầu vào, mô hình đóng gói xác minh 38 tài nguyên chỉ Home.dll được phép đổi. Template DOTM nghiệm thu giữ SHA-256 `7c8bee379e18114b1e75fe4ea1b6e1e64d6160d0ceac84a98c489e3764198999`, không dựng lại VBA. Mô phỏng hướng giấy 16.380 tổ hợp và thứ tự 5.070 trường hợp đạt. Chưa biên dịch C# trên Windows, chưa tạo EXE hoặc in giấy. Không OTA; V2/R47 không đổi.
- Giải nén gói, đóng Word, chạy TAO_PRINTFIX.cmd. Khi thành công nhận EXE mới và GUI_LAI_R46_PrintFix1.zip. Gửi ZIP kết quả để xác minh. Nếu lỗi gửi LOI_R46_PrintFix1.zip hoặc Start.txt. Kiểm giấy 5/11/12 trang, ngang dọc, một lần lật và không xác nhận cuối. Bản cài ổn định vẫn là R46-test6.

## Khôi phục V1 · 16/12/2026

- [Nguồn build22](https://drive.google.com/file/d/1Hq3EIdQiB8VBscsa0_g3xVuCbt_YusE8/view) · [EXE test6](https://drive.google.com/file/d/1DmNxMxo5zg3KNIJFqh5RwmnD7WuzA8Yw/view) · [Kết quả Word](https://drive.google.com/file/d/1WJA_yadQx4745j2iy6hLutAMGthEBswE/view) · [Kho Git riêng đủ các mốc R46](https://drive.google.com/file/d/1yaWj5bgKx5V7AxdhdSm0H6Q3cGiWIsqP/view).
- Mở README.md trong gói tổng hợp, dùng nhánh `v1-r46-accepted`, thẻ `R46-test6`. Mã nguồn nằm ở `R46/QuangNV_R46_TEST`. Hai thẻ build22 và test6 có cùng cây nguồn. Commit test6 trong kho riêng là `132191d967477fa79e1407e611c44f5f124da5f2`.
- Kho `QuangNV_V1_R46_build22_test6_Source_20261216.zip` có 97.266.221 byte. SHA-256 `79ff8195fb7101aaff3c93cfb117a9495dfe7139bdae4ccaced60e0409913bdb`. Đã tải lại từ Drive, so từng byte và kiểm CRC. Các gói gốc còn nguyên.
- Giữ 77 thẻ trước R46 và thẻ build1 gốc. Phục dựng 28 thẻ tiếp theo từ các gói lưu riêng, tổng cộng 106 thẻ. Kiểm tra Git và khôi phục từ bản sao mới thành công. Đủ 23 ZIP gồm build1–22 và 14a, mỗi gói có 52 tệp và 49 mã băm đầu vào. Cả 23 ZIP khớp SHA-256 gốc.
- Đối chiếu 6 bộ kết quả Word, mỗi bộ có 49 đầu vào và 19 đầu ra. Đóng gói lại 6 EXE từ kết quả biên dịch đã lưu, khớp cả 6 mã băm trên Drive. EXE test6 khớp từng byte. Chưa biên dịch lại trên Windows, kiểm in giấy hay nghiệm thu toàn bộ sản phẩm trong lần lưu này. Chưa xác minh mọi biến thể trước R46.
- Các ghi chú cũ về thiếu thẻ R46 và chờ thử chuẩn hóa test6 bên dưới phản ánh thời điểm ghi nhận. Từ mốc này lưu nguồn từng bản trên Drive, đối chiếu mã băm và cập nhật GitHub.

## NGHIỆM THU R46-test6 · 15/12/2026, 22:17 (UTC+7)

Chủ dự án xác nhận: "ok, đã chuẩn hóa ok, bạn lưu hồ sơ đi, xem chú ý lưu đủ mã nguồn lên drive". Chốt R46-test6 / build22 là nền chuẩn hóa đã đạt cả kỹ thuật và thực tế theo xác nhận người dùng. Không suy rộng sang nghiệm thu in giấy hay toàn bộ tính năng; không OTA, chưa ký số; V2/R47 độc lập, giữ nguyên.

- [Kit nguồn build22 đầy đủ](https://drive.google.com/file/d/1Hq3EIdQiB8VBscsa0_g3xVuCbt_YusE8/view): tải lại từ Drive, ZIP CRC đạt, 52 tệp, 49/49 SHA256SUMS đạt, SHA-256 ZIP `3838a51a8dda14a24eb01f838711c8114849d30c51dcb93d184a05cc07d0c686`.
- [EXE đã nghiệm thu chuẩn hóa](https://drive.google.com/file/d/1DmNxMxo5zg3KNIJFqh5RwmnD7WuzA8Yw/view), [kết quả native build22](https://drive.google.com/file/d/1WJA_yadQx4745j2iy6hLutAMGthEBswE/view), [kho nguồn nền R46](https://drive.google.com/file/d/1xkd5zysv3A1tN7TX55TsPgBqOLnKcUab/view): metadata SHA-256 đọc lại đúng; giữ nguồn nền cùng kit.
- [Danh mục nghiệm thu và khôi phục trên Drive](https://drive.google.com/file/d/1LYvZRrAJss7syFoxkjGnIYNOLAz3_MS9/view), SHA-256 `1cef1561946c1a7d47b07a952d44ceca74b024615663b54e7e37c33b6ca39a78`. Kiểm danh mục Drive đủ 23 kit build1–22 và build14a, 6 EXE TEST. Không khẳng định đã tải kiểm nội dung mọi kit cũ trong lượt này. Các tag lịch sử trong Git bundle tích lũy còn thiếu.
- Tiếp tục từ build22, giữ phần chuẩn hóa đã đạt; không làm lại từ đầu; lưu đầy đủ nguồn từng phiên bản trên Drive, cập nhật GitHub; xử lý bình thường, không tự hạn chế token.

## R46-build14 · Hiệu chỉnh độ dài đường kẻ tên cơ quan · 15/12/2026

Build13 native Word 19:11–19:12: VBA biên dịch đạt; 3 lượt đã thực thi status=2 và SIGNATURE_XML_PASS; case=0 pass=1 dừng tại `agency rule length case=0 pass=1` (13F0/5104), case=1 hai lượt đạt cả B13_HEADER_PASS, nation_lines=1, signature_one_page=True, Redo đạt. Không chạy case0 pass2 hoặc đối chứng âm tính sau lỗi, không tạo EXE. Không kết luận mọi ca đã đạt. Log không ghi độ rộng đo thực tế nên chưa xác định mức chênh lệch; mã build13 dùng ước lượng độ rộng chữ/ký tự và đặt scaling một lần, gate đo trực tiếp hiển thị.

Build14 chỉ sửa QNV46_B13_RuleFit ở nhánh đường kẻ tên cơ quan một dòng, bổ sung QNV46_B14_VisibleWidth (GetPoint theo Word Print View, fallback vị trí ngang đầu/cuối). Sau định dạng ban đầu và Repaginate, đo tỷ lệ thật, hiệu chỉnh scaling hướng tới 40% tối đa 4 vòng đo/3 lần hiệu chỉnh, giới hạn 20–250%; nếu có số đo nhưng sai ngoài 32–51% không xác nhận đạt. Nếu không có hình học Word, giữ ước lượng và gate độc lập vẫn bắt buộc đo. Không sửa ký tự đường kẻ, nhánh tên nhiều dòng, đường kẻ tiêu ngữ, vùng ký, lề, số trang, bảng, giãn thân bài, các thuật toán khác. Có thể cuộn cửa sổ khi đo; không thay selection hoặc nội dung. Build.vbs bổ sung log text_pt/rule_pt trước gate cũ, không giảm điều kiện kiểm thử. Tĩnh: 47/52 tệp giữ nguyên, 49/49 mã băm đầu vào và CRC đạt; phục hồi đúng một hàm và bỏ helper tái tạo Module1.bas build13 từng byte. Chưa chạy Word native build14, chưa biết phép hiệu chỉnh có khắc phục trên máy người dùng.

- [Nguồn và kit build14](https://drive.google.com/file/d/19WxL-_Xc5KD-IoH_-rMSm3SBubWh2GER/view), 36.334.476 byte, SHA-256 `a02c1095e418bd103cbc07286ddf0b5430d216d7a69f71bbe99894b70971509c`.
- [Log lỗi build13](https://drive.google.com/file/d/1prwPcF6ipL4P1NK3skonAy5CE1kp2H0e/view), SHA-256 `5b9896cf7c864f4369e1d1e679b3d5977b9bd6141405cd4c4101b719be87271d`. Drive readback xác nhận cả hai.

Chạy TAO_R46.cmd một lần trên bản gốc và 4 đối chứng đúng loại; cần đủ gate native và kiểm thực tế Ribbon. R46-test3 là EXE TEST đã qua kỹ thuật nhưng chưa đạt bố cục thực tế; R46-test2 dự phòng. R47/V2 không đổi; chưa OTA. Kit nguồn đầy đủ từng mốc đã lưu Drive; bundle Git tích lũy thiếu tag mới.

## R46-test6 · Build22 đạt gate nội dung và vùng ký · 15/12/2026

[GUI_LAI_R46_build22_native.zip](https://drive.google.com/file/d/1WJA_yadQx4745j2iy6hLutAMGthEBswE/view), 4.778.977 byte, SHA-256 `fe5afe234c771a55baeb2477afd01ff4f68f29a09fc25f793cb69851dbfe03c5`. CRC ZIP đạt; đối chiếu 49/49 hash đầu vào với kit build22 và 19/19 hash đầu ra đạt. Word compile/readback complete; 4/4 R46_WORD_OK và SIGNATURE_XML_PASS, 6/6 R46_B22_BODY_PASS, R46_B20_LAYOUT_PASS và R46_B16_RULES_PASS gồm hai lượt Redo. Mỗi lượt kiểm 3 mục La Mã, 4 mục số, 2 mục chữ cái, thụt đầu dòng 36pt (1,27cm); 25 đoạn nội dung, 22 đoạn gạch đầu dòng, 9 mục, khoảng trước tiêu đề 12pt. 4/4 lượt SIGNATURE_LAYOUT_OK. Năm ca đối chứng status=2 không kích hoạt bảo vệ ký; near-match form=True, bốn loại thường form=False. R46_WORD_REPORT_PASS, R46_NEAR_MATCH_PASS, R46_NEGATIVE_ALL_PASS, QNV125_COMPILE_READBACK_COMPLETE, R46_CLASSIC_OK. HomeAudit và mô phỏng in x86/x64 đạt; chưa kiểm in giấy. Log biên dịch C# có cảnh báo API FormattedText cũ CS0618, không chặn build.

[EXE R46-test6](https://drive.google.com/file/d/1DmNxMxo5zg3KNIJFqh5RwmnD7WuzA8Yw/view), 62.746.624 byte, SHA-256 `017b97cc8c78be5e09007a40cd373ded7f5dd9b0bff3e86f6b4e4226d350948b`. Tái tạo độc lập theo Package46.cs từ R45.exe và Installed46.dotm; trùng tuyệt đối SHA-256 Windows. 38/38 tài nguyên kiểm tra, 37 giữ nguyên, chỉ QuangNV.dotm đổi. Trong DOTM chỉ word/vbaProject.bin và docProps/custom.xml đổi; VBA bin khớp native readback, hai Ribbon XML khớp nguồn. Đổi tên riêng test6, không đổi byte. [Kit mã nguồn build22](https://drive.google.com/file/d/1Hq3EIdQiB8VBscsa0_g3xVuCbt_YusE8/view), SHA-256 `3838a51a8dda14a24eb01f838711c8114849d30c51dcb93d184a05cc07d0c686`. Metadata Drive EXE và kết quả khớp mã băm. Chưa nghiệm thu sau cài và kiểm từ Ribbon thực tế; chưa ký số, không OTA. Tiếp theo cài test6 và chuẩn hóa bản gốc, kiểm 9 mục, thân bài, tiêu đề và vùng ký; không thay V2/R47. Kit nguồn từng bản lưu Drive; tag lịch sử tích lũy còn thiếu.

## R46-build22 · Chuẩn hóa cả các mục nội dung · 15/12/2026

Phản hồi thực tế test5: tiêu đề đã đạt; các mục I/II/III, 1./2., a)/b) chưa thụt đầu dòng. Tệp test_chuẩn hóa_R46.docx còn cho thấy khối ký tách trang. Đối chiếu nguồn build21: nhánh QNV43_Heading trong QNV45_FormatForm đặt FirstLineIndent=0; bộ kiểm thử cũng yêu cầu 0. Build22 chỉ trong nhánh biểu mẫu báo cáo thành tích bảo vệ chữ ký: các mục nội dung không dùng danh sách Word thật được thụt đầu dòng 1 hoặc 1,27 cm theo cấu hình hành chính, font Times New Roman 13–14, khoảng cách đoạn sau tối thiểu 6pt, giãn dòng 1–1,5. Giữ nguyên nhãn mục, chữ đậm/nghiêng, tiêu đề, 3 đường XML, bảng và các loại văn bản khác. Nếu các thử giãn dòng hợp lệ không gom được chữ ký, thử PageBreakBefore trên đoạn trống có sẵn ngay trước bảng ký, ngoài vùng bảo vệ; kiểm sở hữu Undo và toàn khối cùng trang, hoàn lại nếu không đạt. Không chèn ký tự, không sửa bảng ký hoặc xác nhận. Gate mới kiểm riêng cả 3 mục La Mã, 4 mục số, 2 mục chữ cái; kiểm font, thụt dòng, khoảng cách, giãn dòng, trạng thái ngắt trang khi Undo/Redo/lặp. Giữ mọi gate trước.

[Kit build22](https://drive.google.com/file/d/1Hq3EIdQiB8VBscsa0_g3xVuCbt_YusE8/view), 36.352.219 byte, SHA-256 `3838a51a8dda14a24eb01f838711c8114849d30c51dcb93d184a05cc07d0c686`. CRC, 49/49 hash và 5 đích macro được phép đạt; 45/52 tệp giữ nguyên; 1002/1004 thủ tục VBA cũ giữ nguyên theo bộ tách thủ tục, chỉ QNV45_FormatForm và QNV46_B13_ResolveBody sửa, thêm QNV46_B22_SignatureBreak. Mô phỏng OOXML trên bản kết quả người dùng: nhận diện 9 mục, chỉnh thụt dòng, thử ngắt trang trên đoạn trống trước bảng ký; giữ toàn văn bản và XML từ bảng ký đến cuối; render LibreOffice 5 trang, khối ký trọn trang 5. Không phải kết quả chạy VBA Word. Drive metadata khớp. Chưa biên dịch/chạy Word Windows, chưa EXE. Chạy TAO_R46.cmd trên file gốc và 4 đối chứng; trả ZIP. Sau gate phải thử Ribbon thực tế. Chủ dự án yêu cầu xử lý bình thường, không tự hạn chế token, ưu tiên chất lượng và giảm lượt thử; không cam kết thời gian xử lý hệ thống. V2/R47 không đổi, không OTA. Các kit đầy đủ lưu riêng Drive; tag bundle tích lũy vẫn thiếu.

## R46-test5 · Build21 đạt toàn bộ gate bố cục và đóng gói · 15/12/2026

[GUI_LAI_R46_build21_native.zip](https://drive.google.com/file/d/1aWxGvIzHhFMO4pJye71pfKQ5Yrh8XTsO/view), 4.772.762 byte, SHA-256 `8247526e7f33a0c837a304add0db96f3c0f8d5f050e30dedf6699c5a170d629c`. CRC đạt, Inputs.txt trùng kit build21 và 49/49 hash đầu vào khớp, 19/19 hash đầu ra khớp. Word compile/readback complete. 4/4 R46_WORD_OK, 4/4 SIGNATURE_XML_PASS, 6/6 R46_B16_RULES_PASS và 6/6 R46_B20_LAYOUT_PASS (gồm Redo hai ca). Mỗi gate bố cục ghi paragraphs=25, bullets=22, headings=9, title_before=12pt. Khối cơ quan mẫu gốc cách lề 2,51pt (0,89mm), ca tên dài giữ full width. Tỷ lệ đường kẻ mẫu gốc 39,69% / 99,63% / 39,99%. Năm đối chứng đạt, không kích hoạt ngoại lệ bảo vệ ký (near-match form=True, bốn ca thông thường form=False). R46_WORD_REPORT_PASS, R46_NEAR_MATCH_PASS, R46_NEGATIVE_ALL_PASS, QNV125_COMPILE_READBACK_COMPLETE, R46_CLASSIC_OK. Kiểm thử mô phỏng in x86/x64 đạt, chưa nghiệm thu in giấy.

[EXE R46-test5](https://drive.google.com/file/d/1tEuT97Sr2Q0hMj4dXypQe4iVjJOsw3zw/view), 62.743.040 byte, SHA-256 `1aa65e048b72d86d446eaf6572b2a94295da39ae71074ccf69bda4a34d46adcd`. Tái tạo độc lập từ R45.exe và Installed46.dotm trong kit/kết quả Windows, khớp tuyệt đối SHA-256 Windows. 38/38 tài nguyên xác minh, 37 giữ nguyên; chỉ QuangNV.dotm đổi, bên trong chỉ word/vbaProject.bin và docProps/custom.xml đổi. Đổi tên riêng test5, không đổi byte. [Kit mã nguồn build21](https://drive.google.com/file/d/1LTLC-1tYjFPclQfQEtbZkuUgvK1KivXi/view), SHA-256 `84eecfc544a9eb1aec9e233f7ae09bc1dd66bd91db097d1b29b68ce3b4dd8aa0`. Metadata Drive EXE và kết quả trùng SHA-256. Chưa kiểm tra thực tế Ribbon sau cài test5, chưa xác nhận người dùng chấp nhận bố cục, chưa ký số, không OTA. Cài trực tiếp test5, chuẩn hóa bản gốc test(3).docx, kiểm ba yêu cầu bố cục và vùng ký. V2/R47 giữ nguyên. Toàn bộ kit nguồn từng phiên bản lưu riêng Drive; tag lịch sử trong Git bundle vẫn thiếu.

## R46-build21 · Sửa danh sách macro kiểm thử · 15/12/2026

[Log build20](https://drive.google.com/file/d/1KDyCMcx01oxDdRPo5TLwAIOIr6dBLU8o/view), SHA-256 `8a6f25850b97cee63a374ec7eb4ac5bfc108aafb50539dcf10d6de81f7c55376`. CRC đạt; Inputs.txt trùng chính xác 49 hash manifest build20. Word biên dịch PASS; hai ca đầu đều status=2, SIGNATURE_XML_PASS, SIGNATURE_LAYOUT_OK, PAGE_OK, B20_BODY_FORMATTED, B16_RULES_PASS. Khối cơ quan ca gốc cách lề 2,51pt (0,89mm); ca tên dài qua kiểm full-width. Lỗi dừng 5105/13F1 Unexpected macro name trong cả hai ca: CheckBodyLayout20 gọi Macro46("TT_Opt") nhưng danh sách Select Case chưa có TT_Opt. Đối chiếu trực tiếp nguồn xác nhận TT_Opt là Public Function đọc cấu hình. Chưa chạy xong gate thụt dòng/khoảng cách, Undo/Redo, lượt lặp hoặc năm đối chứng; chưa EXE.

Build21 chỉ bổ sung TT_Opt vào danh sách gọi macro của Build.vbs, đồng bộ tên build21 trong CMD/C# và ghi chú. Kiểm tĩnh toàn bộ 5 đích Macro46 literal đều được phép và tồn tại dưới dạng Public Function/Sub trong Module1.bas; các gate cũ giữ nguyên từng byte khi hoàn nguyên dòng allowlist và nhãn phiên bản; 13/13 tệp VBA/form giữ nguyên; 46/52 tệp không đổi, CRC và 49/49 hash đạt. Không thay thuật toán nghiệp vụ, vùng ký, đường kẻ hoặc các chức năng khác.

[Kit nguồn build21](https://drive.google.com/file/d/1LTLC-1tYjFPclQfQEtbZkuUgvK1KivXi/view), 36.351.077 byte, SHA-256 `84eecfc544a9eb1aec9e233f7ae09bc1dd66bd91db097d1b29b68ce3b4dd8aa0`. Metadata Drive cả kit và log đã đối chiếu. Chưa chạy Word native build21; chạy TAO_R46.cmd trên test(3).docx gốc và 4 đối chứng, trả ZIP. Không bỏ gate, không OTA; V2/R47 giữ nguyên. R46-test4 là EXE TEST kỹ thuật gần nhất. Kit từng bản lưu riêng Drive; tag tích lũy còn thiếu.

## R46-build20 · Hoàn thiện thân bài, khoảng cách tiêu đề và khối cơ quan · 15/12/2026

Phản hồi thực tế sau cài R46-test4: ba đường kẻ và tiêu đề đã xử lý được; file test_s_chuẩn hóa.docx còn thụt đầu dòng chưa đồng nhất, khoảng cách với hộp quốc hiệu/tiêu ngữ chưa phù hợp và khối tên cơ quan chưa sát lề trái. Chỉ sửa nhánh biểu mẫu báo cáo thành tích đã nhận diện và bảo vệ chữ ký. Giữ nguyên ba đường XML, các hàm dựng/đo đường kẻ build19, vùng ký và các loại văn bản khác.

Build20: áp dụng TT123_BodyIndentCm (1 hoặc 1,27 cm theo cấu hình hành chính), căn đều, lề đoạn trái/phải 0, cách đoạn sau tối thiểu 6pt cho đoạn thường kể cả dấu -/+ gõ tay; giữ nguyên chữ, danh sách Word thật, tiêu đề mục và nội dung bảng. Khoảng trước tên loại văn bản tối thiểu 12pt là quy cách bố cục dự án, không khẳng định đây là một khoảng cách bắt buộc theo văn bản pháp luật. Thu gọn vùng sử dụng trong ô trái bằng padding, giữ hai dòng cơ quan căn giữa trong khối, không đổi độ rộng bảng/ô phải; tên dài đang xuống dòng giữ vùng sử dụng đầy đủ. Kiểm thử bổ sung thụt dòng, khoảng cách, vị trí khối trái và trạng thái định dạng trước/sau Undo/Redo/chạy lặp; giữ các gate đường kẻ, XML ký, cùng trang, lề, PAGE, 5 đối chứng.

Kiểm tra trực tiếp ZIP: 45/52 tệp giữ nguyên, CRC đạt, 49/49 hash đầu vào khớp. 1000/1003 thủ tục VBA cũ không đổi; chỉ sửa QNV45_Header, QNV46_B16_Rebuild, QNV45_FormatForm và thêm QNV46_B20_LeftBlock. Xem ảnh render mô phỏng độc lập từ bản test_s: 5 trang, khối cơ quan sát lề trái, thụt đầu dòng đồng nhất, tiêu đề cách rõ hơn, vùng ký trọn trang 5. Đối chiếu XML chuẩn hóa canonical từ bảng ký cuối đến hết tài liệu mô phỏng trùng bản test_s. Đây là mô phỏng OOXML, chưa phải kết quả chạy VBA/COM Word. Không đóng gói tài liệu cá nhân trong kit.

[Kit mã nguồn build20](https://drive.google.com/file/d/1hUN_qRqaiWeJ3cDNzd1iSXkkEU1-OGnc/view), 36.350.786 byte, SHA-256 `6dc59ad6a221b2dee083a57d9a9a9a56606824ada93c194474797f4ea13096d9`. Đã đối chiếu SHA-256 metadata Drive. Chưa chạy Word native, chưa có EXE build20. Chạy TAO_R46.cmd một lần trên bản gốc test(3).docx và 4 đối chứng, gửi ZIP kết quả. R46-test4 là bản EXE đã vượt qua gate kỹ thuật, field acceptance còn ba yêu cầu trên. Không OTA, giữ V2/R47 riêng. Tiếp tục ưu tiên hiệu quả tổng thể, không tiết kiệm token đến mức phải thử nhiều lần; không thể cam kết tốc độ hệ thống gấp đôi. Kit nguồn lưu riêng, bundle tích lũy còn thiếu tag.

## R46-test4 · Build19 đạt toàn bộ gate native và đóng gói · 15/12/2026

[GUI_LAI_R46_build19_native.zip](https://drive.google.com/file/d/1M11dpmo1ttJESW1yWiwZ1zAZSfek61SK/view), 4.762.938 byte, SHA-256 `70000df78b26e6962b19966dc3efe7cd8fe740cce36a99808e178468aa963ed1`: CRC đạt, 49/49 hash đầu vào trùng kit build19, 19/19 hash đầu ra đúng, 8/8 thành phần VBA readback khớp theo quy tắc Code() của builder. 4/4 lượt chuẩn hóa biểu mẫu (mẫu gốc và tên dài, mỗi ca hai lần) R46_WORD_OK, 4/4 SIGNATURE_XML_PASS, 6/6 R46_B16_RULES_PASS gồm hai lượt Redo, 15 phép đo font-point độc lập. Mẫu gốc tỷ lệ đường kẻ cơ quan 39,69%, tiêu ngữ 99,63%, trích yếu 39,99%. Tất cả 5 đối chứng status=2 và không kích hoạt ngoại lệ bảo vệ ký (near-match role vẫn form=True; bốn loại thông thường form=False). R46_WORD_REPORT_PASS, R46_NEAR_MATCH_PASS, R46_NEGATIVE_ALL_PASS, QNV125_COMPILE_READBACK_COMPLETE, R46_CLASSIC_OK. HomeAudit và mô phỏng in x86/x64 đạt; không suy rộng thành kiểm tra in giấy.

[EXE R46-test4](https://drive.google.com/file/d/1fXi0EZrb5vJZI5SYkCgbcLXQ28SOmLeh/view), 62.740.480 byte, SHA-256 `714d75e2c9ba75cc8a5eec4df03fa56d62f3442cde209bc9e7dad61e61aa5cf9`. Tái tạo độc lập từ nền R45 và Installed46.dotm khớp từng byte với SHA-256 Windows; 38/38 tài nguyên đối chiếu, 37 giữ nguyên, chỉ QuangNV.dotm thay đổi; trong DOTM chỉ word/vbaProject.bin và docProps/custom.xml khác. Ribbon nguyên trạng. [Nguồn đầy đủ build19](https://drive.google.com/file/d/1gBkcvyFymeKJ8H3Vl73ZKcsAW8qQbvDE/view), SHA-256 `6883b852238dba8a83da92d05ffb097466e04c33477d11be3690fb3ba754f6bb`. Đã đọc lại metadata Drive EXE và ZIP đúng mã băm. Đặt tên riêng test4, giữ bản cũ. Chưa nghiệm thu trực tiếp Ribbon sau cài hoặc bố cục thực tế theo người dùng; đo font độc lập không thay thế kiểm tra trực quan. Không OTA, không đổi R47/V2, chưa ký số. Tiếp theo cài test4, chuẩn hóa lại bản gốc test(3).docx và kiểm tra quốc hiệu, cơ quan, ba đường kẻ, vùng ký, các loại văn bản khác. Nguồn từng kit giữ riêng trên Drive; bundle tích lũy còn thiếu tag.

## R46-build19 · Xác minh kích thước đường kẻ bằng point, không phụ thuộc màn hình · 15/12/2026

[Log build18](https://drive.google.com/file/d/1AdxBCq1fb2gQaqMhxX_3fNR17NdPtP50/view), SHA-256 `9d1efb711b0ea0e185c079c8c3cac46f57ea88996a24e3de767f4c477ee1232e`, CRC đạt, 49/49 manifest đầu vào trùng. Biên dịch VBA PASS; cả hai ca đầu status=2, B18_ALL_PLANNED, B18_STAGED_OK, B16_RULES_REBUILT, FORM_TEXT_OK, PAGE_OK, SIGNATURE_LAYOUT_OK, SIGNATURE_PRESERVED và SIGNATURE_XML_PASS. Cả 3 đường XML được tạo; mẫu gốc width mục tiêu 56,0456/170,758/130,6872pt, ca tên dài 77,26681/170,758/130,6872pt. Bộ dựng dừng tại phép kiểm GetPoint độc lập dưới trích yếu (text_px=0, line_px=0, Shape.Width=130,65pt), cả hai ca pass1 code 13F0/5104. Đây là lỗi phép đo không có kết quả, chưa chứng minh đường kẻ sai hình học; chưa chạy Undo/Redo, lượt lặp, 5 đối chứng hay EXE build18. Phát hiện thêm lỗi tên EXE: Package46 đặt build18 nhưng TAO_R46.cmd kiểm tên build17.

Build19 kế thừa đúng kit build18, giữ nguyên 100% 13 tệp source VBA/form và các mã runtime, in, Ribbon, R47/V2. Thay riêng bộ kiểm thử: dùng chiều rộng thật của shape theo point và đo font cài trên Windows độc lập bằng GDI+ GenericTypographic 600 DPI; lấy font, cỡ, đậm, nghiêng, scaling, spacing từ Range Word, nhóm run nếu thuộc tính hỗn hợp. Không dùng bảng ước lượng VBA hoặc GetPoint để quyết định tỷ lệ. Đo font là phép kiểm độc lập theo metric, không phải đo trực tiếp ảnh render; giữ ngưỡng 32–51% hoặc 85–115% cho dòng đơn, toàn bộ gate kiểu nét, anchor, căn giữa, kích thước, vùng ký, lề, PAGE, Undo/Redo, lặp, 5 đối chứng và marker 6 lượt kiểm đường kẻ; yêu cầu tối thiểu 15 phép đo độc lập. Không đo được thì dừng. Input/output phép đo là tệp tạm cục bộ được xóa và không đưa vào ZIP kết quả. Sửa đồng bộ tên EXE trong CMD/Package46, không đổi bộ cài nền. Kiểm tra bằng font Liberation Serif gần tương thích trên Linux: các độ dài shape mẫu gốc phù hợp xấp xỉ với 40/100/40%; chưa phải phép đo Times New Roman Windows hoặc nghiệm thu Word.

[Kit build19 đầy đủ](https://drive.google.com/file/d/1gBkcvyFymeKJ8H3Vl73ZKcsAW8qQbvDE/view), 36.348.101 byte, SHA-256 `6883b852238dba8a83da92d05ffb097466e04c33477d11be3690fb3ba754f6bb`; 46/52 tệp nguyên vẹn, chỉ thay Build.vbs, Build46.cs, Package46.cs, SHA256SUMS, DOC_TRUOC.txt và TAO_R46.cmd; 49/49 hash, CRC đạt, Drive readback metadata cả kit và log khớp. Chưa có môi trường .NET/Word Windows để biên dịch chạy build19; chưa EXE, không OTA. Chạy TAO_R46.cmd một lần với file gốc và bốn đối chứng, trả ZIP. Sau native PASS phải nghiệm thu Ribbon thực tế. Chủ dự án ưu tiên tốc độ xử lý tổng thể và chất lượng hơn tiết kiệm token; gộp phân tích nguyên nhân, sửa và kiểm chứng, không bỏ gate để giao nhanh. Kit nguồn đầy đủ từng bản giữ trên Drive, cumulative tags còn thiếu.

## R46-build18 · Lập kế hoạch ba đường kẻ trước khi chèn XML · 15/12/2026

[Log build17](https://drive.google.com/file/d/1FEOhxbTdjOmmTsL0hAwq59hT89WTh27W/view), SHA-256 `9ac900f234c91288d8dafbce4d2ca934ba4a6bbb5738e4784b0e4aad335a4911`. CRC đạt, 49/49 Inputs.txt trùng manifest. Word biên dịch PASS; cả hai ca xóa 3 đường kẻ ký tự, chuyển 5 ngắt dòng mềm thành đoạn riêng, tạo thành công đường XML cơ quan và tiêu ngữ. Cả hai dừng tại B16_RULES_ERROR:create_3:0, status=4; không có marker gọi XML đường thứ ba, chưa chạy PAGE/kiểm thử đầy đủ. Quan sát log text_allowed, table_structure, signatures=True; chưa có gate XML cuối. Nguyên nhân cụ thể trong chuỗi điều kiện trước InsertXML chưa xác minh trên Word. Khả năng tái nhận diện Range sau khi chèn drawing và tính kích thước đoạn ngoài bảng không ổn định.

Build18 kế thừa đúng build17. Chỉ đổi QNV45_Header, QNV46_B16_Roles, QNV46_B16_Rebuild, thêm QNV46_B18_Lines; mọi nhánh khác và hàm InsertXML cũ giữ nguyên. Với báo cáo thành tích đã nhận diện: sau khi xóa đường cũ và tách đoạn, lập đủ ba anchor, khoảng trống và kích thước trước khi tạo shape. Dùng hàm QNV16R9_RuleTarget hiện có cho trích yếu; giữ phép tính trực tiếp đã tạo hai đường trong bảng ở build17 và có đường dự phòng R9 khi cần. Chèn theo thứ tự vị trí từ cuối về đầu, đối chiếu đúng đoạn bằng QNV16R9_Rebind; xác minh từng shape thật, vị trí neo, văn bản toàn story, biên thân bài và đuôi chữ ký. Khi lỗi chỉ dọn shape mới đã đăng ký ID và còn sở hữu Undo, không tự nhận đã hoàn nguyên toàn bộ văn bản. Dùng Range đoạn riêng ở ô đã tách thay vì suy tọa độ từ chuỗi toàn ô; giữ đường cũ với ngắt dòng mềm. Builder kiểm lại đoạn bằng Range độc lập, giữ 109 dòng Check46 cũ và thêm B18_ALL_PLANNED/B18_STAGED_OK, log từng pha. Giữ mọi gate bảo toàn XML vùng ký, vùng ký cùng trang, quốc hiệu, căn lề, PAGE, Undo/Redo, chạy lặp, 5 đối chứng và đóng gói; không nới tỷ lệ chiều dài đường kẻ.

[Kit đầy đủ build18](https://drive.google.com/file/d/1kVoqYtJnEYg7NmozlqUHryM6tczTlzSy/view), 36.282.370 byte, SHA-256 `69a0324d73e9e97e74138a61386149642a517eb81c05705069aa21a77348f894`. Kiểm tra CRC, manifest 49/49, 46/52 tệp giữ nguyên, 999/1002 thủ tục VBA cũ giữ nguyên; metadata Drive cả kit và log trùng. Chưa biên dịch/chạy Word Windows build18, chưa có EXE, chưa xác nhận nguyên nhân cuối. Chạy TAO_R46.cmd trên test(3).docx gốc và 4 đối chứng, trả ZIP; sau native PASS vẫn cần kiểm tra Ribbon thực tế. Không OTA, V2/R47 và các tính năng ổn định không đổi. Các kit nguồn riêng lưu Drive; tag bundle tích lũy chưa đủ.

## R46-build17 · Xử lý ký hiệu kết thúc ô bảng Word · 15/12/2026

[Log build16](https://drive.google.com/file/d/15UYLUlUA7x8s6dg2MlFLFPfbUl9lsoSS/view), SHA-256 `e18a3298e921f8fd0db6ce8fd55873c502c261fd35101691201e34738703a1e9`. CRC và 49/49 đầu vào khớp kit build16. VBA biên dịch PASS. Cả hai ca đầu status=4, B16_RULES_ERROR:delete_header_rule_text:0, Undo vẫn OWNED và đóng bình thường, MARGINS_OK, ISSUER_CHECKED, NATION_LAYOUT_OK, cấu trúc bảng và chữ ký còn nguyên theo quan sát log. Chưa đến bước tạo đường XML/PAGE hay kiểm thử đầy đủ. Không EXE.

Đối chiếu mã trực tiếp: build16 kiểm `Len(c.Range.Text) = c.Range.End - c.Range.Start`, trong khi dấu kết thúc ô Word trả CR+BEL như một cặp ký tự nhưng có thể chiếm một vị trí Range. Đây là lỗi logic xác định được trong nguồn, phù hợp với nhánh thất bại không phát sinh Err; log build16 chưa phân biệt được kiểm tra con nào dừng. Microsoft Learn Working with tables hướng dẫn MoveEnd wdCharacter,-1 để loại dấu cuối ô khỏi range đọc; Range.InsertParagraph thay range bằng một đoạn mới. Build17 chỉ sửa QNV46_B16_Edit và QNV46_B16_Rebuild, 1000/1002 thủ tục cũ giống từng byte. Đọc range nội dung đã loại dấu cuối ô; lấy lại ô sau mỗi chỉnh sửa; đối chiếu mapping ký tự cục bộ và chuỗi toàn story (không giả định độ dài string bằng tọa độ Range), dùng Range.Delete và InsertParagraph riêng cho token đã xác minh. Không xóa CR/BEL cuối ô. Đối chiếu chính xác toàn văn bản trước/sau, giữ Undo ownership, log từng pha B17_EDIT_FAIL, B17_CELL_RANGE, B17_CELL_DONE. Giữ mọi gate build16 byte-identical trừ nhãn và bổ sung hai ô hoàn tất; giữ hàm InsertXML và ba đường kẻ mới, vùng ký, phần thân, lề, PAGE, các ca đối chứng. Không sửa thuật toán chung.

Kiểm tra độc lập mô hình chuỗi/range trên XML test(3).docx và test_1.docx: mỗi mẫu có 2 đường kẻ dạng ký tự trong hai ô, 5 soft break; mô hình loại kẻ, chuyển break, giữ phần sau và chạy lại ổn định. Thử 100 ca mô hình biến thể ô bảng đạt; không phải chạy COM/VBA. 45/52 tệp nguyên trạng, 49/49 mã băm đầu vào mới, CRC đạt; reverse patch tái tạo Module1.bas build16 từng byte. [Kit build17](https://drive.google.com/file/d/1jZJO96xosGb7pljOlCdZeJmfbV7w-44j/view), 36.343.357 byte, SHA-256 `cd995244a47bb968cfbc793e40ae93ced359f199af446dc8044ebe11002f6613`; metadata Drive cả kit và log khớp. Chưa biên dịch hoặc chạy Word native build17; không EXE, không OTA. Tiếp theo chạy TAO_R46.cmd với bản gốc và bốn đối chứng; mọi gate phải đạt, sau đó kiểm Ribbon thực tế. Ưu tiên phân tích sâu và giảm số lượt thử, không tối ưu token bằng cách bỏ kiểm chứng. V2/R47 không đổi; nguồn từng kit lưu Drive, các tag lịch sử bundle vẫn thiếu.

## R46-build16 · Xóa đường kẻ cũ, dựng lại đường kẻ XML · 15/12/2026

Theo yêu cầu chủ dự án, bỏ phương pháp co ký tự gạch ngang trong riêng biểu mẫu báo cáo thành tích đã xác minh cấu trúc. [Log build15](https://drive.google.com/file/d/1mNYzwLbzlJ8ZHrCQQ9r81EXEmpy9bmib/view), SHA-256 `5e2f698ccc2536631d11f0f6f21473fad7f36073d178edf9d3b8b3d00ed6c31b`, CRC và 49/49 hash đầu vào khớp. Build15 vẫn không qua phép đo đường kẻ tên cơ quan; hai phép đo trong và sau macro mâu thuẫn. Không tiếp tục hiệu chỉnh hệ số Font.Scaling.

Build16 kế thừa build15; chỉ đổi QNV45_Header, QNV46_B13_HeaderFinish, QNV45_FormatForm và thêm 5 helper QNV46_B16_*. 994/997 thủ tục cũ giữ nguyên từng byte. Trong nhánh đã bảo vệ vùng ký: xóa các dãy ký tự kẻ và đường kẻ hình tự do cũ trong phần đầu đã xác định, xóa viền đoạn cũ, giữ các đoạn trống, chuyển ngắt dòng mềm trong hai ô đầu thành đoạn riêng. Dựng ba đường thẳng Word mới dưới cơ quan, tiêu ngữ và trích yếu bằng QNV16R9_CreateReplacement / QNV102F2_LineXML đã dùng trước đây, kích thước point lần lượt theo tỷ lệ 40%, 100%, 40%; không dùng hình chữ nhật ký tự gạch để tạo đường. Giữ các chữ khác nguyên trạng, chỉ cho phép thay đổi dấu kẻ và ngắt dòng đã nhận diện, không động vùng ký. Kiểm thử độc lập đối chiếu cấu trúc shape, bề rộng, căn giữa, vị trí neo, nét đen 0,5pt, không còn đường cũ/trùng, Undo/Redo cả hai ca, ổn định khi chạy lại. Giữ gate lề, PAGE, vùng ký cùng trang và XML nguyên trạng, năm đối chứng, không chấp nhận warning thay PASS. Không đổi V2/R47, AI, in, Ribbon, Offline.

Kiểm tra tĩnh 45/52 tệp kit giữ nguyên, 49/49 SHA-256 đầu vào, CRC ZIP đạt. Mô phỏng OOXML độc lập trên bản sao mẫu đã cân bố cục: 3 đường shape dùng cùng mẫu XML, render LibreOffice 5 trang, đường kẻ nhìn đúng vị trí, vùng ký và xác nhận trọn trang 5; XML vùng ký và các phần thân không đổi. Đây không phải kết quả chạy VBA hay biên dịch Word. [Kit đầy đủ build16](https://drive.google.com/file/d/1_W3HIk7MgEtZmBvp7bC-Mg0N3-3r3Kl4/view), 36.341.889 byte, SHA-256 `38fa80f378145a596f1ff8bf9462e300ae3d3cb9ad5d6fccb5003401c9223d15`, metadata Drive kiểm tra khớp. Chưa tạo EXE. Chạy TAO_R46.cmd một lần trên test(3).docx gốc và bốn đối chứng; trả GUI_LAI_R46.zip hoặc LOI_R46.zip. Chỉ giao EXE khi Word native đạt; vẫn cần kiểm tra thực tế từ Ribbon. Kit từng phiên bản lưu riêng Drive, bundle tích lũy chưa đủ tag.

## R46-build15 · Đối chiếu hình học ký tự đường kẻ · 15/12/2026

[Log build14a](https://drive.google.com/file/d/1JdKnGPyQWgL3O0gSsTfXTKx5LDIFyJyP/view), SHA-256 d3a7d87e1d8c43fe4f350ea41a86e8e59bedb95a2d256fc86b8e686086aa5d0f: CRC đạt, Inputs.txt trùng 49/49 manifest. Biên dịch VBA đạt; 3/3 lượt status=2, SIGNATURE_XML_PASS, SIGNATURE_LAYOUT_OK, MARGINS_OK, PAGE_OK, NATION_LAYOUT_OK; tên dài 2/2 R46_WORD_OK và Undo/Redo ca1 đạt. Mẫu gốc case0 pass1 dừng đúng 5104/13F0 agency rule length, chưa chạy lượt lặp mẫu gốc và 5 đối chứng. Log trong macro B14_RULE_GEOMETRY target=70.5, measured=70.17857, scaling=67%, trong khi phép kiểm sau macro tên cơ quan=174.85pt, đường kẻ=132.45pt (75.75%, mục tiêu 69.94pt). Tiêu ngữ 213.4/213pt đạt. Hai phép đo không nhất quán; chưa chứng minh nguyên nhân cụ thể, khả năng hình chữ nhật range cuối ô chứa khoảng trống hoặc khác trạng thái cập nhật màn hình. Không kết luận đã sửa hết.

Build15 kế thừa build14a, chỉ sửa QNV46_B13_RuleFit và thêm QNV46_B15_DashWidth: với tên cơ quan một dòng trong biểu mẫu đặc thù, đo dãy dấu bằng hai đoạn con không chạm ký tự kết thúc ô và khoảng tọa độ các ký tự bên trong; yêu cầu đồng thuận trước hiệu chỉnh Scaling. Tạm cập nhật hiển thị và khôi phục trạng thái, vị trí cuộn; kiểm tra sở hữu Undo sau đo. Nếu thiếu số đo đồng thuận thì báo chưa đạt, không tự coi là PASS. Không đổi tiêu ngữ, tên dài nhiều dòng, vùng ký, lề/thân/PAGE, văn bản khác, V2/R47, in/AI/Ribbon. Kiểm thử độc lập ghi full_rect_pt, interior_a_pt, interior_b_pt, caret_pt, accepted_pt và font_scaling; vẫn bắt buộc tỷ lệ độ dài thực 32–51% so với tên cơ quan, tiêu ngữ 85–115%, tất cả gate trước, Undo/Redo và 5 đối chứng. Giữ phép đo toàn dãy để chẩn đoán; dùng đoạn con và tọa độ để tránh sai số khoảng trống cuối ô. Chưa xác minh trên Word.

[Kit build15 đầy đủ](https://drive.google.com/file/d/1qMPL5RLy_i-RRyHEqraQTvRSRaAmYHDh/view), 36.336.791 byte, SHA-256 5eeab625c244a1687db74d61101eaf0dcfb3db735bce5c189c97ed06476459ab. Drive metadata xác minh trùng hash của cả kit và log. CRC và 49/49 hash đầu vào đạt; 45/52 tệp nguyên vẹn. Khôi phục đúng từng byte Module1.bas cũ khi bỏ helper và trả hàm sửa; toàn bộ gate VBScript cũ giống từng byte trừ lời gọi phép đo agency và nhãn phiên bản. 60 ca mô hình số học lượng tử điểm đo đạt, không phải kết quả Word. Chưa biên dịch/chạy Word build15, chưa có EXE. Chạy TAO_R46.cmd trên test(3).docx gốc, chọn 4 đối chứng, gửi ZIP. Không phát hành OTA, bản cũ giữ nguyên. Kit đầy đủ từng mốc lưu Drive, tag bundle tích lũy chưa đủ.

## R46-build14a · Hiệu chỉnh đường kẻ tên cơ quan theo hiển thị Word · 15/12/2026

Log [LOI_R46_build13_native.zip](https://drive.google.com/file/d/1nhNJiQupx7T_oHhO4BoqeD7NIIgARgts/view), SHA-256 `5b9896cf7c864f4369e1d1e679b3d5977b9bd6141405cd4c4101b719be87271d`: CRC ZIP đạt, 49/49 Inputs.txt khớp manifest build13. Word biên dịch VBA đạt; 3/3 lượt đã thực hiện status=2 và SIGNATURE_XML_PASS; mẫu gốc case0 pass1 có SIGNATURE_LAYOUT_OK, SIGNATURE_PRESERVED, MARGINS_OK, PAGE_OK, NATION_LAYOUT_OK, nhưng dừng tại FAIL agency rule length (5104/13F0). Chưa chạy lượt lặp mẫu gốc và 5 đối chứng. Ca tên dài case1 pass1/2 đạt đầy đủ header, vùng ký và Undo/Redo ca1. Chưa EXE.

Build14a kế thừa trực tiếp build13. Chỉ sửa QNV46_B13_RuleFit và thêm helper QNV46_B14_VisibleWidth. Khi tên cơ quan một dòng trong nhánh biểu mẫu đã bảo vệ, đo chiều rộng hiển thị Word, hiệu chỉnh Font.Scaling tối đa 5 lần trong 20–250%, mục tiêu 40% chiều dài tên cơ quan. Ưu tiên đo GetPoint sau cập nhật hiển thị, dùng tọa độ range dự phòng; cố gắng khôi phục vị trí cuộn, không chọn văn bản, không đổi ký tự, không chèn shape. Nếu không đo được, dùng cách ước lượng cũ có log; phép kiểm độc lập vẫn bắt buộc. Giữ đường xử lý tiêu ngữ, tên nhiều dòng, vùng ký, lề, số trang, thân bài, văn bản khác và mọi chức năng đã ổn định. Giữ ngưỡng kiểm độc lập 32–51% cho đường kẻ cơ quan và 85–115% cho tiêu ngữ, bổ sung số đo text_pt/rule_pt vào log. Không nới gate hoặc bỏ Undo/Redo, 5 đối chứng. Tên EXE riêng build14a.

[Kit đầy đủ build14a](https://drive.google.com/file/d/1gGVe_INWrvA0szQPab9lw4EYaxiDdkA6/view), 36.335.088 byte, SHA-256 `b82c526ff83905fd15b06b4e6dadbce98ae101101580ae0e766aec006c28d672`. 45/52 tệp giữ nguyên; 49/49 hash đầu vào và CRC đạt; đối chiếu toàn bộ Module1.bas chỉ thay một thủ tục và thêm một helper; 66 mô phỏng số học hồi tiếp trên mô hình tuyến tính có lượng tử điểm ảnh đạt (không phải Word). Drive metadata cả kit và log khớp. Phát hiện gói build14 đã tồn tại [trên Drive](https://drive.google.com/file/d/19WxL-_Xc5KD-IoH_-rMSm3SBubWh2GER/view), hash `a02c1095e418bd103cbc07286ddf0b5430d216d7a69f71bbe99894b70971509c`; giữ nguyên, không ghi đè. Chọn build14a làm mốc tiếp theo. Chưa chạy Word Windows build14a; chưa tạo EXE. Chạy TAO_R46.cmd một lần trên test(3).docx gốc và 4 đối chứng; trả GUI_LAI_R46.zip hoặc LOI_R46.zip. R46-test3 chưa đạt người dùng, không OTA, V2/R47 không đổi. Kit từng phiên bản lưu Drive; tag bundle tích lũy vẫn thiếu.

## R46-build13 · Sửa quốc hiệu, cơ quan và bố cục vùng ký · 15/12/2026

Phản hồi sau cài R46-test3: chưa hoàn tất chuẩn hóa test(3).docx, kết quả test_1.docx; quốc hiệu/tên cơ quan vẫn chưa đúng theo người dùng. Đối chiếu trực tiếp hai DOCX: vẫn 5 trang, bảng ký giữ 4819/4535 twip và thuộc tính ngắt hàng cũ. File kết quả có cache ngắt trang trong vùng ký, xác nhận sang trang tiếp; một run chữ ký bị tách tại cache, không thấy đổi nội dung/định dạng tương ứng. Lề phải 850→964 twip, rộng vùng ký 9354 twip so với vùng chữ 9241 twip. Tên cơ quan đã dùng viết tắt cho phép, quốc hiệu một dòng trong bản xem trước LibreOffice; tuy nhiên đường kẻ cũ chưa được cân theo chữ và hai khối chưa đạt yêu cầu người dùng. Không suy diễn chính xác mọi lỗi hiển thị Word từ LibreOffice. Không coi PASS build12 là nghiệm thu thực tế.

Build13 chỉ trong điều kiện bảo vệ cấu trúc đặc thù build11: cân hai cột sau xử lý tên cơ quan theo kích thước chữ và số dòng Word, ưu tiên gần tỷ lệ 45/55 khi cả hai khối vừa, quốc hiệu 12–13 pt; giữ quy tắc viết tắt có sẵn, không thay tên riêng. Căn trên, màu đen, đường kẻ dưới cơ quan khoảng 40% dòng chữ và dưới tiêu ngữ tương ứng chiều dài chữ; giữ ký tự đường kẻ, không chèn/xóa shape trong Undo. Thêm khoảng trước tiêu đề theo cấu hình. Nếu vùng ký cố định rộng hơn vùng chữ, chọn lề phải gần cấu hình trong khoảng 15–20 mm (không đổi cấu hình lưu); nếu vẫn tách trang, thử giãn dòng các đoạn thân bài đã đủ điều kiện trong 1–1,5, không sửa vùng ký hoặc chèn ngắt trang. Kiểm toàn bộ ký và xác nhận cuối cùng trang, giữ XML vùng ký, Undo/Redo, lề, PAGE, nội dung và năm ca đối chứng. Bộ dựng chặn EXE khi còn cảnh báo chưa hoàn tất, kiểm thực tế font/căn/dòng/độ dài đường kẻ trên Word, chữ ký phải cùng trang và vừa lề; không chấp nhận cảnh báo thay PASS.

Kiểm tĩnh: 984/988 thủ tục VBA cũ giống từng byte, 4 thủ tục sửa và 7 helper mới; 47/52 tệp giữ nguyên, 49/49 hash đầu vào, CRC ZIP đạt. Mô phỏng độc lập OOXML trên bản sao test_1 (không chạy VBA): lề phải 15 mm, quốc hiệu 12 pt, tỷ lệ cột 45/55, đường kẻ co/cân, giãn dòng 1,15 ở thân bài; render LibreOffice 5 trang, hai khối đầu trang một dòng, vùng ký/xác nhận cùng trang 5 và XML vùng ký bản sao không đổi. Đây chỉ là kiểm chứng khả thi bố cục, không phải kết quả Word native build13. Không lưu tài liệu cá nhân lên GitHub hoặc vào kit.

[Kit nguồn build13](https://drive.google.com/file/d/1Jox60tQXH_Ld3C460dOJlWUM9xUBcYsO/view), 36.333.372 byte, SHA-256 `dad9417900d939e3d3b277db58603bba6596259d5fb3af2d04cfd61a2dd3ff2f`; metadata Drive khớp. Chưa biên dịch/chạy Word build13, chưa có EXE. Chạy TAO_R46.cmd một lần với test(3).docx gốc, không dùng test_1.docx đã chuẩn hóa, chọn 4 đối chứng thật; trả GUI_LAI_R46.zip/LOI_R46.zip. Sau gate cần xác minh Ribbon thực tế với mẫu gốc và quan sát hình thức đầu trang. R46-test3 giữ làm bản TEST kỹ thuật, chưa đạt yêu cầu thực tế; R46-test2 dự phòng. Không OTA, không thay R47/V2, các tính năng khác giữ nguyên. Nguồn đầy đủ từng kit lưu Drive, bundle tích lũy vẫn thiếu tag.

## R46-test3 · Build12 nghiệm thu Word và bộ cài · 15/12/2026

GUI_LAI_R46(3).zip CRC đạt, 49/49 đầu vào đối chiếu kit build12, 19/19 đầu ra đúng SHA-256, 8/8 thành phần mã VBA đọc lại khớp theo quy tắc Code() của bộ dựng. Word native: QNV125_VBA_BUILD_PASS, 4/4 lượt báo cáo đạt R46_WORD_OK và SIGNATURE_XML_PASS; ca gần khớp (đổi vai trò ký) status=2, form=True, protected=False, preserved=False; cả 4 đối chứng báo cáo hành chính, công văn, quyết định, Đảng status=2, form=False, protected=False, preserved=False. R46_NEAR_MATCH_PASS, R46_NEGATIVE_ALL_PASS, QNV125_COMPILE_READBACK_COMPLETE, R46_CLASSIC_OK. Ca gốc vẫn có hai cảnh báo SIGNATURE_LAYOUT_REVIEW (tách trang) và cả 4 lượt có SIGNATURE_WIDTH_REVIEW; không ép chỉnh vùng ký. Chưa đối chiếu byte kết quả đối chứng với build10; chưa nghiệm thu thao tác Ribbon sau cài hoặc in giấy. Kiểm thử HomeAudit và in mô phỏng x86/x64 đạt.

EXE TEST tái tạo từ R45 và Installed46.dotm trùng tuyệt đối hash Windows, 62.688.256 byte, 38/38 tài nguyên kiểm tra, 37 giữ nguyên. Chỉ QuangNV.dotm thay đổi; trong DOTM chỉ word/vbaProject.bin và docProps/custom.xml đổi, Ribbon giữ nguyên. Đặt tên riêng R46-test3 để không ghi đè các bản trước; không đổi byte EXE. [Bộ cài R46-test3](https://drive.google.com/file/d/1rInz0UiL7tqvhy24VpzJxt2w3y9NLUAL/view), SHA-256 `39f635661005bc123992b982773065433c29bf5129ec28771e4d4196d8802f59`. [Kết quả Windows và native readback](https://drive.google.com/file/d/1J9sufzAyTcnRuXbUGQeRbQNctSMJqqyj/view), SHA-256 `ed8a4053e4787e72458cff18106f9054fc9cb006bbea96b4207cc0e2ed1cd155`. Drive metadata đã xác minh cả hai. [Nguồn đầy đủ build12](https://drive.google.com/file/d/1LW43dyscQHjeE8XpAy6mVpdMvoViT_kW/view), mã băm theo checkpoint. TEST chưa ký số, không OTA. Tiếp theo cài R46-test3 và thử Ribbon với file gốc, quan sát cảnh báo bố cục, đối chứng hành chính/Đảng và in giấy. R46-test2 dự phòng; R47 và V2 không đổi. Kit nguồn từng mốc lưu riêng Drive, bundle tích lũy thiếu tag build2–12/test1–3.

## R46-build12 · Sàng lọc đối chứng và chẩn đoán · 15/12/2026

Build11 trả [LOI_R46(9).zip](https://drive.google.com/file/d/1KQzFNM2lJpbzhshtyEl5NwW2VgIPWqDQ/view), SHA-256 `38d43cb823a2c147981043da569c851f6c26753038c3d068a27e40c903361406`, CRC đạt; Inputs.txt trùng manifest build11. QNV125_VBA_BUILD_PASS, R46_WORD_REPORT_PASS, 4/4 status=2, SIGNATURE_XML_PASS, Undo/Redo ca1 đạt. Quốc hiệu một dòng, lề và PAGE đạt. Ca0 hai lượt cảnh báo SIGNATURE_WIDTH_REVIEW và SIGNATURE_LAYOUT_REVIEW (khối ký tách trang); ca1 cùng trang nhưng cảnh báo chiều rộng. Giữ nguyên vùng ký theo yêu cầu, không ép phân trang. Dừng ở đối chứng đầu 5104 / negative exclusion bao cao hanh chinh thuong, sau gate status=2. Log cũ không có nội dung trace đối chứng và không xác nhận tệp chọn đúng loại; chưa đủ căn cứ kết luận lỗi nhận diện hay chọn nhầm.

Build12 kế thừa trực tiếp build11; toàn bộ VBA nghiệp vụ, Ribbon, C# runtime, in/AI/Offline giữ nguyên từng byte. Chỉ sửa bộ dựng: sàng lọc độc lập loại văn bản, từ chối tệp gốc/đã chọn hoặc báo cáo thành tích và yêu cầu chọn lại trước chuẩn hóa; giữ 4 đối chứng thật dạng hành chính thường, công văn, quyết định, Đảng. Thêm ca gần khớp tự động trên bản sao mẫu gốc: chỉ đổi vai trò NGUOI BAO CAO THANH TICH thành NGUOI BAO CAO, phải vào nhánh biểu mẫu cũ nhưng không được kích hoạt ngoại lệ. Kiểm trace trong envelope riêng (không tìm marker trong phần báo cáo hiển thị), ghi status/flags/trace kỹ thuật, xác nhận active document, template, project và Undo sạch. Không ghi tên tệp hay nội dung văn bản. Các gate dương tính và Undo trước/sau giữ nguyên; không bỏ yêu cầu thành công và đường cũ cho đối chứng thông thường. Không có bằng chứng lỗi nhận diện thực tế đã được sửa, vì chưa thu được trace đối chứng.

[Kit build12 đầy đủ nguồn](https://drive.google.com/file/d/1LW43dyscQHjeE8XpAy6mVpdMvoViT_kW/view), 36.329.268 byte, SHA-256 `fb4f3bf8106875d28fd99158376cfe431fa2011a3fe3f8c90f70ff489e81c677`; Drive đọc lại hash cả kit và log đúng. 46/52 tệp giữ nguyên, 49/49 hash đầu vào, ZIP CRC đạt; 10 ca mô phỏng sàng lọc và XML mẫu gốc bị từ chối ở đối chứng đạt (Python mô phỏng, chưa chạy VBScript Word). Chưa chạy native build12, chưa EXE. Chạy TAO_R46.cmd một lần, chọn test(3).docx gốc rồi 4 DOCX khác đúng loại; bộ dựng hỏi lại nếu sai loại. Trả GUI_LAI_R46.zip hoặc LOI_R46.zip. R46-test2 vẫn là EXE đã xác minh gần nhất. Không OTA, không đổi V2/R47; tag bundle lịch sử còn thiếu, kit từng phiên bản giữ riêng trên Drive.

## R46-build11 · Mã vá đã lưu · 15/12/2026

Kế thừa R46-test2/build10, hash nền khớp. XML gốc/kết quả xác nhận bảng ký từ 4819/4535 xuống 4751/4471 twip, tblW auto/0 thành dxa/9222, thêm cantSplit. Không công khai DOCX cá nhân. Build11 nhận diện riêng biểu mẫu hành chính đã nhận dạng, tiêu đề chính xác, ít nhất 3 bảng, bảng ký cuối 1 hàng 2 ô có vai trò và hướng dẫn ký đặc trưng, xác nhận cấp trình khen thưởng sau bảng. Loại bảng ký khỏi kế hoạch co bảng, không ép ngắt hàng, bảo vệ vùng sau bảng, kiểm tra hình học/nội dung read-only; cảnh báo xung đột lề/trang. Nếu AutoFit/percent có nguy cơ thay đổi khi chỉnh lề, giữ lề ngang và cảnh báo. Không khớp thì giữ luồng cũ. R47/V2/OTA/Ribbon/in/AI/Offline không đổi.

982/985 thủ tục VBA cũ giữ nguyên, chỉ đổi QNV46_FormPreflight, QNV45_FormatForm và một dòng gọi QNV16N_NormalizeOwned; thêm 3 helper. XML cấu trúc mẫu gốc khớp điều kiện mới, 11 đối chứng mô phỏng âm tính đạt. 45/52 tệp giữ nguyên, 49/49 hash đầu vào và CRC ZIP đạt. [Nguồn và bộ dựng build11](https://drive.google.com/file/d/1q4GlueAPbZB5xFTRwTqm6vP4rxuDHZEr/view?usp=drivesdk), 36326616 byte, SHA-256 d5de14c9ba47c90766e428c36d228a99e3a6a6c6ff5a1222ffaad4e49e7085c8, Drive metadata khớp. Chưa biên dịch Word native, chưa có EXE. Chạy TAO_R46.cmd một lần, chọn test(3).docx gốc rồi 4 DOCX đối chứng báo cáo hành chính, công văn, quyết định, Đảng. Gate XML vùng ký trước/sau, Undo/Redo, quốc hiệu/lề/PAGE, bảng khác, cảnh báo xung đột và đường cũ đối chứng phải đạt mới tạo EXE riêng build11. Đối chứng chưa so byte native với build10. Gửi GUI_LAI_R46.zip hoặc LOI_R46.zip. R46-test2 vẫn là TEST đã xác minh gần nhất; bundle tích lũy thiếu tag build2–11/test1/test2, kit nguồn riêng đã lưu.

## BÀN GIAO TRƯỚC BUILD11 · 15/12/2026 · Tiếp tục R46-build11 từ R46-test2

- Mốc Word đã nghiệm thu: **R46-test2 (build10)**, 4/4 lượt Word native PASS, Undo/Redo ca thử đạt. EXE 62.680.064 byte, SHA-256 `bc4f2d11d2291e98da171f79bf1c549bb61e4240af5b9f208b4336252390bfd1`, [Drive EXE](https://drive.google.com/file/d/1y3Fmv9-y3S2lFJZNVoZKGQVWvG9hNisH/view). [Nguồn build10 đầy đủ](https://drive.google.com/file/d/1Ky4SM2pXbmCUfRcLh2C4lofwT2A1wQe0/view), SHA-256 `fcf46277158145635a1c9d45a39550b467be0bc05fedfc5b81f0a5e86bc6bb4e`. [Native readback và kết quả kiểm thử](https://drive.google.com/file/d/1gm5XsJ6FcdSl0nMngrVSTTMepjUXBQg5/view). R47-setup1 độc lập, V2 không đổi, không OTA.
- Phản hồi thực tế: test(3).docx (gốc) và test_chuẩn hóa.docx (kết quả) đều 5 trang; tên cơ quan thu gọn, quốc hiệu một dòng, khối ký cùng trang 5. Người dùng yêu cầu giữ nguyên hoàn toàn phần ký/xác nhận của riêng biểu mẫu báo cáo thành tích này, không chuẩn hóa vùng đó. Bảng ký có dấu hiệu thay đổi độ rộng; cần xác minh OOXML trực tiếp khi xử lý. File cá nhân không đưa lên GitHub; dùng lại tệp gốc từ cuộc trò chuyện hoặc Drive nếu có bản đã được lưu riêng.
- **Build11 chưa hoàn thành**: đã lấy được kit build10 từ Drive, khoanh vùng cần sửa; chưa có mã vá đã xác minh, chưa tạo ZIP/EXE build11. Không ghi nhận build11 là đã nghiệm thu.
- Phạm vi sửa: chỉ khi đồng thời nhận diện tiêu đề báo cáo thành tích, cấu trúc biểu mẫu và khối ký/xác nhận đặc trưng, xác định vùng bảo vệ trước mọi kế hoạch định dạng/co bảng. Không sửa độ rộng bảng ký, cỡ chữ, căn chỉnh, khoảng trống, ngắt hàng, khối xác nhận; không ép sang trang mới. Không thay đổi quy tắc ký của báo cáo hành chính, công văn, quyết định, kế hoạch, tờ trình, thông báo, văn bản Đảng hoặc các loại khác. Giữ chuẩn hóa quốc hiệu, tên cơ quan, tiêu đề, nội dung, bảng số liệu, lề, PAGE. Nếu có xung đột bố cục báo rõ, không tự sửa vùng ký.
- Kiểm thử: chạy mẫu gốc test(3).docx và ca tên cơ quan dài, hai lượt mỗi ca; đối chiếu vùng ký nguyên trạng trước/sau (nội dung và định dạng/cấu trúc), Undo/Redo, quốc hiệu một dòng, lề, số trang, các bảng khác. Bổ sung đối chứng âm tính: hành chính thông thường, công văn, quyết định, Đảng; xác minh ngoại lệ không kích hoạt, đường chuẩn hóa cũ giữ nguyên. Giữ các gate khác, không bỏ điều kiện để tạo EXE. Chỉ phát hành TEST sau Word native PASS, không tuyên bố đã chạy Windows nếu chưa chạy.
- Quy tắc làm việc: tiết kiệm token, xử lý theo mốc, không hỏi lại dữ liệu đã có; lưu đầy đủ nguồn từng phiên bản và kết quả trên Drive, cập nhật checkpoint/GitHub ngay từng mốc. Các kit nguồn đã lưu; bundle Git tích lũy vẫn thiếu tag build2–10/test1/test2, cần bổ sung, không tuyên bố hoàn thành nếu chưa làm. Không thay chức năng ổn định hoặc làm lại từ đầu.

## R46-test2 · Giới hạn ngoại lệ vùng ký · 15/12/2026

Chủ dự án xác nhận ngoại lệ bảo vệ nguyên trạng vùng ký chỉ áp dụng báo cáo thành tích có cấu trúc biểu mẫu và khối ký/xác nhận đặc trưng như mẫu thử. Không áp dụng cho mọi báo cáo, mọi bảng ký hoặc mọi văn bản. Điều kiện nhận diện phải kết hợp tiêu đề, cấu trúc biểu mẫu và khối ký/xác nhận; không chỉ từ khóa. Các văn bản hành chính thông thường (kể cả báo cáo), công văn, quyết định, kế hoạch, tờ trình, thông báo và văn bản Đảng vẫn chuẩn hóa đầy đủ phần ký theo thuật toán hiện hành. Khi không đủ căn cứ nhận diện ngoại lệ, giữ luồng hiện hành. Bản vá cần kiểm thử dương tính đúng mẫu và đối chứng âm tính các loại khác, không thay đổi kết quả chuẩn hóa ngoài phạm vi. Yêu cầu đã chốt; chưa sửa mã hoặc tạo bản mới.

## R46-test2 · Yêu cầu mới: bảo toàn nguyên trạng vùng ký báo cáo · 15/12/2026

Theo phản hồi chủ dự án sau thử R46-test2: giữ nguyên phần ký và xác nhận cuối báo cáo thành tích, chỉ chuẩn hóa các vùng khác. Bản xem trước hai DOCX cho thấy tên cơ quan đã thu gọn, quốc hiệu một dòng, phần ký cùng trang 5. Chưa xác minh XML chi tiết trong lượt này do lỗi truy cập môi trường xử lý tệp.

Yêu cầu bản vá tiếp theo: xác định vùng ký và xác nhận cuối báo cáo trước khi lập kế hoạch định dạng; bảo vệ nội dung, tên/chức danh, kiểu chữ, căn chỉnh, khoảng trống ký, cấu trúc và độ rộng bảng, thuộc tính ngắt hàng/trang hiện có. Không áp dụng co bảng, đổi định dạng hoặc ép chuyển trang riêng cho vùng ký. Căn lề, số trang và các vùng trước chữ ký tiếp tục chuẩn hóa; vị trí trang có thể thay đổi tự nhiên do bố cục phần trước. Nếu lề mới xung đột với vùng ký hoặc vùng ký bị tách trang, phải báo rõ, không tự sửa vùng ký. Thay gate ép hàng ký một trang của build10 bằng gate bảo toàn nguyên trạng vùng ký và kiểm tra bố cục thực tế; vẫn giữ các gate quốc hiệu, nội dung, bảng số liệu, lề, PAGE, chạy lại, Undo/Redo. Chỉ phạm vi nhánh báo cáo thành tích, không đổi thuật toán dùng chung, hành chính/Đảng, in, AI, Offline, Ribbon, R47 hoặc V2. Không đưa DOCX cá nhân lên GitHub. Đây là yêu cầu đã chốt, chưa sửa mã hoặc đóng gói bản mới; R46-test2 vẫn là bản TEST gần nhất.

## R46-test2 · Build10 nghiệm thu Word và EXE · 15/12/2026

GUI_LAI_R46(2).zip: CRC đạt; 49/49 đầu vào đối chiếu kit build10, 19/19 đầu ra đúng hash, 8/8 thành phần VBA đọc lại khớp quy tắc Code() của build. Nhật ký 09:56–09:57 xác nhận R46_WORD_REPORT_PASS, R46_CLASSIC_OK, 4/4 lượt status=2, nation_lines=1, signature_one_page=True, NATION_LAYOUT_OK, SIGNATURE_LAYOUT_OK, MARGINS_OK, PAGE_OK, FORM_TEXT_OK, text_allowed=True, table_structure=True, signatures=True. Ca 1 (case=1) có kiểm tra Redo bố cục đạt. Kiểm thử in x86/x64 đạt, bao gồm R42_LANDSCAPE_PAIR_PASS, R42_XPS_BACK_ROTATION_PASS, QNV108_SELF_TEST_PASS. Chưa nghiệm thu trực tiếp các loại văn bản khác hoặc in giấy.

EXE tái tạo từ R45 nền và Installed46.dotm khớp SHA-256 do Windows xuất: `bc4f2d11d2291e98da171f79bf1c549bb61e4240af5b9f208b4336252390bfd1`, 62.680.064 byte. Kiểm tra 38 tài nguyên, chỉ QuangNV.dotm đổi; trong mẫu chỉ word/vbaProject.bin và docProps/custom.xml đổi, VBA khớp native readback. Đặt tên riêng R46_test2 để không ghi đè test1; byte EXE không đổi. [EXE R46-test2](https://drive.google.com/file/d/1y3Fmv9-y3S2lFJZNVoZKGQVWvG9hNisH/view?usp=drivesdk). [Kết quả Windows PASS](https://drive.google.com/file/d/1gm5XsJ6FcdSl0nMngrVSTTMepjUXBQg5/view?usp=drivesdk) SHA-256 `66c8bb230cdf8c560e2ef0490e9cea158758a063fd3590515cca368ac24247bf`. Drive metadata xác minh cả hai. [Nguồn và bộ dựng build10](https://drive.google.com/file/d/1Ky4SM2pXbmCUfRcLh2C4lofwT2A1wQe0/view?usp=drivesdk). Bundle lịch sử chưa bổ sung tag build2–10/test1/test2. Tiếp theo thử qua Ribbon trên file gốc, công văn, quyết định, văn bản Đảng; giữ R46-test1 dự phòng, R47 và V2 độc lập, không OTA.

## R46-build10 · Cân quốc hiệu và giữ hàng ký của báo cáo thành tích · 15/12/2026

Kế thừa trực tiếp kit R46-build9 đã nghiệm thu native R46-test1. Chỉ thêm điều kiện riêng cho nhánh biểu mẫu R46 có tiêu đề chính xác BAO CAO THANH TICH trước thân bài; giữ nguyên QNV43_FormPlan, QNV46_Balance cũ và mọi thuật toán dùng chung. Thử tỷ lệ cột 0,36–0,55, ưu tiên quốc hiệu đúng một dòng; nếu không có tỷ lệ vừa ở 13 pt thì thử 12 pt, không giảm tùy tiện. Giữ nguyên quy tắc thu gọn tên cơ quan. Chỉ hàng ký cuối một hàng hai ô có vai trò ký bên trái và NGUOI BAO CAO bên phải mới đặt AllowBreakAcrossPages=False, kiểm đầu/cuối hai ô cùng trang vật lý. Nếu không xác minh được bố cục thì cảnh báo. Giữ lề, PAGE, văn bản, số bảng, Undo và nhánh hành chính/Đảng cũ. Không thay đổi phần in, AI, Offline, Ribbon, R47 hoặc V2.

Bộ dựng: lấy dòng tên cơ quan theo ngắt đoạn/Shift+Enter, bỏ dòng kẻ; đối chiếu đúng cấu trúc file gốc có 3 dòng ô trái, 4 dòng ô phải, hàng ký một hàng hai ô. Giữ 35/35 dòng Check46 cũ và bổ sung kiểm quốc hiệu, cỡ 12–13 pt, hai ô ký cùng trang, Undo phục hồi thuộc tính ngắt hàng và Redo bố cục. Đối chiếu tĩnh: bỏ 4 hàm mới và phục hồi QNV45_Header/QNV45_FormatForm tái tạo Module1.bas build9 đúng từng byte. Các hàm chuẩn hóa dùng chung và nhận diện không đổi. 47/52 tệp kit giữ nguyên, 49/49 SHA-256 đầu vào, CRC ZIP đạt. Chưa biên dịch Word hoặc chạy native build10, không khẳng định mọi loại văn bản đã nghiệm thu.

- [Kit build10 đầy đủ nguồn và đầu vào](https://drive.google.com/file/d/1Ky4SM2pXbmCUfRcLh2C4lofwT2A1wQe0/view?usp=drivesdk), 36.323.953 byte, SHA-256 `fcf46277158145635a1c9d45a39550b467be0bc05fedfc5b81f0a5e86bc6bb4e`, Drive xác nhận khớp.
- Chọn chính file gốc test(2).docx (không dùng file đã chuẩn hóa); giải nén riêng và chạy TAO_R46.cmd một lần, gửi GUI_LAI_R46.zip/LOI_R46.zip. Chỉ tạo EXE khi các gate cũ/mới đạt. Sau đó kiểm văn bản hành chính thông thường và văn bản Đảng. Không phát hành OTA. R46-test1 vẫn là EXE xác minh gần nhất. Bundle Git tích lũy chưa bổ sung build2–10/test1; đầy đủ nguồn từng build trong các kit Drive.

## R46-test1 · Phản hồi bố cục sau cài thực tế · 15/12/2026

Đối chiếu hai DOCX trước/sau chuẩn hóa: 64 đoạn XML, 5 bảng, chuỗi chữ từng đoạn giống nhau; A4, lề 20/20/30/17 mm sau xử lý, PAGE thật ở header, titlePg bật, bản xem trước 5 trang và số 2–5. Chưa đạt bố cục: quốc hiệu vốn một dòng bị ngắt thành hai dòng sau khi cột phải từ 5272 xuống 4620 twip và cỡ chữ 12→13 pt, dù tên cơ quan đã vừa một dòng; khối ký bị chia giữa trang 4–5 (hàng ký không có cantSplit), trong khi bản gốc nằm cùng trang. Thu gọn chữ tên cơ quan chưa xảy ra trong mẫu này (chuỗi nguyên vẹn); không mặc định đây là lỗi nếu đã vừa và chưa xác minh cấu hình. Cần gate bố cục thực tế: cân đồng thời hai cột, ưu tiên quốc hiệu một dòng ở cỡ hợp lệ; xử lý tên cơ quan theo quy tắc V1 khi cần; giữ hàng ký cùng trang khi vừa trang, cân nhắc keep-with-next cho xác nhận liên quan; không co chữ tùy tiện, giữ nội dung, lề, PAGE, Undo và các mô-đun ổn định. Chưa sửa nguồn hoặc tạo bản mới. Đối chiếu XML và bản xem trước, không có Word Windows trực tiếp trong môi trường phân tích. Không đưa DOCX cá nhân lên GitHub.

## R46-test1 · Word Windows và EXE xác minh đạt · 15/12/2026

R46-build9 GUI_LAI_R46.zip: CRC đạt, 49/49 đầu vào và 19/19 đầu ra SHA-256 khớp, 8/8 thành phần VBA readback khớp theo Code() của build. QNV125_VBA_BUILD_PASS, R46_WORD_REPORT_PASS, QNV125_COMPILE_READBACK_COMPLETE, R46_CLASSIC_OK. Cả 4 lượt (2 ca x 2 lần) native status=2, FORM_TEXT_OK, MARGINS_OK, PAGE_VERIFY_OK, PAGE_OK, ISSUER_CHECKED; ca tên dài ISSUER_EDIT, text_allowed=True, bảng/chữ ký giữ nguyên. Kiểm thử trong Build.vbs gồm trang 2, ẩn số trang đầu, PAGE chính duy nhất, căn giữa, lề, độ rộng bảng, Undo/Redo ca 1 (trial=1) và chạy lại ổn định; cả 4 R46_WORD_OK chứng minh đã qua các gate. Vẫn có trace preflight COMMENTS:16DA được xử lý, không phải lỗi dừng. x86/x64 HomeAudit, R42_LANDSCAPE_PAIR_PASS, R42_XPS_BACK_ROTATION_PASS, QNV108_SELF_TEST_PASS và result fixtures đạt. Không coi thử hai ca báo cáo là nghiệm thu mọi văn bản hay in giấy thực tế.

EXE TEST tái tạo từ R45.exe trong kit và Installed46.dotm khớp chính xác SHA-256 Windows, 62.673.408 byte, 38/38 tài nguyên kiểm tra, 37 giữ nguyên; mẫu chỉ thay word/vbaProject.bin và docProps/custom.xml, Ribbon giữ nguyên. [EXE R46-test1](https://drive.google.com/file/d/1DJnOtxqJhFpPutgOnl25uW5i5YnGit-P/view?usp=drivesdk) SHA-256 `1cb22fd19cda4aac2fca523b95038d6e7f4b70fb9907532b723e64c9fa4337c4`. [Kết quả Word PASS và native readback](https://drive.google.com/file/d/1duTsgQmXKo1Vp_N0NxhNV_fIzwNEWZ59/view?usp=drivesdk) SHA-256 `798d396701001f2920f0fbc6291cf2b1d89241a3b2ec6e478019fba30b2d9d17`. Cả hai Drive metadata đã xác minh trùng hash. Nguồn và recipe dựng đầy đủ trong [kit build9](https://drive.google.com/file/d/15WFLkP1lpviBhzIcB_FLUawKl0sYKlzf/view?usp=drivesdk); bundle lịch sử chưa bổ sung tag build2–9/test1. Bản TEST chưa ký số. Tiếp theo cài R46-test1 và kiểm bằng Ribbon trên văn bản gốc và đối chứng hành chính/Đảng, in giấy, không OTA. R47-setup1 (Control Panel, payload R45) và V2 không đổi.

## R46-build9 · Sửa giao thức xác minh kết quả · 15/12/2026

Build8 Word native: cả hai ca pass=1 biên dịch và thực thi, FORM_TEXT_OK, MARGINS_OK, PAGE_VERIFY_OK, PAGE_OK, ISSUER_CHECKED đều có; ca 1 ISSUER_EDIT, text_allowed=True, cấu trúc bảng và chữ ký giữ nguyên, lề 56.7/56.7/85.05/48.2 pt, primary_PAGE=1 footer_PAGE=0, first_distinct=-1, Undo record đóng và undo_available=1. Dừng ở successful native status (13F0/5104) vì test sai giao thức: TT_QNV_RunPreparedNormalizeResult trả báo cáo khi status=2 và có nội dung, chỉ trả status token khi thất bại hoặc nội dung rỗng. Production COM bridge nhận báo cáo qua delimiter ChrW(30), không đòi QNV16N_STATUS=2. Build9 đọc trực tiếp public QNV16N_ResultStatus ngay sau phần chẩn đoán và bắt buộc numeric=2, kiểm envelope ChrW(29), delimiter ChrW(30), không chấp nhận status-only. Giữ nguyên mọi gate còn lại từng byte: lề, PAGE vật lý 2, bảng, nội dung, chữ ký, thu gọn tên, Undo/Redo và chạy lại. Chưa thực thi các gate sau lỗi status trong build8; không kết luận toàn bộ đã đạt. Chỉ thay Build.vbs, nhãn Build46.cs, SHA256SUMS và DOC_TRUOC.txt; VBA nghiệp vụ giữ nguyên. 48/52 tệp trùng, 49/49 hash đầu vào đúng, CRC đạt. Không thay đổi R47/V2/OTA.

- [Build9 nguồn và kit](https://drive.google.com/file/d/15WFLkP1lpviBhzIcB_FLUawKl0sYKlzf/view?usp=drivesdk), 36.321.986 byte, SHA-256 `10ca95b11e731163ae80236527f91b6c78595baa30798cff15f9b39fe7bba700` (Drive xác nhận).
- [Log lỗi build8](https://drive.google.com/file/d/10z1AC2g4laTipxchYc4tlMKUX0VM10Ej/view?usp=drivesdk), SHA-256 `fda2a9ffabe2c221ecede63977d637a5229aeba193610a7173676c95f24f8df4` tại nguồn.

Chạy TAO_R46.cmd từ build9 trên báo cáo gốc, gửi ZIP kết quả. Chưa biên dịch/kiểm thử native build9, chưa có EXE R46. Full kit từng mốc lưu Drive, bundle tích lũy tag build2–9 còn thiếu.

## R46-build8 · Sửa riêng xác minh trường PAGE · 15/12/2026

Build7 biên dịch VBA đạt, Undo precheck sạch. Cả hai ca thực thi đến PAGE_FORMAT_BEGIN, sau đó LIVE_STORY_ERROR:16DA (Word error 5850), FORM_ERROR:80041197, status 4; không tạo EXE. Quan sát độc lập: lề 56,7/56,7/85,05/48,2 pt, MARGINS_OK, TABLE_FIT 2–5, cấu trúc và chữ ký giữ, text_allowed=True, ca 1 có ISSUER_EDIT, primary_PAGE=1, footer_PAGE=0, first_distinct=-1. Chưa có PAGE_OK/FORM_TEXT_OK. Lỗi chính xác thuộc hàm QNV46_LivePageKind sau định dạng, chưa có tên thuộc tính gây lỗi; không suy diễn đã nghiệm thu số trang.

Build8 sửa chỉ nhóm hàm kiểm story/PAGE trong Module1.bas: dùng Range.Text với TextRetrievalMode (không lấy mã field, bao gồm chữ ẩn), so với Result.Text của đúng một PAGE không khóa; bỏ cắt Range bằng Code.Start/Result.End ở cả preflight và live. Giữ kiểm tra cấu trúc XML/native trước Undo, không đọc WordOpenXML hoặc thăm lại collection dễ lỗi trong story đã xác minh; story mới cần kiểm tra riêng trước chỉnh sửa, không xóa PAGE bất ngờ. Ghi chính xác bước lỗi và PAGE_FORMAT_DONE/PAGE_VERIFY_BEGIN/PAGE_VERIFY_OK. Bộ dựng bổ sung gate PAGE_VERIFY_OK, giữ toàn bộ kiểm lề, số trang vật lý 2, nội dung, bảng/chữ ký, thu gọn tên, chạy lại và Undo/Redo. Không thay đổi QNV45_Pages, thuật toán thân biểu mẫu, in, AI, Offline, Ribbon, R47 hoặc V2. Kiểm tra tĩnh: khôi phục bốn hàm cũ và bỏ hai helper tái tạo Module1.bas build7 đúng từng byte; 47/52 tệp kit trùng, 49/49 đầu vào đúng SHA-256, CRC ZIP đạt. Chưa chạy Word native build8, không khẳng định lỗi đã hết.

- [Build8 đầy đủ mã nguồn và đầu vào dựng](https://drive.google.com/file/d/1J100IGk_a62HCaKi9T2CZoKnEEp4xjL6/view?usp=drivesdk), 36.321.528 byte, SHA-256 `93bc2443d4fb250f2a837bbd03c0292282d79e6878ae5a43c371dfb635f155bd`.
- [Kết quả lỗi build7](https://drive.google.com/file/d/1XKeyQcIXJ6Bgja21NgJDu4ORUyXyQx-r/view?usp=drivesdk), SHA-256 `742542d38d90861fc1202100bfa769283c35386e3d3a1c6014650aeca0a1b719`.

Drive đã đọc lại metadata SHA-256 khớp cả hai tệp. Nguồn đầy đủ từng bản nằm trong kit tương ứng, bundle tích lũy lịch sử chưa bổ sung tag build2–8. Chạy TAO_R46.cmd đúng một lần trong thư mục mới trên báo cáo gốc. Không cài nếu gate chưa đạt; không OTA. R47-setup1 vẫn độc lập; R45-test1 là EXE Word đã xác minh gần nhất.

## R46-build7 · Loại nhiễu Undo trong bộ dựng · 15/12/2026

Build6 trả LOI_R46(6).zip, SHA-256 `5f976bbe4045eb6cbc13887c61cba546a1cdab69302c6ded768cd99cd9f8accb`, CRC ZIP đạt, 49/49 Inputs.txt khớp kit build6. Compile native đạt (QNV125_VBA_BUILD_PASS). Probe CONTROL before/after OWNED err=0; TABLE_XML before/after RENAMED err=0; 7 probe còn lại RENAMED err=13F7. Cả hai ca báo cáo trả status 8, trace `text_scope:BODY;preexisting:FOREIGN;`, không có FORM_BEGIN. Không có bằng chứng chạy thuật toán báo cáo mới, cũng không chứng minh XML là nguyên nhân gốc. Đối chiếu Build.vbs: chạy probe trước regression, dọn Undo chỉ khi tên OWNED, không kiểm kết quả đóng; probe có thể để nhóm tồn tại và gây nhiễu.

Build7 giữ nguyên toàn bộ VBA đã compile của build6. Chỉ loại các probe phụ khỏi đường dựng chính (giữ bản build6 lưu riêng); kiểm tra CustomRecordLevel=0 và IsRecordingCustomRecord=False trước regression, trước mở từng bản sao, trước prepare và normalize. Nếu không sạch thì chặn, không đóng record của bên khác. Giữ nguyên 2 ca báo cáo x 2 lượt, toàn bộ gate lề/PAGE/nội dung/bảng/chữ ký/tên cơ quan/Undo/Redo/ổn định, không đổi in/AI/Ribbon/V2/R47/OTA. Diff xác nhận CheckReport46 chỉ thêm precheck; 48/52 tệp không đổi; 49/49 SHA đầu vào và CRC đạt. Không có Word Windows để chạy build7; chưa có EXE, chưa nghiệm thu.

- [Build7 đầy đủ đầu vào dựng](https://drive.google.com/file/d/19o167JCHVIlQmGaq6Hd6coFzygXlKwWH/view?usp=drivesdk), SHA-256 `07b06ed3378917e22c9f9f7f1d57b6f5b56f6f3257866c700bb8662d4878117c`, 36.320.667 byte. Metadata Drive khớp bản local. Bốn tệp đổi: Build.vbs, Build46.cs, SHA256SUMS, DOC_TRUOC.txt. Bundle lịch sử nền R46-build1 giữ riêng, nguồn chỉnh sửa đầy đủ trong kit, chưa bổ sung thẻ bundle tích lũy riêng cho build7.
- [Log build6 lưu riêng](https://drive.google.com/file/d/1KCYnuqlWkDWo4UdZW-DoFzFO39ovbBj6/view?usp=drivesdk), SHA-256 Drive khớp.

Tiếp theo: đóng Word, giải nén build7 riêng, chạy TAO_R46.cmd một lần, chọn báo cáo gốc; đối chiếu R46_UNDO_PRECHECK và kết quả native. Chỉ giao EXE nếu tất cả gate đạt.

## R46-build6 · Tách preflight khỏi Undo · 15/12/2026

So log build4 và build5, điểm chung đáng nghi là WordOpenXML trong custom record: build4 dùng ở fallback Header/Footer sau COM 16DA, build5 thêm vào kiểm tra bảng. Đây là giả thuyết có căn cứ từ đường gọi, chưa chứng minh nguyên nhân duy nhất. Microsoft mô tả Word có thể tự kết thúc custom record (Working with the UndoRecord Object); tài liệu không xác nhận WordOpenXML đóng Undo. Build6 lấy build4 làm nền, mang riêng phần lập kế hoạch/co ô từ build5. Di chuyển nhận diện báo cáo, lập kế hoạch bảng và phân loại Header/Footer (kể cả XML fallback) trước StartCustomRecord; nhánh báo cáo live không gọi WordOpenXML hoặc QNV45_PageKind. Giữ chốt ownership, bảo toàn nội dung, cấu trúc và chữ ký; recheck field/text bằng native object model, từ chối story không xác minh được; chỉ gán lề nếu khác cấu hình, kiểm checkpoint sau từng thuộc tính; co bảng trước thu hẹp lề; chọn dòng tên cơ quan cuối không phải đường kẻ. Vẫn giới hạn merge dọc/đối tượng phức tạp. Không triển khai thay toàn bộ tài liệu bằng bản sao XML vì chưa chứng minh Undo/Redo và bảo toàn dữ liệu.

Bộ dựng chạy 9 ca cô lập trên bản sao riêng (control, XML bảng, XML header, gán lề bằng giá trị cũ, đổi lề, định dạng PAGE, Field.Update, Repaginate, Comments.Count), thu trạng thái trước/sau và mã lỗi, sau đó chạy hai ca báo cáo trong cùng lượt kể cả một ca thất bại. Gate thành công yêu cầu status 2, các marker, lề, PAGE, bảo toàn chữ/bảng/chữ ký, Undo/Redo và chạy lại ổn định. 47/52 tệp giống build4; 49/49 SHA-256 đầu vào, CRC ZIP đạt; kiểm tĩnh đường gọi preflight trước StartCustomRecord và không còn gọi xuất XML trong các hàm live thuộc nhánh báo cáo. Không có môi trường Word Windows tại đây, chưa compile VBA/native, chưa nghiệm thu, chưa có EXE; không nới gate hay hạ bảo mật. Giữ Ribbon, in, AI, Offline, R47, V2 và OTA nguyên trạng.

- [Build6 đầy đủ đầu vào chỉnh sửa/dựng](https://drive.google.com/file/d/1abwT7T_QBCrhPE5bOUWxnhnrGZIK44Ce/view?usp=drivesdk), SHA-256 `cb44e67db3faf4394b7e12737fb4174481fc7f39aebbbe3fbb9414c6f3a5b09f`, 36.321.159 byte; Drive metadata khớp. Năm tệp đổi: Module1.bas, Build.vbs, Build46.cs, SHA256SUMS, DOC_TRUOC.txt. Gói nguồn chỉnh sửa đầy đủ và đầu vào dựng được lưu riêng; lịch sử bundle nền R46-build1 giữ nguyên; chưa bổ sung tag bundle tích lũy riêng cho build6.

Tiếp theo: giải nén build6 riêng, đóng Word, chạy TAO_R46.cmd, chọn báo cáo gốc, gửi một ZIP kết quả. Kiểm tra R46_PROBE và kết quả hai ca; không báo thành công trước nghiệm thu.

## R46-build5 · Không đạt, dừng vòng giao TEST · 15/12/2026

[LOI_R46(5).zip lưu riêng](https://drive.google.com/file/d/1DW2hhF5aIS4q5OqLadnF5Zs0ZXYEVB1y/view?usp=drivesdk), SHA-256 `4519421a086d91da9b2f221880274675c2ddb3f684b0d9f652fc9c287e12d68a`, CRC đạt và Drive metadata khớp. Compile VBA, prepare và gọi normalize đạt, kết quả dài 319 ký tự; FORM_ERROR:800411FD, status 11, stage1:CLOSED sau R45_HEADER_BEGIN, không tới MARGINS_OK/PAGE_OK. Nội dung, cấu trúc bảng, chữ ký vẫn khớp theo bộ kiểm thử. Đối chiếu diff Module1.bas build4/build5: 0x800411FD = vbObjectError + 4605, do checkpoint mới đầu vòng QNV45_ApplyTablePlan phát hiện Undo đã CLOSED, sau các phép gán PageSetup và trước chỉnh chiều rộng ô đầu tiên. Không phải mã lỗi gốc của Word, không chứng minh thao tác nào đóng Undo; build4 không kiểm đúng điểm này nên không thể kết luận thời điểm đóng Undo thực sự thay đổi. Không nới gate, không giao build6 theo phỏng đoán. Giữ nguyên mã nguồn và các gói đã lưu. Tiếp theo cần cô lập từng thao tác Word (PageSetup, đọc kế hoạch bảng, đo bố cục) và đối chiếu cơ chế Undo đã nghiệm thu, kiểm tra trực tiếp trong Word trước khi ghép nhánh biểu mẫu. Không có EXE R46; R47/V2/OTA giữ nguyên.

## R46-build5 · Sửa nhánh biểu mẫu · 15/12/2026

LOI_R46(4).zip SHA-256 `81e401659f82a58ebf81dc6e096afaf8bbd47c0883b90a50a4a7dfd901f29a16`, CRC đạt. Build4 compile và gọi macro thành công, trả status 11 (Undo CLOSED tại stage6 sau PAGE). Bảng 2/3/4 bị TABLE_REVIEW, MARGINS_VERTICAL_ONLY; quan sát text_original/text_allowed/table_structure/signatures=True, PAGE primary=1 footer=0, lề 56.7/56.7/85.05/42.5 pt. STORY_COM 16DA lặp nhưng XML fallback xác nhận PAGE_OK. FORM_TEXT_OK thiếu do không hoàn tất; không kết luận mất chữ. Nguyên nhân chính xác từng bảng và thao tác làm Word đóng Undo chưa xác nhận.

Build5 chỉ sửa vùng hàm R46 biểu mẫu trong Module1.bas: lập kế hoạch co theo ô, hỗ trợ hàng không đồng đều/merge ngang trong giới hạn tỷ lệ >=0.85 và ô >=24pt; kiểm tra lại chữ, vị trí ô, chiều rộng; từ chối co bảng có merge dọc/đối tượng/nổi/lồng không an toàn. Story XML-first, bỏ Field.Update cưỡng bức, chỉ ghi thuộc tính khác, checkpoint Undo tại các bước PAGE; sửa fallback khoảng cách tên cơ quan chọn dòng cuối không phải đường kẻ. Không nới gate, không đổi các nhánh VBA khác, in, AI, Offline, Ribbon, R47, V2. 47/52 tệp giống build4, 49/49 SHA đầu vào và CRC đạt. Chưa biên dịch/chạy Word Windows. Chưa có EXE. Không khẳng định đã xử lý merge dọc hoặc nguyên nhân Undo duy nhất.

- [Build5 đầy đủ đầu vào chỉnh sửa/dựng](https://drive.google.com/file/d/1u1uHon1Eg_vn68hUrtdU3xeEoJwpBJi6/view?usp=drivesdk), SHA-256 `286f71deb4fa4c5909b2d66b901e5fbb8b469fe740c37d12c9005e7976469927`, 36.319.586 byte; Drive metadata khớp. Năm tệp đổi: Module1.bas, Build.vbs, Build46.cs, SHA256SUMS, DOC_TRUOC.txt. Nguồn lịch sử tích lũy nền R46-build1 lưu riêng; kit build5 có nguồn thay đổi và đầu vào dựng đầy đủ, chưa tạo bundle/tag tích lũy mới.
- [Log build4 lưu riêng](https://drive.google.com/file/d/1WmTOhpFtLQYXpz8BDzvqb1xpXdOpzAF8/view?usp=drivesdk), SHA-256 khớp.

Tiếp theo: đóng Word, giải nén build5 riêng, chạy TAO_R46.cmd, chọn báo cáo gốc, gửi ZIP kết quả một lần. Không OTA.

## R46-build4 · Thu chẩn đoán chuẩn hóa · 15/12/2026

Build3: LOI_R46(3).zip SHA-256 `84c693de5682df6a7c0b32049d3197cbeba8b7055307b4b33a8b2bf8fa2fb84e`, CRC và 49 đầu vào khớp. VBA compile, prepare và normalize đã trả kết quả dài 908 ký tự; gate dừng tại FORM_TEXT_OK, case=0 pass=1. Không có trace trả về trong log cũ; chưa biết đây là lỗi nội dung, nhận diện nhánh hay thiếu marker. Build4 bổ sung thu trace Undo/mã trạng thái, marker, phép đối chiếu nội dung/bảng/chữ ký/lề/PAGE và mã bước mới của normalize-r46.log vào KetQua.txt; không ghi văn bản tài liệu. Giữ toàn bộ gate, VBA nghiệp vụ, Ribbon, AI, Offline, in, R47 và V2 nguyên byte. 48/52 tệp không đổi, 49/49 SHA-256 đầu vào và CRC ZIP đạt. Chưa chạy build4 trên Word Windows, chưa có EXE.

- [Gói build4 đầy đủ đầu vào dựng](https://drive.google.com/file/d/1elQizfW_qi8d7GdzGXHq5e6Jtff3f6SW/view?usp=drivesdk), SHA-256 `bfb1aa5b79003a14557149ab6133f97fac8861c6f62e7858c3f07b12f1df6fb4`, 36.319.207 byte, metadata Drive khớp. Bốn tệp đổi: Build.vbs, Build46.cs, SHA256SUMS, DOC_TRUOC.txt. Mã VBA tích lũy vẫn theo R46-build1; chưa tạo tag bundle mới.
- [Log build3 lưu riêng](https://drive.google.com/file/d/1TGablp3KK817uQVRsDdvg8QdvSBiPhiH/view?usp=drivesdk).

Tiếp theo: giải nén build4 riêng, đóng Word, chạy TAO_R46.cmd, chọn báo cáo gốc, gửi ZIP trả về một lần. Không bỏ gate hoặc phát hành OTA.

## R46-build3 · Sửa bộ kiểm thử gọi macro · 15/12/2026

R46-build1 và build2 đều biên dịch VBA thành công nhưng kiểm thử dừng trước chuẩn hóa. LOI_R46(1).zip SHA-256 `66e453cf10bb530e14f0f373fe3a834e7d4804dde6f469aaadcbeb9954e50075`: case 0 pass 1, stage prepare, macro theo tên tệp candidate, VBScript error 438 (Hex 1B6). Không có kết quả chuẩn hóa. Đối chiếu COM Ribbon ổn định: gọi tên thủ tục công khai không kèm project/template. Build3 dùng cùng tên cho ba lệnh prepare, normalize, TT_N; kiểm lại tài liệu và mẫu candidate trước khi gọi, giữ các điều kiện R46-specific và không hạ bảo mật. Đây là sửa đường dispatch dựa trên mã và log, chưa xác nhận nguyên nhân duy nhất trên Windows. Không đổi VBA nghiệp vụ, AI, Offline, in, Ribbon, R47 hoặc V2. 48/52 tệp giống build2 từng byte, 49/49 mã băm đầu vào và CRC ZIP đạt. Không bỏ gate kiểm thử.

- [Build2 (lưu nguyên)](https://drive.google.com/file/d/1Wd8AvP5oBAmcyU7QBcqdvRPx50CQHWsL/view?usp=drivesdk), SHA-256 `5c081ac0d7b74a102e7ed61c1d1826bea5eff4e9371975688f01369d1dcbb068`.
- [Build3, đầy đủ nguồn và đầu vào bộ dựng](https://drive.google.com/file/d/1HlO-xGUYHsYsFljGCwoi0idAXbkH3_57/view?usp=drivesdk), SHA-256 `6430b6c80d294464d953d19f9d337a1b3a659dc9ddf1d1e7f1c0077dfddce24c`, 36.318.152 byte; Drive metadata xác nhận khớp. Bốn tệp đổi: Build.vbs, Build46.cs (nhãn), SHA256SUMS, DOC_TRUOC.txt. Nguồn tích lũy nghiệp vụ vẫn là bundle R46-build1; chưa tạo bundle Git mới cho hai sửa bộ dựng.

Đóng Word, giải nén build3 riêng, chạy TAO_R46.cmd và chọn báo cáo gốc. Gửi GUI_LAI_R46.zip hoặc LOI_R46.zip. Chưa có EXE R46, chưa nghiệm thu chuẩn hóa. Mốc cài/gỡ R47-setup1 giữ nguyên.

## Lưu trữ dự án trên Google Drive · 14/12/2026

Theo yêu cầu của chủ dự án, Google Drive là nơi lưu chính cho 100% tệp dự án. Với mỗi mốc V1, lưu mã nguồn, cấu hình và đầu vào dựng, kết quả kiểm thử, hồ sơ bàn giao và bộ cài nếu có tại [QuangNV_V1](https://drive.google.com/drive/folders/1qV0dGTTwmmBcoSAJsvrAMTqvzdLb7TLS). GitHub giữ sổ bàn giao, checkpoint, lịch sử, mã SHA-256 và đường dẫn Drive. Kiểm tra lại tệp đã tải lên trước khi đánh dấu mốc đã lưu. Áp dụng quy ước này từ 14/12/2026.

- **R46-build1** lưu [QuangNV_R46_Source.zip](https://drive.google.com/file/d/1xkd5zysv3A1tN7TX55TsPgBqOLnKcUab/view?usp=drivesdk) và [QuangNV_R46_Tao_EXE_TEST.zip](https://drive.google.com/file/d/177r_LcAmZocubOp4V9L2KgcI7O5R6mvY/view?usp=drivesdk). Drive xác nhận SHA-256 đúng với hồ sơ R46. [Thư mục R46](https://drive.google.com/drive/folders/1jJdy0XefLWAE9xFLMzZuCR4FL2c0pJZN)
- **R47-setup1** lưu [QuangNV_V1_Setup_ControlPanel_1.0.8_TEST.exe](https://drive.google.com/file/d/1aafe078ThCL-1eV2HoDi1ccWNHen9I48/view?usp=drivesdk) và gói nguồn theo hai phần [QuangNV_V1_ControlPanel_Source.zip.part00](https://drive.google.com/file/d/1dGSyG34JGJSW2TyeLcn2MJaVgY26_aMf/view?usp=drivesdk), [QuangNV_V1_ControlPanel_Source.zip.part01](https://drive.google.com/file/d/10Ex3UYkC6h2_tjyxycWx2KeGM7uwpFsH/view?usp=drivesdk). Drive xác nhận SHA-256 của EXE và cả hai phần. Ghép hai phần theo thứ tự 00 rồi 01 tạo lại ZIP có SHA-256 `f308692576325db7db707809039d9bb6fbf67e436a83a1f9cd98777855b9b2f6`. [Thư mục R47](https://drive.google.com/drive/folders/1iEDwSBlQE56ZV2l_Hwe3ezWRwtCkfKKN)

Để khôi phục gói nguồn R47 trên Windows, tải cả hai phần về cùng thư mục rồi chạy lệnh sau trong Command Prompt.

```cmd
copy /b "QuangNV_V1_ControlPanel_Source.zip.part00"+"QuangNV_V1_ControlPanel_Source.zip.part01" "QuangNV_V1_ControlPanel_Source.zip"
```

[Chỉ mục lưu trữ V1 và V2](QUANGNV_PROJECT_ARCHIVES.md)

## Mốc dừng V1 · 14/12/2026

- Bộ cài dừng ở **R47-setup1 TEST**. Dùng một EXE để cài hoặc thêm mục gỡ cho V1 đã có hồ sơ hợp lệ. Khi gỡ, đóng Word rồi chọn **QuangNV Word Add-in V1 → Uninstall** trong **Control Panel → Programs and Features**. Windows tự gọi trình gỡ đã được cài cùng V1.
- Khi gỡ thành công, Word ngừng nạp QuangNV. Trình gỡ xóa mẫu khởi động, đăng ký COM, các tệp chương trình V1 đã xác minh và mục trong Control Panel. Bản sao lưu, cấu hình cá nhân và các tệp đã chỉnh sửa được giữ lại.
- Khi mở lại dự án, tiếp tục từ **R47-setup1** để kiểm cài mới, thêm mục gỡ trên máy đã có V1, gỡ từ Control Panel, mở lại Word kiểm Ribbon và thử cài lại. Đây là các ca chưa nghiệm thu trên Windows. Phần chuẩn hóa tiếp tục từ **R46-build1** và chờ kết quả trên bản sao báo cáo thành tích.
- Dùng bộ cài và gói nguồn theo mã SHA-256 ở mục R47-setup1 dưới đây.

## R47-setup1 · Cài một EXE, gỡ từ Control Panel · 14/12/2026

QuangNV_V1_Setup_ControlPanel_1.0.8_TEST.exe, 60,806,656 byte, SHA-256 `c292632e3152577f5cf1d7355fbca9f4df032b654f2cde6d8bcdb2ef280f8f6c`. Đây là bản TEST của bộ cài. Phần Word dùng khi cài mới là R45-test1 nguyên bản. Nếu máy đã có V1 với hồ sơ hợp lệ, bộ cài chỉ thêm mục bảo trì cho người dùng hiện tại. R46-build1 tiếp tục chờ nghiệm thu độc lập trên Word Windows.

- Mục **QuangNV Word Add-in V1** trong Programs and Features gọi trình gỡ riêng. Kiểm tra Word đã đóng, biên nhận DOTM, đường dẫn và phiên bản đăng ký COM. Gỡ hai ProgID/CLSID và mục Word Add-ins ở các view 32/64 phù hợp, xóa mẫu đã nhận diện khỏi Word Startup, dọn các tệp thuộc phạm vi V1. Giữ bản sao lưu, cấu hình cá nhân và dữ liệu đã sửa. Nút khôi phục snapshot của bộ cài cũ không được dùng để gỡ từ Control Panel.
- Đối chiếu 38/38 tài nguyên với manifest và byte của bộ cài Word R45-test1, tính lại SHA-256 của toàn bộ EXE nền. Đã chạy 21 phép kiểm tra thuật toán gỡ với tệp/Registry mô phỏng, kiểm riêng duyệt Registry hai view, xung đột CodeBase của phiên bản con, gỡ lặp lại, giữ mục khác và trường hợp 32-bit.
- Chưa thử cài/gỡ, xem danh sách Control Panel và mở lại Word trên Windows thật. Chưa ký số, không OTA. Nghiệm thu trên máy sạch, máy đang có V1, Word 32/64 bit, tệp tùy chỉnh và gỡ rồi cài lại.
- Đã lưu, tải lại EXE và gói nguồn riêng, so SHA-256. Gói nguồn chứa bundle tích lũy (83 thẻ), EXE nền, nguồn Go lịch sử của bộ cài, bộ dựng, kiểm tra và dữ liệu để khôi phục đúng từng EXE trung gian. Khôi phục Git sạch, git fsck đạt, 5/5 phiên bản dựng lại trùng từng byte. Các khoảng trống lịch sử đã ghi trước đây chưa được tái kiểm kê.
- QuangNV_V1_ControlPanel_Source.zip — `f308692576325db7db707809039d9bb6fbf67e436a83a1f9cd98777855b9b2f6`. Bundle — `11a6e552c3310f325eb9e08c1864d9574e888c5b1489591395c929f5e9011097`.

| Thẻ nguồn riêng | Commit nguồn | SHA-256 EXE |
| --- | --- | --- |
| R47-setup-dev1 | `898223764a39` | `64c83c1cab7f9ff2d6ceea19703e518186eb6c5444f102286ad202d77262efa2` |
| R47-setup-dev2 | `d4da69288acd` | `cb61970604b8d8cac43215cc1efe75fa9019ede37b7fbafd18fbe12d6f56de6c` |
| R47-setup-dev3 | `fbd672359da9` | `b968eefaee1e01502f1b860fc352b7205492605f073ae25bcfb079c209d32844` |
| R47-setup-dev4 | `207298bc2bb7` | `e6c60144d7fdd1404ac760d703b0752f6966d782c8afd44f7a0fa9fb36a01557` |
| R47-setup1 | `9797ae0837b6` | `c292632e3152577f5cf1d7355fbca9f4df032b654f2cde6d8bcdb2ef280f8f6c` |

## V1 · Mốc khảo sát bộ cài Control Panel · 14/12/2026

Đã đối chiếu mã Go FullSetup 1.0.8 và EXE R45. Nút gỡ cũ gọi manualRestore, khôi phục snapshot gần nhất và có thể trả lại một bản V1 trước đó. R46-build1 vẫn chờ Word Windows. Triển khai bảo trì cài/gỡ V1 riêng, giữ gói Word R45 đã xác minh làm đầu vào cài mới và giữ nhánh chuẩn hóa R46 để nghiệm thu. Chưa có EXE bảo trì ở mốc khảo sát.

## R46-build1 · Chuẩn hóa thích ứng · 14/12/2026

Đã triển khai từ R45-test1. Trong nhánh báo cáo, nhận diện tiêu đề dù lệch căn khi có đủ cấu trúc, xét lề theo hồ sơ đang chọn, kiểm từng bảng và đo lại sau khi co. Nếu phải thu hẹp vùng chữ nhưng có bảng chưa đo được, giữ lề ngang và ghi số bảng. Kiểm trường PAGE trong các đầu/chân trang đang sử dụng và số hiển thị ở trang vật lý thứ hai. Áp dụng quy tắc V1 cho dòng cơ quan ban hành, gồm thu gọn tiền tố tên cơ quan y tế khi xuống dòng, giữ phần địa danh, kiểm toàn văn theo phép sửa được phép và cân lại hai cột. Có nhật ký riêng normalize-r46.log.

Kiểm tra tại mốc này: đối chiếu cấu trúc DOCX được cung cấp, 49 đầu vào của bộ dựng, 44 đầu vào chung trùng từng byte, VBA ngoài phần nhận diện và định dạng biểu mẫu trùng R45. Chạy lại 16.380 trường hợp hướng giấy và 5.070 trường hợp thứ tự in mô phỏng. Khôi phục nguồn tích lũy, git fsck đạt, 78 thẻ, dựng lại ZIP trùng từng byte. Đã đối chiếu lại hai gói lưu riêng bằng SHA-256. Phần mã nguồn mới có một thẻ R46-build1, kế thừa toàn bộ lịch sử nguồn đã lưu của R45. Các khoảng trống lịch sử trong hồ sơ cũ vẫn còn.

- Nguồn riêng `1bfa58b6cf2a30e667175de753cca41f111e3ae6`. QuangNV_R46_Source.zip — `9484c639fb0f2c71b989fcfac4fdecf070417a73370dfac646dce24902b37b2c`.
- Bundle tích lũy — `a98a636240f04eb3c4d3f94e013c868aacb7180dde2ed2b4070eb645ff55fc61`.
- QuangNV_R46_Tao_EXE_TEST.zip — `338caf9f512149d0f2368cea50d7b4f4c093ba5290999077f001e04a414f584d`.

Chờ Word Windows. Giải nén gói dựng, đóng Word, chạy TAO_R46.cmd, chọn báo cáo nhiều trang đã dùng để thử. Bộ dựng chạy đường gọi chuẩn hóa của Ribbon trên hai bản sao, gồm ca lề sai, thiếu PAGE, tên cơ quan dài, chạy lại và Undo/Redo. Chỉ tạo EXE TEST khi các điều kiện kiểm tra đạt. Gửi lại GUI_LAI_R46.zip hoặc LOI_R46.zip. Chưa biên dịch hoặc nghiệm thu R46 trên Word, chưa có EXE R46. EXE V1 đã đối chiếu gần nhất là R45-test1. Chưa phát hành OTA.

## R46 · Đối chiếu đầu vào · 14/12/2026

Tiếp tục từ R45-test1. Báo cáo đối chiếu có một section A4, 5 bảng, lề trên/dưới 1134 twip, trái 1701, phải 964, đã bật titlePg và có PAGE ở header thường. Nhật ký ghi trạng thái 2 nhưng thiếu kết quả theo bước. Khi thử cần có cả trường hợp thiết lập đã đúng và bản sao có lề sai, thiếu PAGE; kiểm tra dòng tên cơ quan và bảo toàn nội dung. Đây là mốc khảo sát trước khi sửa mã.

## R45-test1 · Phản hồi chưa đạt · 14/12/2026

Ảnh R45:34 xác nhận vẫn bỏ qua lề và số trang. Nhật ký mới đến 20:32:32 có NORMALIZE STATUS 2 và ORIGINAL RETURNED, nhưng không có bất kỳ trace R45_ hoặc NORMALIZE UNDO trong các lượt cuối; không đủ dữ liệu xác định điều kiện cụ thể. Đọc lại QNV45_TablePlan và QNV45_Pages: vẫn có nhiều nhánh thoát khi gặp thuộc tính bảng/ story không phù hợp hoặc lỗi COM. R46 cần kiểm thử thực thi Word trên bản sao tài liệu, xuất kết quả từng bước ra log độc lập (không phụ thuộc trace Undo), xác minh lề, bảng và PAGE trước khi đóng gói; không chỉ mô phỏng hoặc bỏ cảnh báo. Chưa sửa mã R46 trong lượt này. R45-test1 chưa nghiệm thu; giữ V2 và OTA nguyên trạng.

## R45-test1 · Xác minh Windows · 14/12/2026

GUI_LAI_R45.zip SHA-256 47ded456924167c11cc5a4518a2730ba858e6c3bdb6c16ac2c1af0fb96ac7b24, CRC đạt. KetQua.txt xác nhận R45-build2, COMPILE_COMMAND_DISABLED_AFTER_EXECUTE, QNV125_VBA_BUILD_PASS và QNV125_COMPILE_READBACK_COMPLETE. Đối chiếu độc lập 49 đầu vào với kit build2, 19 đầu ra với bảng băm, 8 thành phần VBA với quy tắc chuẩn hóa mã của trình build đều khớp. Log x86/x64, HomeAudit, R42_LANDSCAPE_PAIR_PASS và R42_XPS_BACK_ROTATION_PASS đạt; 6 cảnh báo CS0618. Không chạy chuẩn hóa thực tế trong build.

EXE tái tạo từ R44 và Installed45.dotm khớp SHA-256 Windows d7680f34e4178da4ed6a3dcf390e0b067c736cb8e6c6694c33b4fffdcac534b3; tên QuangNV_Setup_1.0.8_R45_Universal_TEST.exe, 60.600.832 byte. 38 tài nguyên kiểm tra, 37 giữ nguyên từng byte; chỉ QuangNV.dotm đổi; trong mẫu chỉ word/vbaProject.bin và docProps/custom.xml đổi, VBA khớp mẫu native readback. ZIP trả về không chứa EXE gốc. Tái tạo đúng mã băm, không ký số.

Nguồn riêng R45-test1 f3c412511e24a422303bfbe7f660bb02615addd6, kế thừa R45-build2 b80be51c0463ad9e6bf16e8eb74bbe6003b3b815, giữ cả mốc lỗi build1. 77 thẻ, git fsck đạt. QuangNV_R45_TEST_Source.zip SHA-256 004ae9c25d092a0e0b2c4812f7edcc34f5697eba1d07ab60d72e239f2c7c0127; bundle SHA-256 6371b94232855325e75735289d2a641fbfdc5f708d38fb54d1f1c6fba4c17be5. Gói chứa bundle, nguồn build2, kit build2, EXE nền R44, ZIP Windows, báo cáo và repack.py. Nguồn và EXE đã lưu riêng và tải lại trùng SHA-256. Chưa xác nhận 100% nguồn lịch sử hoặc biên dịch sạch mọi bản.

Nghiệm thu: thử báo cáo gốc một lần, kiểm lề, số trang từ trang 2, tên cơ quan/quốc hiệu, đường kẻ, bảng/chữ ký, Ctrl+Z và lần chạy lại. Nếu cảnh báo, gửi DOCX và progress.log có trace R45; không coi compile là nghiệm thu chuẩn hóa. Vẫn chờ nghiệm thu in giấy. Không OTA, không thay đổi V2.

## R45-build2 · Sửa lỗi biên dịch · 14/12/2026

LOI_R45.zip SHA-256 6af5e6770e8abc8ba84f7226f9a11b87b98cfa752e3bb61389d1f4e2f34ce75a, ZIP có Build.log, Start.txt, Inputs.txt, KetQua.txt. Đã nhập 8 thành phần VBA, lưu candidate, reference VBA/Word/stdole/Office/MSForms không báo hỏng. Compile không xác minh được, cscript trả lỗi; chưa đóng gói EXE. Nhật ký không chứa thông báo gốc của trình biên dịch. Phân tích tĩnh xác định QNV45_TablePlan khai báo và dùng biến scale, trùng reserved-name Scale theo đặc tả MS-VBAL. R45-build2 đổi thành fitRatio trong khai báo và tất cả nơi sử dụng, không đổi phép tính. Chưa xác nhận đây là lỗi duy nhất bằng Word. Build.vbs bổ sung thu thập vị trí code pane của đúng project candidate khi compile lỗi; vẫn dừng nếu compile không xác minh, không bỏ qua lỗi hoặc đổi bảo mật. C# build chỉ đổi nhãn build2; thuật toán in, Ribbon, AI, Offline giữ nguyên. Thêm kiểm tra tĩnh tên biến trong mô hình; 7 ca bảng, 10 ca stories, 6 guard, 11 heading, 16.380 orientation và 5.070 mô hình ghép mặt đạt. Hai báo cáo đối chiếu mô hình co bảng đạt; không phải Word native.

Nguồn riêng b80be51c0463ad9e6bf16e8eb74bbe6003b3b815, kế thừa R45-build1 88a9c75603911fde4466d2c63a83ecb8871d2c77. 76 thẻ, 33 ánh xạ EXE cũ; git fsck, clone bundle, dựng lại kit và đọc lại cả ba file thư viện trùng byte. R45-build1 giữ riêng.
- QuangNV_R45_Build2_Source.zip: SHA-256 961c6e7406275f37a77ed9138d36580b31436af03de78b3d11a1274db6b82689
- bundle: SHA-256 559c09bf0ca5977e75967b3f63895411fda21d34e349011ae50af6d0a1d63184
- QuangNV_R45_Build2_Tao_EXE_TEST.zip: SHA-256 939a5e0ab9159c53ea17a564a781eb574a67f8ce0d9b39fd1b2702f848d38678
- QuangNV_R45_Build2_Bien_dich.zip: SHA-256 ff81de7ff6c15f6767379c584020cb69b0692c12b9143ddc09e43cda285795f4

Đóng Word (đóng candidate lỗi không lưu nếu đang mở), giải nén ZIP build2 vào thư mục mới, chạy TAO_R45.cmd. Khi thành công gửi GUI_LAI_R45.zip; nếu lỗi gửi LOI_R45.zip và ảnh lỗi Compile cùng dòng code chọn. EXE vẫn mang tên R45 vì build1 chưa có EXE. Chưa xác nhận compile, runtime, Undo hay in giấy; không OTA, không đổi V2. Không công khai log thô.

## R45-build1 · Xử lý bảng vượt lề và vùng số trang · 14/12/2026

Ảnh R44:34 xác nhận nhánh biểu mẫu trả kết quả nhưng có hai cảnh báo: giữ lề do bảng/khổ giấy, giữ Header/Footer và chưa xác nhận số trang. Chưa có DOCX sau R44 hoặc log mới nên không xác định chính xác thuộc tính Word nào gây chặn. Đối chiếu ba báo cáo trước đó: 5 bảng/mẫu, A4 dọc, bảng dữ liệu khoảng 16,5 cm, bảng ký 16,5–16,68 cm; hai tệp không có header/footer parts. Không suy ra cấu hình thực tế từ ảnh. R44 chỉ cần một bảng không vừa bề rộng dự kiến là bỏ cả bước lề; kiểm tất cả stories với điều kiện PAGE-only một đoạn nghiêm ngặt.

Nguồn riêng R45-build1 88a9c75603911fde4466d2c63a83ecb8871d2c77, nền R44-test1 104a33b397c8d40b2737ad9d09052972e0409711. Nhận A4 theo kích thước thực và hướng. Preflight toàn bộ bảng; bảng chữ nhật đơn giản vượt nhẹ vùng in được co cột tỷ lệ, hệ số tối thiểu 0,85, cột ít nhất 24 pt; không giảm cỡ chữ trong bảng. Bảo vệ bảng nổi, lồng, không đều, có ảnh/neo/content control khi cần co. Kiểm tra kích thước từng cột sau xử lý, bảo toàn chữ và số bảng. Nếu không thể xác minh thì giữ lề, ghi nguyên nhân. Có thể thay đổi phân trang. Phân biệt story không tồn tại, trống (kể cả nhiều đoạn), PAGE-only, nội dung phức tạp hoặc lỗi COM; bỏ qua story trang chẵn nếu không dùng; di chuyển PAGE-only footer khi an toàn, kiểm trường PAGE, ẩn trang đầu, bắt đầu 1, không trùng ở footer. Nội dung header/footer phức tạp vẫn được bảo vệ; ghi rõ story và mã lỗi, không tự xóa nội dung khác. Chuẩn hóa phông/cỡ chữ đoạn thân có nhấn mạnh xen kẽ, giữ kiểu đậm/nghiêng; giữ cải tiến R44. Nếu còn cảnh báo, nội dung kết quả báo chưa hoàn tất toàn bộ (tiêu đề cửa sổ host cũ giữ nguyên). Không phục hồi chữ đã mất từ trước.

Kiểm tra tĩnh: chỉ nhánh biểu mẫu và điểm gọi Module1.bas đổi, các module còn lại/Home/Ribbon byte-identical. 7 ca mô hình co bảng, 10 ca kế hoạch stories; mô hình ba báo cáo với lề minh họa 30/17 mm cho kết quả các bảng đơn giản vừa vùng in; 3 báo cáo vào đúng nhánh, công văn đối chứng không vào, 6 ca guard, 11 ca heading. 16.380 tổ hợp hướng và 5.070 mô hình ghép mặt đạt. Không phải chạy VBA/Word. 75 thẻ, 33 ánh xạ EXE cũ. Git fsck và clone bundle đạt, tái tạo kit trùng từng byte. Chưa có EXE R45, chưa biên dịch Word, chưa xác nhận số trang hiển thị thực tế, Undo, chạy lại hoặc in giấy. Không OTA, không đổi V2.

- QuangNV_R45_Source.zip — SHA-256 07a257ad999fe8b340d9fdd5be6932c416cb59ac39280bcd3e66daae8fdb05d5; bundle SHA-256 7070327ac52cf11c606fdd9ecc16223cc79b582bc53fa2254980d4b3e5412962.
- QuangNV_R45_Tao_EXE_TEST.zip — SHA-256 b369caeef7db6782934606586fb36428e55583fa614365f55b7d5068a552dc01.
- QuangNV_R45_Bien_dich.zip — SHA-256 6d0043094fbd4d6aa06435fa64b23dd557cc78342bcbb127ac09570f66b82510.

Cả ba gói lưu thư viện riêng và tải lại trùng byte. Gói nguồn gồm bundle, EXE nền và kit R44, hai kit R45 và hướng dẫn. Nguồn native/hồ sơ cũ hơn lưu riêng trong R44-test1 archive; khoảng trống lịch sử vẫn còn. Không đưa tài liệu cá nhân hay ảnh/log lên GitHub công khai.

Windows: đóng Word, giải nén toàn bộ, chạy TAO_R45.cmd. Gửi GUI_LAI_R45.zip (hoặc LOI_R45.zip/Start.txt nếu lỗi); cài EXE kết quả, không chạy R44.exe nền. Thử bản sao báo cáo gốc, kiểm cả lề, cột, chữ, số trang từ trang 2, bảng ký, Undo, lần thứ hai, công văn và văn bản Đảng. Nếu vẫn cảnh báo gửi cả DOCX sau chuẩn hóa và progress.log mới có R45_STORY, R45_MARGINS_SKIPPED/TABLE_FIT, R45_PAGE_FIELD_OK/SKIPPED để xác định đúng thuộc tính. In giấy R42 vẫn chờ nghiệm thu.

## R44-test1 · Xác minh kết quả Windows · 14/12/2026

Nhận GUI_LAI_R44.zip, SHA-256 f059324bff109167f781421d58eed062cfa6ca94da6c45f16ad936c574468896; CRC đạt. Đối chiếu 49 đầu vào với kit R44 và 19 đầu ra với bảng băm. 8 thành phần VBA đọc lại khớp theo quy tắc so mã của build. Nhật ký Word COMPILE_COMMAND_DISABLED_AFTER_EXECUTE, QNV125_VBA_BUILD_PASS; x86/x64, HomeAudit, R42_LANDSCAPE_PAIR_PASS và R42_XPS_BACK_ROTATION_PASS đạt; 6 cảnh báo CS0618. Không thực thi chuẩn hóa trong build.

Tái tạo EXE từ R43 đã xác minh và Installed44.dotm, khớp SHA-256 Windows: 983a1d52c53c01ea62764c7f0544b2ecdf90ae0de786325b7623748bd9cf7602; QuangNV_Setup_1.0.8_R44_Universal_TEST.exe, 58.547.712 byte. Kiểm tra 38 tài nguyên, 37 giữ nguyên từng byte; chỉ QuangNV.dotm thay đổi, trong mẫu chỉ VBA và thuộc tính phiên bản; hai XML Ribbon giữ nguyên. ZIP trả về không chứa EXE, EXE giao lại là bản tái tạo trùng byte theo SHA-256 Windows.

Nguồn riêng R44-test1: 104a33b397c8d40b2737ad9d09052972e0409711, kế thừa R44-build1. 74 thẻ. QuangNV_R44_TEST_Source.zip SHA-256 0a41531e909429d793a12e8ade8ac84088795311cc5418cb429d3b1f7218051e; bundle SHA-256 bf65771b4b763bb1b2172f5f3ebba7388b6461baab6f9e76260b712977b24e2d. Gói nguồn gồm bundle, gói nguồn R44-build1, kit R44, EXE nền R43, ZIP Windows và báo cáo xác minh. Nguồn và EXE lưu thư viện riêng, tải lại trùng byte, clone bundle sạch và git fsck đạt, chạy R44/Verified/repack.py tái tạo EXE trùng byte. Các khoảng trống lịch sử vẫn còn; không khẳng định biên dịch sạch toàn bộ phiên bản cũ.

Nếu đã cài EXE R44 trên máy có đúng mã băm thì không cần cài lại. Thử báo cáo gốc chưa chuẩn hóa, kiểm tra phần đầu, cột, lề, đường kẻ, mã mẫu nếu có, số trang, bảng ký, lần chạy thứ hai và Ctrl+Z; thử công văn và văn bản Đảng. Khi lỗi gửi DOCX sau chuẩn hóa và progress.log. Chưa nghiệm thu Word, chưa nghiệm thu in giấy, chưa ký số hoặc OTA. Không đổi V2.

## R44-build1 · Chuẩn hóa tại chỗ phần đầu biểu mẫu · 14/12/2026

Nguồn riêng 72ffba0bf608312dc225f5599efeeab1a4c8d8cf, kế thừa R43-test1 7936e3e7468a6a61ce1dc5b01f016cfc97219f70. Nhật ký R43 xác nhận nhánh biểu mẫu thực thi nhưng không chỉnh phần đầu. R44 giữ bộ nhận diện R43 và thay xử lý định dạng: tách phạm vi từng dòng theo paragraph và Shift+Enter hiện có, chuẩn hóa tên cơ quan/quốc hiệu/tiêu ngữ/ngày theo cấu hình, giữ chữ và đường kẻ ký tự, thử sáu tỷ lệ cột với thống kê dòng Word và điểm phạt từ lẻ/không đo được. Không thu nhỏ cỡ chữ để ép dòng. Căn tiêu đề và trích yếu, dùng lại bộ cân dòng tiêu đề. Áp dụng lề A4 dọc nếu mọi hàng bảng khác vừa khổ dự kiến; giữ lề và cảnh báo nếu quá rộng hoặc không kiểm tra được. Không trực tiếp sửa bảng dữ liệu và ký. Có thể thay đổi phân trang khi chỉnh lề. Không tự tạo chữ đường kẻ còn thiếu hoặc khôi phục mã mẫu đã mất. Phân biệt Header/Footer không tồn tại với nội dung cần bảo toàn; kiểm tra trường PAGE và ẩn trang đầu, ghi trace đã xử lý/bỏ qua. Ghi R44_HEADER_BEGIN, R44_MARGINS_APPLIED/SKIPPED, R44_RULES_PRESERVED hoặc R44_RULE_CHECK, R44_HEADER_RATIO, R44_PAGE_FIELD_OK/SKIPPED_EXISTING_STORY, R44_FORM_TEXT_OK. Nếu không xác minh được bố cục, có cảnh báo; kiểm tra chữ và số bảng vẫn giữ. Không suy diễn nguyên nhân chính xác của thiếu số trang R43 từ log.

Kiểm tra tĩnh xác nhận chỉ thay hàm định dạng biểu mẫu và điểm gọi trong Module1.bas; các module khác, Home và Ribbon trùng từng byte. Mô hình nhận diện R43: 6 ca tổng hợp, 11 ca đề mục, 3 báo cáo vào đúng nhánh, công văn đối chứng không vào. Mô hình độ rộng chữ Tinos (không phải Word): từ lẻ cuối dòng 0->0, 1->0, 1->0, phương án 50/50. Không khẳng định kết quả Word. 16.380 tổ hợp hướng và 5.070 trường hợp ghép mặt mô phỏng đạt. 73 thẻ, 32 ánh xạ EXE cũ; git fsck đạt; khôi phục bundle sạch và dựng lại cả hai kit trùng từng byte. Chưa biên dịch native, chưa kiểm thử Ctrl+Z, lần hai, số trang hay in giấy. Không OTA hoặc đổi V2.

- QuangNV_R44_Source.zip — SHA-256 fc0ed0684223c2fe59790062b2182e5d05e1b37829acb26fa6a1fc489ec6a023; bundle SHA-256 2c9488ed5187a9a6bf3d1b647a8afd192e7c11cf110e724d9cb9f8cd467ee04f.
- QuangNV_R44_Tao_EXE_TEST.zip — SHA-256 3ee20b5878d05c997f00d6c7767e061d5fd1d658bbc2b568f8bbc5ca9d961a29.
- QuangNV_R44_Bien_dich.zip — SHA-256 11700f8b9da3fcc44a2cbcb5cb4bdf2d1e819072a54d57f56dd1688caa4f8eae.

Cả ba lưu thư viện riêng, tải lại và so từng byte. Gói nguồn có bundle, EXE R43 và kit R43 đã xác minh để dựng lại R44; đầu vào cũ hơn nằm ở gói R43-test1 lưu riêng, các khoảng trống lịch sử vẫn còn. Không công khai tài liệu cá nhân.

Windows: đóng Word, giải nén gói chính, chạy TAO_R44.cmd, cài EXE R44 ở thư mục kết quả, gửi GUI_LAI_R44.zip hoặc LOI_R44.zip/Start.txt nếu lỗi. Không chạy R43.exe nền. Thử bản sao báo cáo gốc, kiểm tra ngay lần đầu và lần hai, Ctrl+Z, số trang, cột, đường kẻ, bảng và chữ ký, công văn và văn bản Đảng. Giữ nghiệm thu in giấy R42. 

## R43-test1 · Nhật ký thực thi xác nhận giới hạn nhánh biểu mẫu · 14/12/2026

Đã đọc tệp progress(20261214-123417).log đầy đủ. Có 8 lần chạy từ 19:26:44 đến 19:27:58, đều NORMALIZE PROFILE READY, RUN ORIGINAL RibbonChuanHoa, R43_FORM_TEXT_OK, NORMALIZE STATUS 2, end:CLOSED, undo_available:1, ORIGINAL RETURNED. Nhánh R43 thực sự được chọn và trả về trạng thái thành công theo VBA; không thấy mã lỗi thực thi ở 8 lần này. Không coi undo_available:1 là kiểm thử Ctrl+Z thực tế. Nhật ký không gắn tên tài liệu/phiên bản cho từng lần, nhưng dấu R43_FORM_TEXT_OK xác nhận mã nhánh R43. Không có chỉ dấu safePages hoặc số trang đã tạo trong trace. Không thể xác định vì sao thiếu số trang chỉ bằng log.

Đối chiếu mã nguồn R43/source/Module1.bas: QNV43_FormatForm chỉ định dạng đoạn thân an toàn, giữ nguyên bảng thể thức/lề/tiêu đề/khối ký; QNV16N_NormalizeOwned bỏ qua nhóm hậu xử lý cũ khi q43Form=True. Thành công hiện dựa vào bất biến chữ và số bảng, không kiểm tra bố cục phần đầu; đây là nguyên nhân thiết kế khiến báo thành công dù chuẩn hóa chưa đầy đủ. R43 không phải lỗi treo hay không nhận diện trong các lần có trace. R44 cần chuẩn hóa từng vùng tại chỗ, giữ chữ và ngắt dòng, định dạng từng dòng mềm trong bảng đầu, cân cột theo bề rộng thực và đo số dòng, áp dụng lề phù hợp mà không phá bảng, xử lý số trang an toàn và ghi trace phân biệt đã tạo/bỏ qua/lỗi. Không coi kiểm bảo toàn chữ là đủ để báo chuẩn hóa hoàn chỉnh. Kiểm thử Word với cả hai kiểu có/không mã mẫu, lần đầu và lần hai, Ctrl+Z và hồi quy. Chưa sửa mã hoặc tạo R44 trong lượt phân tích nhật ký; giữ R43-test1, chưa OTA, chưa nghiệm thu in giấy. Không công khai log thô hoặc nội dung cá nhân.

## R43-test1 · Phản hồi chuẩn hóa chưa đạt · 14/12/2026

Chủ dự án báo vẫn không chuẩn hóa được và gửi DOCX mới. Kiểm trực tiếp ZIP CRC đạt, một section, 39 đoạn cấp thân, 5 bảng, không documentProtection, bookmark hoặc field; không có phần header đánh số trang. Bảng đầu vẫn có hai đường kẻ ký tự, ngày có dấu chấm, hai tiêu đề ngoài bảng căn giữa, đề mục chính hiển thị căn trái; tên cơ quan còn một tiếng xuống dòng riêng. So các khối chữ trong thân (kể cả bảng) với bản gốc đã nhận ở lượt trước: chỉ thiếu dòng mã mẫu ở đầu; không xác định được mất ở lần nào, vì chưa có cặp trước/sau riêng của lượt R43. Mô hình check_form.py chọn nhánh (4,42), 9 đề mục, không phải thực thi VBA. Đã đọc mã QNV43_FormPlan và QNV43_FormatForm: nhánh bảo toàn chủ động không chỉnh bảng đầu, lề hoặc khối ký; kiểm tra an toàn header/footer có thể bỏ qua đánh số trang. Đây là hạn chế thiết kế đã xác định, chưa xác định mã lỗi thực thi hay nhánh Word đã chọn.

Cần progress.log mới nhất tại %LOCALAPPDATA%\\QuangNV\\ProgressPilot\\progress.log, đặc biệt NORMALIZE PROFILE READY, NORMALIZE UNDO, NORMALIZE STATUS hoặc NOT STARTED, để phân biệt preflight, nhận diện, lỗi trong nhánh, bỏ qua đánh số trang và Undo. R44 ưu tiên chuẩn hóa thực sự phần đầu biểu mẫu theo vùng đã nhận diện, bảo toàn mã mẫu/chỗ điền và đường kẻ; dùng nhật ký xác định lỗi trước khi đóng gói, bổ sung ca có/không mã mẫu và chạy lại, không suy đoán đã khắc phục. Không công khai tài liệu hoặc dữ liệu cá nhân. Chưa đổi mã, chưa tạo R44, R43-test1 là bộ cài mới nhất đã xác minh nhưng lỗi chuẩn hóa chưa nghiệm thu; giữ nguyên các điều kiện in giấy, V2 và OTA.

## R43-test1 · Xác minh kết quả Windows · 14/12/2026

Nhận GUI_LAI_R43.zip, SHA-256 ef2fe80021d658606befb3379d165c4fecd91c90b814f6820580c4d9269e369d; CRC đạt. Đối chiếu 49 đầu vào với kit R43, 19 đầu ra với bảng băm, 8 thành phần VBA đọc lại với nguồn theo chuẩn so mã của trình build. Word báo COMPILE_COMMAND_DISABLED_AFTER_EXECUTE và QNV125_VBA_BUILD_PASS. C# x86/x64, HomeAudit, R42_LANDSCAPE_PAIR_PASS và R42_XPS_BACK_ROTATION_PASS đều đạt theo log; 6 cảnh báo CS0618. Chưa chạy chuẩn hóa thực tế.

Dựng lại EXE từ R42 đã xác minh và Installed43.dotm trong ZIP trả về, khớp SHA-256 Windows: 80e38133e20e1a531b01fda2cf00a81e19d694f7777152f670b32b937cd70a11; tên QuangNV_Setup_1.0.8_R43_Universal_TEST.exe, 56.507.904 byte. 38 tài nguyên được kiểm tra, 37 giữ nguyên từng byte; chỉ QuangNV.dotm thay đổi, trong mẫu chỉ VBA và thuộc tính phiên bản đổi. Hai XML Ribbon giữ nguyên. Không có EXE gốc Windows trong ZIP; EXE giao lại được phục dựng đúng mã băm.

Nguồn riêng R43-test1: 7936e3e7468a6a61ce1dc5b01f016cfc97219f70, kế thừa R43-build1. 72 thẻ trong bundle, git fsck và kiểm tra bundle đạt. Gói QuangNV_R43_TEST_Source.zip SHA-256 adea66f7223a3da63fa24ea7e5bc3616c1a62263aaddce523c7319095f6d9538; bundle SHA-256 877db10ca88250624d37f584dcea7d98f7b696b35decfdcfd11355f3c7a6e1c1. Lưu nguồn, ZIP Windows và EXE trong thư viện riêng, tải lại nguồn và EXE khớp SHA-256. Có script repack.py, kiểm tra khôi phục trùng byte; chưa chứng minh biên dịch sạch mọi phiên bản cũ.

Nghiệm thu: nếu đã cài EXE R43 đúng mã băm không cần cài lại. Mở bản gốc chưa chuẩn hóa, chạy một lần, kiểm mã mẫu, đường kẻ, chỗ điền ngày, đề mục, bảng và chữ ký; Ctrl+Z, chạy lại, thử văn bản thông thường và văn bản Đảng. Nhánh bảo toàn chưa tự sửa mọi sai sót vốn có ở đầu biểu mẫu. Kiểm lại in giấy cặp 9/10 và 11 trang. Chưa ký số, chưa OTA, không thay đổi V2.

## R43-build1 · Bảo toàn báo cáo và biểu mẫu · 14/12/2026

Nguồn riêng f20120a0800d44f036dab210bdaa4d798bacc400, kế thừa R42-test1 a40627b4f9f7f4af80958eddfbd8c9f343acb393. Khôi phục nguồn R42 từ kho riêng, kiểm SHA-256 và git fsck. Chỉ thêm nhánh VBA QNV43_FormPlan/QNV43_FormatForm vào giao dịch Undo đang có. Nhận diện biểu mẫu một section có bảng thể thức hai ô, tiêu đề ngoài bảng, đề mục và các bảng tiếp theo. Có hoặc không có mã mẫu; không có mã mẫu cần thêm bằng chứng cấu trúc. Loại trừ số văn bản, kính gửi và khối mở đầu lặp. Bỏ qua bước tái tạo đầu/cuối văn bản đối với nhánh này, giữ nguyên nội dung, ngắt dòng mềm, lề, bảng, tiêu đề, khối ký và định dạng có ý nghĩa. Căn trái đề mục, định dạng thân bài an toàn, số trang khi header/footer đủ điều kiện. So toàn bộ chữ và số bảng trước/sau. Đây là phương án bảo toàn cấu trúc gốc, chưa tự cân lại phần đầu hoặc sửa mọi thể thức vốn sai. Dùng bản gốc chưa chuẩn hóa, không phục hồi nội dung đã mất từ tệp sau chuẩn hóa.

Mô hình OOXML độc lập: 6 ca nhận diện tổng hợp, 11 ca phân cấp, hai báo cáo gốc chọn đúng nhánh, một công văn đối chứng giữ nhánh cũ, một báo cáo đã bị sửa cũng được nhận diện nhưng không thể khôi phục chữ mất. Đây không phải chạy VBA trên Word. So byte toàn bộ Home/Ribbon; chạy lại 16.380 tổ hợp hướng in và 5.070 trường hợp ghép mặt. Nguồn mới 71 thẻ; 31 ánh xạ EXE cũ giữ nguyên. Gói tạo EXE dùng nền R42 đã xác minh và chỉ thay QuangNV.dotm, yêu cầu 37 tài nguyên còn lại khớp từng byte. Chưa biên dịch Windows, chưa có EXE R43, chưa xác nhận Undo, bố cục, lần chạy thứ hai hoặc in giấy. Không OTA, không thay đổi V2.

- QuangNV_R43_Source.zip — SHA-256 3669523fbaf0eb7dfa81a3b6d9858c588bc16a95f1f59e5667fb32dd6c2932b4; bundle SHA-256 78688d058ec48f46d1b8a6b937440c83d59a3c6de984cb5c93dbba24334b159c.
- QuangNV_R43_Tao_EXE_TEST.zip — SHA-256 0145d4c4071a19aed29ed83f49328005cc5995db27a43d543192f96a693d5f23.
- QuangNV_R43_Bien_dich.zip — SHA-256 852f2c30d4ac755e229e9858b5c95c7744bd421c6b1e617043c7310fe5f16bd5.

Cả ba gói đã lưu thư viện riêng, tải lại và so từng byte. Git bundle khôi phục sạch, fsck đạt, tái tạo cả hai kit trùng byte. Các khoảng trống nguồn lịch sử trước đây vẫn còn. Không lưu nội dung tài liệu cá nhân trong kho công khai hoặc gói nguồn.

Trên Windows đóng Word, giải nén toàn bộ gói chính, chạy TAO_R43.cmd. Nếu thành công, cài QuangNV_Setup_1.0.8_R43_Universal_TEST.exe trong thư mục kết quả, gửi GUI_LAI_R43.zip. Nếu lỗi gửi LOI_R43.zip hoặc Start.txt. Không chạy R42.exe nền trong Bo_dich. Thử cả hai báo cáo gốc, bấm một lần, kiểm tra các thành phần giữ nguyên, Ctrl+Z, chạy lại, kiểm tra công văn và văn bản Đảng. Vẫn giữ điều kiện nghiệm thu cặp 9/10 R42 trên giấy.

## R42 · Đối chiếu trước/sau chuẩn hóa báo cáo thành tích · 14/12/2026

Đã nhận hai DOCX trước và sau chuẩn hóa. Kiểm trực tiếp OOXML, cả hai ZIP CRC đạt, 40 đoạn cấp thân, 5 bảng, một section, không drawing/pict hoặc pBdr. Bản đầu có mã biểu mẫu phía trên bảng thể thức, bảng đầu hai ô mỗi ô một đoạn chứa nhiều ngắt dòng mềm, tiêu đề/trích yếu ngoài bảng, đề mục phân cấp và bảng ký. Bản sau mất mã biểu mẫu, mất hai đường kẻ ký tự trong bảng thể thức (đoạn rỗng thay thế, không thấy border/drawing), mất dấu chấm điền ngày; quốc hiệu từ 12 lên 13 pt trực tiếp, tên cơ quan bị ngắt một tiếng riêng; cột thể thức thay đổi, lề phải từ 1,5 lên 1,7 cm. Đề mục I/II/III, 1/2, a/b chuyển từ căn trái sang căn đều, first-line indent 1,27 cm; a/b mất đậm trực tiếp. Chú thích trong ngoặc ở đề mục III bị đổi chữ hoa và đậm, chú thích ký trong bảng bị đổi chữ hoa, mất nghiêng trực tiếp. Ba bảng dữ liệu thay đổi grid từ 5,5/5,5/5,5 sang 2,2/5,5/8,8 cm; cần phân biệt thay đổi phù hợp với lỗi phá bố cục. Bảng ký đổi grid và tách đoạn. Có thêm header đánh số trang; không coi đây là lỗi. Nội dung chính và số bảng vẫn còn. Chưa xác định hàm gây lỗi hoặc chạy Word, chưa sửa mã.

R43: nhận diện các vùng độc lập (mã biểu mẫu, bảng thể thức có Shift+Enter, tiêu đề/trích yếu ngoài bảng, đề mục phân cấp, bảng dữ liệu, bảng ký và chú thích). Bảo toàn mã mẫu, chỗ điền, nội dung, chữ thường/hoa, định dạng có ý nghĩa và đường kẻ; nếu thay đường kẻ phải xác minh tồn tại sau xử lý. Cân cột theo chiều rộng thực, không để một tiếng lẻ hoặc giảm cỡ chữ tiêu đề. Không áp dụng quy tắc thân bài cho đề mục hay bảng ký. Chỉ thay đổi bảng dữ liệu khi cần và không làm xấu bố cục. Kiểm thử một lần bấm, chạy lại ổn định, Undo, nhiều mẫu độc lập, hồi quy các chức năng R42, giữ nghiệm thu in giấy. Không đưa tài liệu, tên cá nhân, nội dung báo cáo lên GitHub. Chưa tạo R43; mốc nền vẫn R42-test1.

## R42 · Phản hồi chuẩn hóa báo cáo thành tích · 14/12/2026

Chủ dự án báo không chuẩn hóa được một báo cáo thành tích trên luồng thử R42. Kiểm tra trực tiếp OOXML: ZIP CRC đạt, một section A4 dọc, không khóa chỉnh sửa, không tracked changes, không drawing; 36 đoạn cấp thân và 5 bảng. Bảng đầu 1 hàng 2 ô, chứa 2 đoạn cơ quan và 3 đoạn quốc hiệu/tiêu ngữ/ngày tháng; hai khối dài tự xuống dòng, không có viền đoạn. Ba đoạn tiếp theo ở ngoài bảng: tên loại báo cáo thành tích, trích yếu đề nghị danh hiệu và dòng ký tự gạch ngang. Thân có đề mục I/II/III, các cấp 1/2 và a/b, ba bảng dữ liệu ba cột, một bảng ký hai cột và xác nhận cuối ngoài bảng. Tệp không có dấu hiệu hỏng cấu trúc. Chưa tái hiện trong Word hoặc có nhật ký lỗi nên chưa xác định nguyên nhân mã.

Yêu cầu bản sửa kế tiếp: nhận diện phần đầu kết hợp bảng và đoạn ngoài bảng, phân biệt bảng dữ liệu/bảng ký với bảng thể thức, xử lý tên loại và trích yếu nhiều dòng, đường kẻ ký tự, bảo toàn biểu mẫu, bảng, chữ ký, nội dung, phân cấp và đánh số trang. Không viết quy tắc riêng theo tên cơ quan, người hay một báo cáo. Kiểm tra một lần bấm, lần chạy thứ hai không sinh thay đổi ngoài dự kiến, Undo và hồi quy các mẫu đã chạy ổn. Không đưa tài liệu hoặc thông tin cá nhân lên GitHub. Mới ghi nhận lỗi, chưa sửa mã, chưa tạo R43; giữ R42-test1 và điều kiện nghiệm thu in giấy.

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

Ảnh người dùng gửi ngày 14/12/2026 cho thấy đã có `QuangNV_Setup_1.0.8_R41_Universal_TEST.exe` cùng `GUI_LAI_R41.zip`. Có thể dùng EXE này để cài thử sau khi đóng Word. Trình tạo chỉ hoàn tất ZIP thành công sau khi kiểm tra bộ cài. Chờ nhận ZIP để đối chiếu nhật ký, mã băm và khôi phục độc lập. Chưa xác nhận kết quả in giấy.

Phản hồi R40 về in hai mặt thủ công sai thứ tự với 11 trang A4, 8 dọc và 3 ngang. Mô phỏng tái hiện lệch cả 5 cặp nếu máy bỏ mặt trắng đầu lượt hai. Chưa có xác nhận nguyên nhân trên giấy.

- R41-print1 (`217f87ecadb91f9251012ef2237d8473954c1d37`) áp dụng cho một bản thủ công, một trang mỗi mặt, số trang chọn lẻ từ 3 trở lên. Với mẫu 11 trang, lượt đầu in 10, 8, 6, 4, 2. Nạp lại nguyên tập một lần lên giấy mới cùng khổ, tờ có trang 2 vào trước. Lượt hai in 1, 3, 5, 7, 9, 11. Cần máy kéo tờ cuối lượt đầu trước và còn giấy mới trong cùng khay. Tắt đảo thứ tự. Giữ hồ sơ hiệu chỉnh. Hàng đợi Canon LBP2900 A4 dọc chưa có hồ sơ dùng mặc định thử nghiệm mặt trắng lên, đầu trang trước. Máy khác chưa có hồ sơ vẫn có thể cần chọn chiều. Chưa kiểm tra trên máy thật.
- R41-build1 (`28f44b379f8b55dd91a7c9a69876fe6018ad8b1b`) giữ nguyên VBA, Ribbon, từ điển, chế độ một mặt, tự động và cách ghép nhiều bản. Mô phỏng độc lập 2.535 lựa chọn trang với hai chế độ giữ và bỏ mặt trắng. Kiểm tra mô phỏng 38 tài nguyên. Đã khôi phục nguồn riêng gồm 66 thẻ, đủ hai mốc R41 và 29 ánh xạ bộ cài cũ. Hai ZIP tạo lại trùng từng byte. Chưa đối chiếu kết quả Windows độc lập, chưa OTA. R40-test1 là EXE gần nhất đã xác minh.

**Tệp riêng và SHA-256**

- QuangNV_R41_Tao_EXE_TEST.zip — `a71eb3fa0cf2bfa31d3110dd8616a9a68503daea26a9026cd96c438eeb4df5fc`
- QuangNV_R41_Bien_dich.zip — `cdc82b42eb58383d25c4eb2aff73a032e3553e905f6e3d715317e6f6aff3b76a`
- QuangNV_R41_Source.zip — `e8f35424d4809ba120d3e373f6720776593c8463d6bbf3a61068a90871f6efd1`

Trên Windows giải nén gói tạo EXE, đóng Word và chạy TAO_R41.cmd. Đối chiếu GUI_LAI_R41.zip với nguồn trước khi nâng mốc TEST. Thử tài liệu 5, 11 và 12 trang trước khi in số lượng lớn. Không đưa tài liệu người dùng lên kho công khai. Phạm vi nguồn các phiên bản cũ vẫn còn khoảng trống.

### Nghiệm thu in hai mặt thủ công R41

Người dùng xác nhận lỗi xảy ra khi **in hai mặt thủ công**. Yêu cầu là phần mềm tự xếp thứ tự trang và chỉ cần nạp lại nguyên tập **một lần**, không rút tờ cuối hoặc sắp lại từng tờ. Khi đã có cấu hình phù hợp, người dùng chỉ cần nạp giấy rồi bấm **Tiếp tục in**.

**Kết quả hiện có** gồm 5.070 trường hợp mô phỏng đạt khi máy kéo tờ cuối của lượt đầu trước. Chưa có kết quả in giấy. Dùng cùng máy in, khay, trình điều khiển và thiết lập A4 khi so sánh R40 với R41. In một bản, một trang mỗi mặt.

| Mẫu | Mặt trước / mặt sau cần thu được | Mục đích |
|---|---|---|
| 5 trang | 1/2, 3/4, 5/trắng | Kiểm tra thứ tự và chiều trên 3 tờ |
| 11 trang, 8 dọc rồi 3 ngang | 1/2, 3/4, 5/6, 7/8, 9/10, 11/trắng | Kiểm tra chuyển hướng, trang cuối và thứ tự đủ 6 tờ |
| 12 trang | 1/2, 3/4, 5/6, 7/8, 9/10, 11/12 | Kiểm tra lại cách in số trang chẵn của R40 |

Hai PDF đã giao riêng dùng để in tạm mẫu 11 trang. In từng PDF ở chế độ một mặt. Thử trực tiếp từ Word bằng QuangNV mới kiểm chứng được chức năng của Add-in.

Nếu còn lệch, ghi tên máy, tờ được kéo đầu tiên sau khi nạp lại, cặp trang thực tế trên mỗi tờ và chiều chữ. Đối chiếu với hai dòng nhật ký `R41_MANUAL_PLAN` và `R41_PASS2`. Giữ riêng tài liệu và nhật ký. Tiếp tục từ R41-build1 khi nhận `GUI_LAI_R41.zip`, chưa chuyển sang bản phát hành.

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

## Tiêu chí nghiệm thu cho mỗi bản sửa V1

Theo yêu cầu của chủ dự án ngày 14/12/2026, mỗi bản sửa V1 phải có cải thiện cụ thể so với bản trước và giữ các chức năng đã chạy ổn định. Bản kế tiếp lấy R39-test1 làm mốc. So hai bản trên cùng dữ liệu và điều kiện, kiểm tra lại lỗi cũ và bổ sung mẫu độc lập. Lưu kết quả trước và sau, lỗi còn lại, phần chưa kiểm chứng và mã nguồn từng mốc.

- Soát Offline theo dõi riêng số lỗi phát hiện đúng, bỏ sót và cảnh báo nhầm trên văn bản đúng. Sửa lỗi theo dõi số vị trí sửa đúng, bỏ sót và sửa nhầm, kể cả từ lặp ở các ngữ cảnh khác nhau. Kiểm tra bảo toàn nội dung và định dạng.
- Chuẩn hóa kiểm tra kết quả ngay lần bấm đầu và độ ổn định khi chạy lại. Không giảm cỡ chữ tiêu đề. Kiểm tra đường kẻ, căn chỉnh và trích yếu.
- In thủ công kiểm tra đúng cặp trang, chiều và số lần nạp lại, kể cả tài liệu xen ngang dọc. Phân biệt mô phỏng với in trên giấy. Kiểm thử lại Ribbon, xóa màu và các chức năng ổn định.
- Chỉ kết luận bản mới tốt hơn khi đã chứng minh cải thiện ở mục tiêu sửa và không phát hiện suy giảm trong phạm vi kiểm thử. Nếu phát hiện lỗi mới, giữ mốc ổn định và sửa tiếp. Ghi rõ phần cần nghiệm thu thực tế, không coi bản TEST là đã nghiệm thu.

## R39 · Phản hồi 05 ngày 14/12/2026

Ảnh sau lệnh Sửa lỗi trên cùng bài cho thấy 7 vị trí màu vàng còn nguyên, gồm “chường” 2 lần, “noại” 2 lần và “xáng” 3 lần. Trong 7 cụm màu xanh nhạt, 3 cụm cần sửa là “đồi chọc” → “đồi trọc”, “sạt nở” → “sạt lở”, “nạ thường” → “lạ thường”. Bốn cụm đang dùng đúng trong ngữ cảnh là “xả thải”, “khí độc”, “trồng cây” và “chung tay”. Hai lỗi bị bỏ sót lúc soát Offline đã được sửa thành “bão lũ” và “nỗi lo ô nhiễm”. Trong R39, QNV24_EditAllowed cho phép đánh dấu nhiều kết quả khớp nhưng bỏ qua khi sửa nếu chuỗi xuất hiện nhiều lần trong đoạn. Dấu hiệu phù hợp với 7 chỗ màu vàng, chưa có dữ liệu đề xuất từng đoạn để khẳng định nguyên nhân. Cần xác minh theo ngữ cảnh từng vị trí, tránh thay đồng loạt và giữ nguyên từ đúng, định dạng, tên riêng. Đây là phản hồi riêng về lệnh sửa, chưa thay mã.

## R39 · Phản hồi 04 ngày 14/12/2026

Ảnh kết quả R39 trên bài về môi trường ghi 2.401/2.401 ký tự, 5 phần, 0 phần bỏ qua, 21 vị trí vàng, 29 vị trí xanh nghi ngờ và 0 vị trí sửa. Không coi 50 vị trí là 50 lỗi chính tả. Hai chỗ bỏ sót thấy trên ảnh và tái hiện bằng mô phỏng cụm từ là “bão nũ” → “bão lũ” và “nỗi no ô nhiễm” → “nỗi lo ô nhiễm”. Mô phỏng cũng cảnh báo nhầm ở “xả thải” và “khí độc”. Ảnh có tô từ “chung” trong “chung tay”, chưa tái hiện được ở mô phỏng riêng. Các lỗi như “môi chường”, “chở thành”, “sử lý”, “sạt nở” đã được đánh dấu xanh, cần xét độ tin cậy theo ngữ cảnh. Kiểm thử cả cụm sai lẫn cụm đúng trên văn bản khác, giữ nguyên chữ khi soát Offline. Chưa sửa mã, chưa có kiểm thử mới trên Word.

## R39 · Phản hồi 03 ngày 14/12/2026

Chủ dự án xác nhận chức năng Xóa màu soát lỗi hoạt động tốt. Bỏ nút này khỏi tab Home. Chỉ hiển thị một nút Xóa màu soát lỗi tại tab Thể thức Văn bản, dòng thứ ba trong nhóm Tiện ích văn bản, dưới Thêm ký tự đặc biệt. Giữ nguyên chức năng. Kiểm tra cả hai định nghĩa Ribbon của mẫu Word và Ribbon COM để tránh hiển thị trùng. Đang tổng hợp, chưa sửa mã.

## R39 · Phản hồi 02 ngày 14/12/2026

In hai mặt thủ công trên máy có cấu hình đã lưu vẫn yêu cầu chọn tờ kéo trước và chiều mặt sau. Tệp kiểm tra có 11 trang A4, gồm hai phần dọc và ngang, lượt đầu 6 tờ. SmartPrint.cs mở UnprofiledReloadDialog cho mọi lệnh in thủ công thông thường có mặt sau, kể cả khi đã có cấu hình. DuplexUi.cs để trống thứ tự khi có nhiều tờ. Cấu hình lưu cách đặt mặt giấy, cạnh nạp và góc xoay, chưa có trường thứ tự tờ. Bước hiệu chỉnh hiện hành dùng tờ cuối trước. Chưa có bằng chứng về thứ tự nạp thực tế của lượt in này.

Tự tính thứ tự và chiều mặt sau theo cấu hình máy in đã kiểm chứng. Không hỏi người dùng các thông số kỹ thuật. Chỉ hướng dẫn lật nguyên tập một lần và xác nhận đã nạp giấy khi cần. Không tự gửi lượt hai khi chưa biết giấy đã sẵn sàng. Kiểm tra 1/2 đến 9/10 và 11/trắng. Chưa sửa mã, chờ tổng hợp.

## R39 · Phản hồi 01 ngày 14/12/2026

**Bổ sung về số lần chạy.** Chủ dự án báo phải bấm Chuẩn hóa thể thức hai lần mới xử lý được văn bản mẫu. Chưa có hai bản lưu xác định rõ từng lượt trên cùng R39, chưa kết luận nguyên nhân. Kiểm tra thứ tự đo lại bố cục, căn hai khối sau khi đổi tên cơ quan và khôi phục đường kẻ. Yêu cầu nghiệm thu là một lần bấm cho kết quả đầy đủ, chạy lại trên cùng tài liệu không đổi nội dung hoặc bố cục và không tạo trùng đường kẻ. Chưa sửa mã.

**Bổ sung về ngắt dòng.** Áp dụng cho tiêu đề văn bản và trích yếu công văn. Khi dòng cuối chỉ có một tiếng, ưu tiên đưa lên dòng trên, giữ nguyên cỡ chữ và nội dung. Đo lại sau khi căn hai khối đầu trang. Tận dụng bề rộng còn trống nếu không ảnh hưởng quốc hiệu, sau đó thử thu nhẹ khoảng cách ký tự riêng trong tiêu đề hoặc trích yếu. Kiểm tra lại số dòng thực trong Word. Nếu không đủ chỗ thì cân lại dòng để giữ cụm từ liền nhau, tránh ép chữ. Mẫu 12 pt có thể giảm từ 4 xuống 3 dòng trong mô phỏng độ rộng ký tự. Chưa xác nhận trực tiếp trong Word, chưa sửa mã.

Đối chiếu một cặp tài liệu trước và sau chuẩn hóa. Hai đường kẻ dưới cơ quan ban hành và tiêu ngữ bị mất. Bản gốc dùng viền dưới của hai đoạn trống, bản sau thiếu cả hai đoạn và không có đường kẻ thay thế. Ô trái thu từ 7,30 xuống 6,55 cm. Tên cơ quan và số văn bản thụt phải 614 twip, trích yếu không thụt tương ứng nên lệch tâm khoảng 5,4 mm. Bản xem trước có một từ đứng riêng dòng cuối trích yếu, cần xác nhận trong Word. Viết tắt đúng vùng cơ quan, giữ tên đầy đủ trong thân bài. Ghi nhận thêm thay đổi dấu chấm cuối dòng kính gửi. Chưa kết luận nguyên nhân trong mã, chưa sửa hoặc tạo bản mới.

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

Đã đọc lại QuangNV_R39_Classic_Source.zip và gói biên dịch, kiểm git fsck, 57 thẻ gồm 9 mốc R39, tái tạo đúng từng byte của R38 và ZIP biên dịch. Xem checkpoint để đối chiếu SHA-256. Chưa chứng minh đủ lịch sử các phiên bản cũ.

## R39-build2 · 14/12/2026

Nếu không tải được gói đầy đủ, dùng R39_Build2_Patch.zip (7.918 byte) trên một bản sao thư mục R39-build1. Giải nén ngay tại thư mục chứa TAO_R39.cmd, chấp nhận thay 4 tệp. Đã kiểm tra cả 39 tệp sau khi ghép trùng nội dung Build 2. Mã nguồn đã lưu ở cùng mốc R39-build2. Chưa xác nhận tải xuống trên máy người dùng.

R39-build1 dừng ở bước 2/4 trên Windows. Nhật ký ghi 11 lỗi CS1504, cả 11 tệp đều có trong Bo_dich\\Home. Chưa chạy đến Word và chưa tạo bộ cài R39.

Mốc riêng R39-build2 (`15a32a432c539e647742355311c7535927788b3e`) dùng đường dẫn tuyệt đối theo vị trí trình tạo, kiểm tra từng tệp trước khi gọi csc và đặt thư mục làm việc của csc tại thư mục mã Home. Gói QuangNV_R39_Build2_TEST.zip có đủ 36 tệp đầu vào khớp SHA-256. Chỉ Build39.cs thay đổi trong nhóm này. Giữ nguyên mã chức năng, VBA và từ điển. Đã đối chiếu 11 tên trong nhật ký và mô phỏng bốn đường dẫn Windows.

Giải nén riêng, đóng Word, chạy TAO_R39.cmd và đối chiếu GUI_LAI_R39.zip mới. Chưa xác nhận biên dịch trên Windows, chưa in thật. EXE gần nhất đã kiểm tra vẫn là R38. Chưa có bản OTA.

Đã đọc lại gói tạo TEST và QuangNV_R39_Build2_Source.zip. Kiểm tra git fsck, 55 thẻ nguồn gồm 7 mốc R39, tái tạo R38 và ZIP Build2 trùng từng byte. Chưa xác minh đầy đủ lịch sử cũ. Xem checkpoint để kiểm tra mã SHA-256.

## R39-build1 · 14/12/2026

Đã nhận lệnh sửa 5 nhóm sau khi chủ dự án báo XONG. Tiếp tục từ mã riêng R39-build1 (`d9afd5906c7f956e68c39b224f70dbd79b18f9c8`). Bộ cài đã đối chiếu gần nhất là R38-test1. Gói tạo TEST trên Windows đã chuẩn bị, chưa có EXE R39 xác nhận, chưa nghiệm thu Word hay in thật. Không phát hành OTA.

- In thủ công cả tập cùng khổ, một lần lật nếu khay đủ chỗ. Chọn theo tờ máy kéo trước kể cả máy lưu cấu hình. Với 11 trang dọc và ngang, giữ các cặp 1/2 đến 9/10 và 11/trắng. Cần tắt bỏ trang trắng và đảo thứ tự trên máy. Mô phỏng 3.840 tổ hợp và hai trường hợp cụ thể.
- Bảng hành chính hai ô căn hai mép, đo lại dòng thực. Giữ tên đủ nếu vừa, rút gọn Trung tâm Y tế khu vực thành TTYT KHU VỰC trong tên cơ quan ban hành nếu cần, sau đó mới chia hai dòng. UBND có mẫu hai dòng. Không tự xóa đoạn cấp trên không xác định.
- Xóa màu soát lỗi trên hai thẻ, chỉ xóa màu trùng dấu QuangNV còn nhận biết, kể cả nền xanh nhạt. Kiểm tra Ctrl+Z và màu tự tô khi thử thật.
- Offline bổ sung 15.072 mục xét ngữ cảnh, gõ nhầm và bảo vệ. Giữ nguyên nội dung. Mô phỏng trên 20 nhóm không mất đáp án cũ. VSEC khớp 1.608/3.341 so với 1.604, cả hai còn 183 gợi ý ngoài đáp án. Mô phỏng chỉ vị trí có dò gần đúng đạt 1.890 so với 1.889. Dò lặp riêng phát hiện một cụm cần xem lại trên 2.890 câu đích. Không cộng các phép đo này với nhau.

Gói riêng QuangNV_R39_Tao_bo_cai_TEST.zip dùng TAO_R39.cmd trên Windows có Word, biên dịch C# và VBA, kiểm tra mã đọc lại và tạo EXE riêng khi đủ điều kiện. Không đổi bảo mật, không tự cài. Cần đối chiếu GUI_LAI_R39.zip cùng bộ cài thực trước khi cập nhật sổ EXE. Giữ cấu hình và chức năng đã ổn định. Xem SHA-256, mã các thẻ và trạng thái ở checkpoint.

Đã đọc lại hai ZIP riêng và khôi phục từ QuangNV_R39_Source.zip. Kiểm tra git fsck, 54 thẻ nguồn gồm đủ 6 mốc R39, 27 ánh xạ bộ cài, dựng lại R38 và gói tạo R39 trùng từng byte. Chưa xác minh đủ 100% lịch sử các bản cũ. Mô phỏng bố trí 38 mục tài nguyên đã qua. Chưa thực thi trình biên dịch native.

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

## R38-dev2 · 14/12/2026

Giới hạn bảo vệ cụm có từ chỉ hướng, bổ sung ngữ cảnh chỉ thời gian và cụm ba tiếng. Khôi phục đáp án từng mất ở XQuAD. Giữ đáp án cũ trong 20 nhóm mô phỏng. Bản chép cũ đạt 38/42 vị trí, chưa thử Word. Đã kiểm tra gói nguồn ở R38-test1.

## R38-dev1 · 14/12/2026

Đã tạo thẻ riêng, chưa giao. Mô phỏng trên bản chép cũ tăng 32 lên 35/42, VSEC lên 1.604/3.341. XQuAD âm đầu mất một đáp án đúng. Cần kiểm tra xung đột trước khi đóng gói. Bản chép khác ảnh mới, không suy ra tỷ lệ đúng của ảnh.

## Phản hồi Offline · 14/12/2026

Ảnh không hiện phiên bản. Quét 1.909/1.909 ký tự, 5 phần, bỏ qua 0. Có 14 vàng, 33 xanh nhạt và 0 xanh lá. Còn bỏ sót và báo nhầm. Không coi số vùng tô là số lỗi đúng. Không đưa ảnh hoặc nội dung riêng vào dữ liệu học. Tiếp tục từ R37-test1 đã xác minh.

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

## R37-dev1 · 13/12/2026

Từ R36-test1, lọc 28 quy tắc trùng gợi ý, thêm 71 dạng đặt sai dấu ở mức cần xem lại. Không dùng bài người dùng để tạo luật. Mô phỏng VSEC tăng 1.595 → 1.600/3.341, vẫn 96/2.890 câu đích có cảnh báo. Bộ 32 câu đúng tự soạn trước khi sửa có 4 cảnh báo trên 2 câu ở R36. Đã tạo thẻ R37-dev1 và gói chênh lệch, đã xác minh trong gói tích lũy R37. Chưa thử trên Word.

## Đối chiếu trước R37 · 13/12/2026

Đã khôi phục R36-test1 từ bản riêng. 7/7 tệp khớp SHA-256, 34 thẻ có tệp nguồn, git fsck đạt. Đóng gói lại R35 và R36 từ nền R32. R36 trùng từng byte với EXE lưu riêng. Kiểm tra 38 thành phần và 20 nhóm mô phỏng đạt. Chưa chạy Word. Đã tìm lại gói nguồn đầy đủ theo bảng kê của R2 và R3, lần lượt xác minh 137/137 và 136/136 mục. Tổng cộng đã đối chiếu 12 gói FullSetup với mã băm lịch sử và toàn bộ bảng kê bên trong. Chưa xác nhận biên dịch sạch hoặc đủ mọi biến thể.

## R36-test1 · 13/12/2026

Đã lưu cả R36-dev1 và R36-test1 trong QuangNV_R36_Source.zip ở tệp riêng ChatGPT. Chưa đồng bộ R36 lên Drive. Tải lại gói và EXE, kiểm tra SHA-256 theo checkpoint, giải nén, chạy theo BAN_GIAO_R36.md. Git fsck đạt, 34 thẻ, tái tạo bảng, đóng gói từ nền R32 trùng từng byte và chạy lại mô phỏng. Chưa xác nhận đủ nguồn lịch sử, đặc biệt trước R11 và các biến thể R17.

Giữ VBA và 36 thành phần khác. Chỉ đổi bảng Offline và phiên bản mẫu. Bảng 1.999.589 byte. 20 nhóm không mất đáp án đúng hay thêm cảnh báo trên câu đối chứng. VSEC giữ 1.595/3.341 và 96/2.890 câu đối chứng có cảnh báo. Bộ bổ sung sau khi khóa bảng có 5 lỗi lặp chủ đích (3 lên 5), 7 lỗi khác (6 ở cả hai bản), 16 câu đúng có tên riêng, địa danh và mã (không cảnh báo). Chưa chứng minh tăng chất lượng chung. Chưa ký, chưa thử Word, không OTA.

R37 ưu tiên kiểm tra Word 32/64 bit trên bản sao, bảng, màu và hoàn tác, tốc độ, Ribbon, in xen kẽ và chuẩn hóa. Chỉ nâng cấp Offline sau khi đối chiếu báo nhầm trên tập mới.

**Đối chiếu trước R36.** Khi đó bản TEST gần nhất là R35-test1. Đã kiểm tra lại 17/17 mã băm EXE R14–R28 với bảng kê cũ, gồm hai biến thể R17 và R25.1. Hai gói khôi phục 01 và 04 khớp SHA-256 và kiểm tra ZIP. Bộ cài R35 trên kho riêng có SHA-256 khớp hồ sơ R35. Chưa xác nhận đủ nguồn gốc của mọi biến thể lịch sử. Chưa nghiệm thu R35 trong Word trên Windows.

## Làm tới đâu lưu hồ sơ tới đó · 13/12/2026

Áp dụng cho mọi lượt làm việc được giao của V1. Ngay khi có thay đổi đáng kể hoặc kết quả mới, kể cả khi đang làm dở, lưu mốc ngay. Trước khi kết thúc lượt, rà lại và lưu phần phát sinh. Không chờ nhắc, xin xác nhận riêng hay đợi đến khi có bộ cài.

- Cập nhật sổ bàn giao và checkpoint V1 trên GitHub. Ghi ngày, phiên bản nền, thay đổi, kết quả đã kiểm chứng, phần chưa thử, vướng mắc và bước tiếp theo. Giữ lịch sử từng mốc.
- Khi mã nguồn thay đổi, lưu bản nguồn tích lũy và phần thay đổi vào thư mục Google Drive riêng QuangNV_V1. Lưu kèm kết quả kiểm thử, bộ cài nếu có và SHA-256. Không công khai dữ liệu riêng.
- Đọc lại bản đã lưu để xác minh. Khi báo tiến độ, dẫn liên kết commit và nêu rõ phần còn thiếu nếu lưu chưa thành công. Không tạo bản trùng khi không có tiến triển.

Quy định này chỉ áp dụng cho việc lưu hồ sơ. Giữ nguyên phạm vi công việc, trạng thái tạm dừng và điều kiện phát hành hiện hành.

### Bắt buộc lưu mã nguồn cho 100% phiên bản · 13/12/2026

- Mỗi phiên bản, kể cả TEST, bản vá, biến thể cùng số, bản biên dịch thử và mốc đang dở, phải có định danh riêng và bản nguồn chỉnh sửa được trong kho riêng. Không ghi đè mốc cũ. Nếu dùng lại nguyên nguồn, ghi rõ mã tham chiếu bất biến đã xác minh cho từng bản và lưu riêng mọi dữ liệu, cấu hình thay đổi.
- Lưu đủ mã nguồn tích lũy, dữ liệu cần thiết, phiên bản nền, phụ thuộc, lệnh dựng và SHA-256. Gắn đúng bản nguồn với từng bộ cài. Chỉ có EXE, bản vá hoặc tài liệu là chưa đủ.
- Trước khi giao bản, đọc lại gói đã lưu, kiểm tra tính toàn vẹn và đối chiếu đúng phiên bản. Ghi riêng kết quả khôi phục, dựng lại và chạy thử. Nếu thiếu nguồn hoặc chưa xác minh bản lưu, ghi rõ vướng mắc và chưa giao bản đó.
- Rà soát các bản cũ theo từng định danh. Phân biệt nguồn gốc và nguồn phục dựng. Chỉ xác nhận đủ 100% khi đã đối chiếu đủ danh sách bản và nguồn tương ứng.

**Kiểm kê V1 ngày 13/12/2026.** Gói R33 khớp SHA-256 với bản lưu riêng. Đã khôi phục Git bundle vào thư mục sạch và kiểm tra toàn vẹn bằng git fsck. Cả 29 thẻ từ R11 đến R33-test1 đều chứa tệp mã nguồn. Có mốc phục dựng. Thẻ R17 đại diện cho biến thể Symbols Icons. Chưa xác minh toàn bộ biến thể, các bản trước R11 hoặc khả năng biên dịch lại từng bản từ nguồn.

## Mở chat mới

> MỞ V1 — https://github.com/quanglci/QuangNV-Word-Addin/blob/main/QUANGNV_V1_HANDOVER.md — Tiếp tục từ R47-setup1 cho bộ cài/gỡ Control Panel và từ R46-build1 cho chuẩn hóa. Đối chiếu kết quả Windows trước khi phát hành. Lưu nguồn và hồ sơ từng mốc.

## R35-test1 · 13/12/2026

Đã tải lại QuangNV_R35.bundle từ thư mục riêng QuangNV Word V1 1.0.8 R35 Offline TEST, kiểm tra SHA-256 và git fsck, khôi phục thẻ R35-test1 sạch, chạy lại học, dựng R34 và R35, xác minh 38 thành phần và kết quả mô phỏng không đổi. Xem AI35/BAN_GIAO_R35.md trong nguồn riêng. Đã lưu riêng cả bản chênh lệch, bộ cài và hướng dẫn. Cần dữ liệu R33 để học và EXE nền R32 để đóng gói. Chưa kiểm chứng dựng toàn bộ từ mã gốc.

Chỉ đổi dữ liệu Offline và phiên bản mẫu. VBA và 36 thành phần khác giống R34. Trong 20 nhóm mô phỏng không mất đáp án đúng. VSEC từ 1.591 lên 1.595/3.341, cảnh báo trên 96/2.890 câu đối chứng ở cả hai bản. Hai phép XQuAD cùng thêm một cảnh báo do chữ lặp trong câu gốc. Bộ mới 28 câu vẫn đúng 13/16 lỗi. Bảng 1.999.890 byte, còn 110 byte. Chưa ký, chưa thử trên Word Windows, không OTA.

R36 ưu tiên đánh giá độc lập, tên riêng, tiết kiệm dung lượng và thử Word 32/64 bit trên bản sao có bảng, màu, hoàn tác, đo tốc độ, kiểm tra in xen kẽ hướng giấy, Ribbon và chuẩn hóa. Giữ nguyên các chức năng khác.

## R35-dev1 · Mốc trung gian đã được R35-test1 thay thế · 13/12/2026

Đã lưu nguồn riêng kế thừa R34-test1. Lọc 179 quy tắc trùng gợi ý và 2 xung đột, bổ sung 413 trường hợp lặp ký tự. Tập chọn ngưỡng đạt 483/989 so với 477, không mất đáp án đúng. Tại mốc dev1 còn chờ đối chiếu bộ cài và bản lưu TEST. Chưa chạy Word.

## R34-test1 · Đối chiếu ngày 13/12/2026

Đã khôi phục Git riêng từ R33 và gói bổ sung R34, kiểm tra git fsck, tái tạo 2.810 dòng bổ sung và dựng lại bộ cài từ nền R32. SHA-256 trùng checkpoint riêng. Chỉ bảng Offline và phiên bản mẫu thay đổi so với R33. Giữ nguyên VBA và 36 thành phần khác. Chưa thử Word Windows, chưa ký, không OTA. R35 ưu tiên xử lý xung đột giữa tiếng đơn và cụm, kiểm tra báo nhầm trên câu mới. Không công khai ngữ liệu.

## Trạng thái R33

- R33-test1 kế thừa R32-test1. Đã dựng lại bộ cài thử với cùng mã SHA-256. Chưa ký số và chưa xác nhận chạy thực tế trong Word trên Windows. Chưa phát hành OTA.
- Phần Offline dùng quy tắc ngữ cảnh ngắn. Chỉ đánh dấu vị trí nghi lỗi, không tự thay chữ hoặc gọi API. Vàng dành cho lỗi có độ tin cậy cao, xanh nhạt dành cho trường hợp cần xem lại.
- Khôi phục bằng gói nguồn và hồ sơ kỹ thuật R33 trong kho riêng của dự án. Đối chiếu phiên bản và mã băm theo hồ sơ riêng trước khi sửa. Giữ nguyên bản gốc từng mốc.

## Kế hoạch gốc R34

1. Đánh giá trên văn bản mới thuộc nhiều lĩnh vực. Tách tập học, tập chọn ngưỡng và tập kiểm thử. Không viết quy tắc riêng theo từng bài mẫu.
2. Xét từ ở cả hai phía, ranh giới cụm và câu. Kiểm tra tên riêng, thuật ngữ và các câu đúng dễ bị báo nhầm. So sánh số lỗi bắt đúng, bỏ sót và báo nhầm với R33.
3. Kiểm tra tốc độ, định dạng, bảng và hoàn tác trong Word. Giữ nguyên Ribbon, in, chuẩn hóa, ký tự đặc biệt và các chức năng khác. Không thêm nút riêng hoặc mở HTML. Tách biệt V2 và dự án từ điển.
4. Sau mỗi mốc, cập nhật hồ sơ V1 và checkpoint trên GitHub, lưu mã nguồn, kiểm thử và bộ cài trong kho riêng. Ghi rõ phần chưa kiểm thử.

[Checkpoint V1 hiện tại](QUANGNV_V1_CHECKPOINT.json) · [Lịch sử sổ đến R14](https://github.com/quanglci/QuangNV-Word-Addin/blob/af37081ddf1a0f0b9c16555c7b434eb72f9e2fde/QUANGNV_V1_HANDOVER.md) · [Checkpoint lịch sử](https://github.com/quanglci/QuangNV-Word-Addin/blob/af37081ddf1a0f0b9c16555c7b434eb72f9e2fde/QUANGNV_V1_CHECKPOINT.json)


## Khôi phục trước R36 · 13/12/2026

Kiểm tra lại gói R35, dữ liệu R33, nền R32 và EXE R35 theo SHA-256. Git fsck đạt, 32 thẻ có tệp nguồn. Tái tạo delta R35 và đóng gói R34, R35 đúng bảng kê. So từng byte với bộ cài R35 lưu riêng trùng khớp. Chưa chứng minh đủ nguồn mọi biến thể hoặc biên dịch sạch. Chưa chạy Word.

## R36-dev1 · Đã chuyển sang R36-test1 · 13/12/2026

Bỏ 22 cặp có gợi ý và mức cảnh báo trùng với tiếng đầu, tiếng cuối nằm trong nhóm dừng. Thêm 16 dạng lặp ký tự. Bảng còn trống 411 byte. Kết quả 20 nhóm mô phỏng không đổi. Mốc này chờ kiểm tra bản lưu riêng và tên riêng. Chưa chạy Word.

## Kiểm kê ban đầu trước R11, xem kết quả mới ở R37 · 13/12/2026

Đã đọc danh sách tệp trong 30 thư mục riêng từ 1.0.2 đến 1.0.8 R10C. Có 70 gói ZIP gồm cả kết quả biên dịch và bản vá. 19 tên gói chứa FullSetup_Source_Handover, trong đó có R10, R10A, R10B, R10C. Đây là kiểm kê tên, chưa kiểm tra từng nội dung. Với 1.0.8 R1 mới thấy gói vá trong thư mục tương ứng. Chưa xác định được gói độc lập R2, R3 tại các thư mục đã rà. Cần đối chiếu lịch sử xem từng định danh đã được dựng hay chỉ là kế hoạch, kiểm tra từng nguồn và biến thể trước khi kết luận đủ.

Bản người dùng xác nhận đang thử trên Word ngày 13/12/2026 là R33. R36-test1 là mốc đã đóng gói, đang chờ nghiệm thu trên Word.
