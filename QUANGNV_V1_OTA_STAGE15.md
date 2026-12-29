# OTA V1 — Trạng thái Stage15 (28/12/2026)

- Đã đánh giá và xác nhận kết quả kiểm thử cài thử/hoàn nguyên có kiểm soát Stage14B. L37 vẫn là mốc đã nghiệm thu.
- Tiếp tục Stage15 TEST dành cho bước xác minh gói và giao tiếp bộ cài ở chế độ chỉ kiểm tra, chưa nghiệm thu OTA.
- Kênh V1 vẫn chưa kích hoạt; giữ nguyên EXE, PDF, link tải chính thức, V2, R47 và kênh OTA cũ.
- Hồ sơ và mã nguồn đầy đủ từng mốc được lưu riêng trên Google Drive của chủ dự án.

## Stage15B TEST (28/12/2026)

Đã kiểm tra kết quả lần thử Stage15 và sửa công cụ kiểm thử riêng để tiếp tục xác minh trên Windows. Chưa nghiệm thu hay kích hoạt OTA. L37 và các đường dẫn chính thức giữ nguyên; hồ sơ chi tiết và mã nguồn lưu riêng trên Drive của chủ dự án.

## Kết quả Stage15B và chuẩn bị Stage16 (28/12/2026)

Kiểm thử Windows Stage15B đạt: xác minh chữ ký và giao tiếp chỉ kiểm tra thành công; 71/71 mục toàn vẹn L37 trước/sau trùng khớp. Không cần lặp lại Stage15B. Chuẩn bị xác minh khóa ký cục bộ, chưa có gói OTA phát hành. Cài thử và hoàn nguyên toàn bộ bản nâng cấp thực tế, kiểm thử chức năng Word và chủ dự án duyệt EXE vẫn là điều kiện bắt buộc. Giữ kênh V1 chưa kích hoạt, L37 là bản nghiệm thu, không đổi đường dẫn chính thức, V2, R47 hoặc OTA cũ.

## Stage17 TEST tích hợp (28/12/2026)

Đã lưu Stage16 trên Drive riêng của dự án. Tiếp tục nối kiểm tra gói có xác thực và quy trình cập nhật/hoàn nguyên hai tệp OTA trên bản sao L37 cô lập. Kiểm thử offline gồm cập nhật và hoàn nguyên, thu hồi giữa chừng, từ chối gói sai; đã biên dịch Windows TEST, chờ kết quả chạy thực tế. Không coi đây là triển khai OTA chính thức: L37 giữ nguyên, kênh V1 chưa mở, không thay EXE/PDF/link tải chính thức, V2, R47 hoặc OTA cũ. Hồ sơ và toàn bộ nguồn riêng trên Drive.

## Kết quả kiểm thử Windows Stage17 (28/12/2026)

Đã đối chiếu kết quả: 71/71 mục L37 trước/sau giống nhau; xác thực, cập nhật hai tệp OTA trên bản sao, hoàn nguyên và thu hồi giữa chừng đều đạt. Chốt giai đoạn TEST tích hợp, không lặp lại các bài đã đạt. Chưa phát hành chính thức: cần xác nhận khả năng ký và nghiệm thu gói nâng cấp cụ thể với hồi quy toàn bộ chức năng liên quan. Kênh V1 vẫn giữ tắt, không thay các bản công khai hoặc OTA cũ. Hồ sơ chi tiết được lưu trên Drive riêng.

## Stage18 TEST nội bộ (28/12/2026)

Đã xác nhận khóa ký hiện hành phù hợp từ kết quả kiểm tra cục bộ của chủ dự án; không đổi khóa. Chuẩn bị cài thử có xác nhận bằng chữ ký riêng cho TEST, giới hạn phạm vi hai tệp OTA, kiểm tra 71 mục trước/trong/sau và hồi quy Word. Chưa phát hành; chưa chuyển sang cài đặt tự động toàn bộ phiên bản. Giữ L37 chính thức, kênh V1 chưa kích hoạt và các đường dẫn công khai không đổi. Hồ sơ riêng trên Drive.

## Stage18 Windows đạt và Stage19 lõi TEST (28/12/2026)

Đã đối chiếu kiểm thử thực tế Stage18: xác minh chữ ký TEST của chủ dự án, cài thử có giới hạn và hoàn nguyên thành công, 71/71 mục trước/trong/sau đạt, giao diện nhận đúng 1.0.9 R46 L37. Không lặp lại bài đã đạt. Stage19 phát triển lõi cập nhật nhiều tệp có xác thực và hoàn nguyên, kiểm thử trên bản sao đạt, đã biên dịch kiểm thử Windows; chưa nối vào luồng phát hành chính thức, chưa nghiệm thu OTA tự động hay hồi quy mọi chức năng Word. Mã nguồn L37 giữ nguyên; nguồn và bằng chứng chi tiết lưu riêng trên Drive. Kênh V1 chưa mở; không đổi EXE/PDF/link chính thức, V2, R47 hoặc OTA cũ.

## Stage20 TEST tích hợp Trung tâm cập nhật (28/12/2026)

Đã khôi phục và đối chiếu SHA-256 đủ bốn gói nguồn Stage15/P1/P2/P3, giữ nguyên L37. Trung tâm cập nhật ứng viên nối luồng xác thực/tải với lõi cập nhật dữ liệu Stage19, thử cập nhật và hoàn nguyên trên bản sao cô lập, không ghi vào cài đặt đang dùng. 8 ca tích hợp mới đạt, kiểm tra hồi quy phần giao tiếp đã sửa đạt, Go vet Linux/Windows x86 và biên dịch Windows x86 nội bộ đạt. Mã nguồn đầy đủ của ứng viên và bằng chứng lưu riêng trên Drive của chủ dự án, SHA-256 đã đối chiếu. Chưa chạy UI native, chưa tích hợp cài đặt thực tế, chưa có gói phát hành ký chính thức hoặc hồi quy đầy đủ Word. Tiếp theo hoàn thiện điều phối và khôi phục an toàn trên Windows, nhận diện bản cài và chuỗi phiên bản, rồi nghiệm thu một gói nâng cấp cụ thể. Giữ HOLD; V1 feed tắt, EXE/PDF/link chính thức, V2, R47 và OTA cũ không đổi. Không lưu GPT Library.

## Stage21 TEST – chuỗi phiên bản và phục hồi (28/12/2026)

Tiếp tục Stage20, đã nối xác thực nhật ký theo từng phiên bản với chuỗi inventory ký số; nhận diện trạng thái và khóa cập nhật khi có lỗi, hỗ trợ thử gói của phiên bản kế tiếp trên bản sao. 11 ca mới và thử tiến trình Linux thoát thật giữa bản thứ hai, phục hồi về bản thứ nhất đều đạt; kiểm tra hồi quy các bề mặt mã thay đổi và biên dịch Windows x86 đạt. Windows adapter có kiểm tra sở hữu cài đặt, đường dẫn và guard tiến trình/khóa; chưa chạy native, chưa ghi vào bản cài thật. Mã nguồn đầy đủ mới và bằng chứng lưu Drive riêng, SHA-256 đối chiếu. Tiếp theo bootstrap xác thực, cơ chế bảo vệ khi Word khởi động và native worker/gói nâng cấp cụ thể, hồi quy Word và nghiệm thu của chủ dự án. L37 vẫn chính thức; giữ HOLD, V1 feed tắt, EXE/PDF/link chính thức, V2/R47/legacy OTA nguyên vẹn. Không GPT Library.

## Stage22 TEST – nhận diện bootstrap và chuẩn bị kiểm thử Windows (28/12/2026)

Đã bổ sung xác thực nhận diện Trung tâm cập nhật qua chứng thực ký số và chuẩn bị bộ TEST offline, chỉ thay đổi hai tệp nguồn ở mức chú thích, kiểm tra nguyên trạng và tự hoàn nguyên. Kiểm thử tự động mới và biên dịch Windows x86 đạt theo nhật ký; lượt hồi quy bổ sung chưa chạy được do SDK không còn trong môi trường hiện tại. Chưa chạy TEST Stage22 trên Windows thật, chưa triển khai bootstrap chính thức, chưa nghiệm thu hồi quy Word. Mã nguồn và bộ TEST lưu riêng Drive chủ dự án; chữ ký TEST do chủ dự án xác nhận cục bộ bằng khóa hiện tại. Giữ HOLD, L37 và đường dẫn chính thức không đổi; V1 feed tắt, V2/R47/OTA cũ giữ nguyên. Không phát hành hoặc kích hoạt OTA khi chưa được chủ dự án chấp thuận. Không GPT Library.

## Stage22 Windows thật đạt – 28/12/2026

Đã tiếp nhận và đối chiếu nhật ký do chủ dự án gửi. Chữ ký TEST xác thực thành công; cả ba lượt trước, trong và sau phục hồi đều 71/71 PASS, 0 FAIL (213/213), danh sách kiểm tra và dấu vân tay biên nhận đồng nhất; kết quả STAGE22_TEST_COMMITTED_AND_RESTORED. Chốt bài thử giao dịch nhiều tệp nguồn phạm vi hẹp trên Windows thật, không yêu cầu chạy lại. Bằng chứng lưu Drive riêng, SHA-256 đối chiếu. Chưa nghiệm thu OTA runtime, bootstrap triển khai hoặc chức năng Word. Stage23 tiếp tục chuẩn bị cơ chế khởi tạo xác thực, điều phối khôi phục và kiểm tra hồi quy; còn thiếu SDK trong môi trường hiện tại. Giữ HOLD, không thay kênh V1, EXE/PDF/link công khai, V2/R47/OTA cũ. Không phát hành khi chưa được chủ dự án chấp thuận.

## Stage23 TEST – hoàn thiện lõi điều phối và hồi quy (28/12/2026)

Khôi phục SDK chính thức có kiểm SHA và 55 tệp nền L37 exact trên bản sao. Bổ sung xác minh nhật ký Stage22 đã tự phục hồi, giao dịch bootstrap có xác thực và hoàn nguyên, cùng lõi điều phối cập nhật ký số với kiểm tra ủy quyền trước commit. 43 ca con mới và thử ứng viên Center đã biên dịch trên bản sao đạt, hồi quy 28 ca con và ca tiến trình thoát thật đạt; vet Linux/Windows và cross-build Windows x86 đạt. Bộ TEST native mới và toàn bộ nguồn phần mới lưu Drive riêng, SHA-256 xác minh. Chưa chạy native Stage23, chưa nối worker vào đường ghi thực tế của UI, chưa hoàn thiện gate đồng bộ Word/launcher hay hồi quy chức năng Word. Chỉ kiểm tra native mới một lượt; không lặp Stage18/22. Giữ RELEASE HOLD, V1 feed disabled, L37, link EXE/PDF, V2/R47/legacy OTA nguyên vẹn. Không phát hành khi chưa được chủ dự án chấp thuận; không GPT Library.

## Stage23 Windows thật đạt – 28/12/2026

Đã đối chiếu nhật ký chủ dự án: 5/5 nhóm, 43/43 ca con (20 bootstrap, 15 lịch sử Stage22, 8 worker), hai nhóm độc lập gồm thử ứng viên đã biên dịch và kiểm tra đọc-only L37; 0 FAIL/SKIP. Kết quả STAGE23_NATIVE_TEST_PASS; READ_ONLY_LIVE_INSTALL, thời lượng cộng các nhóm 289,25 giây. Nhật ký Stage22 đã phục hồi, L37 READY, các giao dịch mới chỉ trên bản sao. Bằng chứng riêng Drive đã xác minh SHA-256. Không yêu cầu chạy lại Stage18/22/23. Lần sau hiển thị tiến trình trực tiếp đồng thời lưu log. Chưa nghiệm thu deploy bootstrap/worker thực tế, gate khởi động Word và hồi quy chức năng. Giữ HOLD, không thay L37, feed, link công khai, V2/R47/legacy; không phát hành khi chưa được duyệt.

## Kiểm tra điều kiện phát hành V1 – 28/12/2026

Mục tiêu chuyển sang OTA chính thức đã được ghi nhận. Kiểm tra thực tế: V1 feed vẫn tắt, chưa có URL, SHA-256 và chữ ký của gói phát hành; ứng viên hiện tại vẫn là TEST chỉ kiểm tra trên bản sao. Không mở kênh khi chưa có ứng viên cài đặt đã xác minh, kiểm thử đường cập nhật thực tế và hồi quy chức năng Word. Giữ L37 và các đường dẫn chính thức, V2/R47/legacy nguyên vẹn; tiếp tục Stage24 trước khi phát hành.

## Stage24 – nền 1.1.0 (28/12/2026) – INTERNAL TEST

Chủ dự án chốt mục tiêu bộ cài đầy đủ 1.1.0 cho máy mới và máy đang dùng L37, nhận các bản vá OTA tiếp theo. Đã bổ sung định danh nền có chữ ký, chọn đường cập nhật theo phiên bản đã xác minh, điều phối nâng nền trên bản sao, bảo vệ hoàn nguyên và chống hạ phiên bản. Biên dịch Center Windows x86; 9 ca nền, 8 ca điều phối, 2 ca sử dụng tệp Center đã biên dịch cùng chuỗi vá giả lập 1.1.1/1.1.2 đều đạt; nhóm định tuyến và hồi quy đích cũng đạt. Không thử trên cài đặt Windows thật ở Stage24, không ký gói sản xuất, không phát hành EXE. Tiếp tục hoàn thiện bộ cài native, phiên bản hiển thị và nghiệm thu cài mới/nâng cấp/OTA thực tế; ứng viên còn release hold. Giữ nguyên L37, feed V1 disabled, link tải chính thức, V2/R47 và OTA cũ. Không thay khóa, không lưu GPT Library.

## Stage25 – 1.1.0, đóng gói native (28/12/2026) – INTERNAL TEST / HOLD

Đã mở rộng nền đã ký để đồng bộ metadata Ribbon và giao dịch hoàn nguyên, chỉ đổi thuộc tính phiên bản của mẫu Word, 49 thành phần ZIP khác không đổi. Mã adapter native cho cài mới/nâng nền, đồng bộ Control Panel và worker OTA đã nối vào source với release hold chặn mọi thao tác thật. Windows x86 package review một tệp chứa chính xác bộ cài L37, Center mới và mẫu Word 1.1.0; chưa có chữ ký sản xuất, không thể cài đặt khi HOLD. Kiểm thử Stage25 trên bản sao: 10/10 giao dịch metadata, 6/6 mô hình hiển thị, 5/5 gói thực tế, nhóm xác minh version và hồi quy đích đạt. Hai đường fresh/existing thử lần lượt nhận 1.1.1 và 1.1.2 bằng gói dữ liệu có property đúng, chữ ký test; không chạy PE/Word/registry thật. Còn điều kiện vị trí cài tùy chỉnh, gate Word/handoff, giao diện full installer, tương thích launcher, gỡ/cài lại và nghiệm thu native thực tế. Không đưa bản TEST lên link công khai, không bật feed; V1 latest, V2/R47/legacy OTA và link chính thức nguyên vẹn. Không yêu cầu khóa riêng; không GPT Library.

## Stage26 – 1.1.0, vị trí cài tùy chọn và thử lại (28/12/2026) – TEST / HOLD

Đã bổ sung xác minh bố cục L37 tùy chọn và đường dẫn thực, journal binding theo vị trí + token sở hữu; kiểm tra đủ chín liên kết. Đã thêm lưu lịch sử hoàn nguyên để thử lại dưới guard và gói được xác minh; không xóa nhật ký. Supervisor lock dùng chung, chuẩn bị chế độ notify không tự cài đặt. Linux fixture 9/9 ca layout, 5/5 ca thử lại, kiểm tra descriptor và hồi quy đích đạt; ứng viên Center Windows x86 và gói review một tệp đã biên dịch, HOLD vẫn khóa. Bộ kiểm thử native Stage26 mới chỉ trên bản sao, nhật ký hiện trực tiếp; chờ một lượt kiểm thử Windows về junction NTFS và retry. Chưa có chữ ký sản xuất hay nghiệm thu cài đặt/OTA thực tế, còn gate Word/handoff, hoàn thiện wizard và quy trình bảo trì dài hạn (giới hạn chain, protected slot, gỡ/cài lại). V1 latest disabled, link chính thức và V2/R47/legacy nguyên vẹn. Không GPT Library, không yêu cầu khóa riêng.

## Stage26 native PASS – 29/12/2026

Đã nhận nhật ký kiểm thử Windows thật của chủ dự án, marker RESULT=STAGE26_NATIVE_TEST_PASS; FIXTURES_ONLY. Ba nhóm đạt, 14/14 ca con (9 layout, 5 retry), descriptor PASS, 0 FAIL, tổng thời lượng 50,25 giây. Nhật ký gốc đã lưu riêng trên Drive, kiểm SHA-256 và quyền truy cập. Không yêu cầu chạy lại Stage26. Kết quả chỉ chứng minh giao dịch trên fixture, chưa nghiệm thu bộ cài thật.

## Stage27 – retry nâng nền 1.1.0 – 29/12/2026 – INTERNAL TEST / HOLD

Tiếp nối Stage26, bổ sung khả năng thử lại bootstrap L37 → 1.1.0 đã hoàn nguyên, lưu nguyên journal xác minh vào archive liên tiếp (tối đa 8), giữ guard và kiểm tra signature/binding/backup/marker/pending; không xóa lịch sử, không dùng archive làm đích ghi hay phiên bản. 7/7 ca mới và 5/5 ca hồi quy gói vừa biên dịch đạt trên Linux fixture, vet và Windows x86 build đạt; không chạy lại native suite đã đạt. Chưa ký/cài thật, HOLD vẫn bật. Mã nguồn P11 và hồ sơ lưu riêng Drive; giữ nguyên L37, V1 feed disabled, link tải chính thức, V2/R47/legacy OTA và khóa OTA. Còn wizard/handoff Word, gỡ/cài lại, recovery preparation, bảo trì chain (16 patch, protected slot), nghiệm thu native cài mới/nâng cấp và OTA ký thật. Không GPT Library; không yêu cầu private key.

## Stage28 – phục hồi cài đặt/OTA gián đoạn – 29/12/2026 – INTERNAL TEST / HOLD

Bổ sung bảo toàn phần chuẩn bị .preparing chưa công bố journal vào archive có giới hạn, chỉ khi xác minh lại inventory/receipt cũ, không có live pending và guard đạt. Không xóa, không sử dụng archive làm nguồn quyền/chữ ký/đường dẫn ghi. Lần chạy lại bộ cài có thể phục hồi bootstrap chưa commit bằng signed journal, không rollback nền đã commit; Center thêm nút Phục hồi có xác nhận đối với patch PREPARING/RECOVERY_REQUIRED trên nền 1.1.0+; TEST vẫn HOLD, chưa thao tác live. 8/8 ca mới installer, 5/5 ca mới patch và 5/5 ca hồi quy gói thực tế biên dịch mới PASS trên Linux fixture, vet Linux/Windows x86 và build held bundle PASS; không chạy lại native suite đạt. P12 đủ source và handover lưu Drive riêng, kiểm SHA. Còn chốt wizard/handoff Word, gỡ/cài lại, phương án bảo trì chuỗi/protected slots, ký ở máy chủ sở hữu và nghiệm thu native thực tế, rồi phát hành khi được duyệt. Giữ L37 chính thức, V1 feed disabled, V2/R47/legacy, khóa OTA và link tải. Không GPT Library.

## Stage29 – thông báo cập nhật không gián đoạn – 29/12/2026 – TEST / HOLD

Chủ dự án yêu cầu bảng báo cập nhật tắt được, không ảnh hưởng việc đang làm. --notify dùng popup Win32 nhỏ góc dưới phải, NOACTIVATE/TOOLWINDOW, không modal/không tự mở Center, không tự tải/cài. X/Để sau đóng, tự ẩn 20 giây, Xem cập nhật mới mở Center và xác minh lại; chống đồng thời và lặp cùng version/ngày. Tôn trọng AutoCheck hiện có (mặc định tắt, không sửa VBA hay tự bật), dùng AutoExec lúc mở Word một lần/ngày. Chỉ gói V1 schema3 đã xác minh chữ ký, phiên bản mới, nền 1.1.0+ READY, không HOLD; lỗi mạng/chữ ký/opt-out im lặng. Static audit launcher exact xác nhận tham số --notify/--check được chuyển đến Center sau SHA check. 17/17 policy, 6/6 hành động, 5/5 hồi quy gói biên dịch mới PASS trên Linux; Windows x86 compile và vet PASS. Bộ xem thử/kịch bản native 4 ca không cài, không mạng đã đóng gói TEST, chưa chạy Windows. P13 source và kit riêng Drive đã kiểm SHA; chưa nghiệm thu bộ cài thật, còn gỡ/cài lại, wizard/handoff, bảo trì chuỗi, ký owner-local và nghiệm thu Windows. Giữ chính thức L37, link, V2/R47/legacy feed, V1 disabled, khóa hiện tại; không GPT Library.


## Stage29 native – kết quả 29/12/2026 (chưa đạt hoàn toàn)

Nhận log Windows thật: 3/4 ca đạt (close, later, open-request); timer FAIL sau 4,61 giây vì trả về noticeOpen=2. Không xác định được nguyên nhân thao tác, không coi timer đã đạt. Log gốc lưu riêng Drive, đối chiếu SHA và quyền.

## Stage30 – chống nhấn nhầm, xác minh tự ẩn – 29/12/2026 – TEST / HOLD

Chỉ thay nhóm notification Go: đòi nhấn/nhả cùng nút, hủy khi rê ra ngoài/leave/cancel, bỏ mouse-up đơn lẻ, bảo vệ 500ms đầu nút Xem cập nhật, timer tính từ lúc hiển thị và trả noticeTimeout riêng (20 giây); giữ NOACTIVATE, không tự tải/cài. 16/16 ca gesture mới + 5/5 hồi quy bộ gói binary mới PASS Linux fixture; vet và compile Windows x86/held setup PASS. Một kit native timer riêng inject orphan mouse-up, chờ tự ẩn; chưa có log Windows Stage30, không yêu cầu chạy lại 3 ca Stage29 đã đạt. P14 (166 tệp) và kit lưu riêng Drive, ZIP + SHA + quyền xác minh. Không sửa VBA/L37, link hoặc khóa; V1 feed disabled, V2/R47/legacy nguyên vẹn. Còn native timer, wizard/handoff, gỡ/cài lại, bảo trì chain, ký owner-local và nghiệm thu cài mới/nâng L37/OTA thật. Không GPT Library, chưa phát hành EXE chính thức hoặc bật feed.


## Stage30 native PASS – 29/12/2026

Nhật ký Windows thật xác nhận POPUP_SHOWN_NO_ACTIVATE, orphan mouse-up không mở Center, ACTION=3 noticeTimeout, ELAPSED=20.0424606s; TestStage30NativeNoticeTimer PASS. Chủ dự án xác nhận ổn. Log gốc lưu riêng Drive và kiểm SHA; không chạy lại ca timer đã đạt. Chưa phải nghiệm thu cài đặt/OTA toàn bộ.

## Stage31 – nhận diện tên phần mềm trên thông báo – 29/12/2026 – TEST/HOLD

Theo yêu cầu chủ dự án, thêm QuangNV Word Add-in ở đầu nội dung popup, giữ title Thông báo cập nhật, 440x174 và các nút/hit region, timer/no-activate/gesture/policy không đổi. Chỉ sửa drawNotice, rút gọn lời nhắc cho vừa giao diện. 5/5 hồi quy bộ gói exact binary mới trên Linux fixture, vet và Windows x86 compile PASS; chưa quan sát render native Stage31, preview TEST tùy chọn, không yêu cầu chạy lại Stage30. P15 đầy đủ source/recipe và preview đã lưu Drive riêng, ZIP/SHA/permission khớp. HOLD vẫn true, anchor chưa ký; còn gỡ/cài lại, wizard/handoff Word, bảo trì chuỗi, ký owner-local, nghiệm thu native cài mới/nâng L37/OTA thật. Link chính thức, V2/R47/legacy feed, V1 disabled và khóa OTA giữ nguyên; không GPT Library, không phát hành chính thức.


## Stage32 – thiết kế nháp (không dùng) – 29/12/2026

Theo yêu cầu cân bố cục, thử màu bộ cài dải navy, logo resource và chữ giữa, 440x174, cơ chế giữ nguyên. 5/5 bundle exact PASS, nhưng chủ dự án chưa thích minh họa nên không chọn; P16 full source nháp lưu Drive riêng và SHA khớp, không cung cấp kit nháp.

## Stage33 – thông báo nền trắng, cân giữa – 29/12/2026 – TEST/HOLD

Bỏ dải tối; logo gốc ở giữa, tên sản phẩm, trạng thái, phiên bản trên nền xanh nhạt, lời nhắc và hai nút bằng nhau. 440x216 để đủ khoảng trắng; title cũ, hit regions dùng chung hằng giữa paint/hit test; đồng bộ tọa độ test cũ nhưng không chạy lại các ca đã đạt. 14/14 kiểm tra vùng bấm mới + 5/5 hồi quy gói exact mới trên Linux = 19/19 PASS; vet/Windows x86 compile PASS. Ảnh mô phỏng riêng, chưa render native Stage33; kit xem thử tùy chọn không cài/không mạng. P17 và kit lưu riêng Drive, ZIP/SHA/permission khớp. Timer 20s/noactivate/gesture, consent, policy, khóa OTA, Word, V2/R47/legacy/link giữ nguyên; HOLD true, V1 latest disabled. Còn nghiệm thu bộ cài/OTA thật, wizard/handoff, gỡ/cài lại, bảo trì chuỗi và ký owner-local. Không GPT Library, chưa phát hành.


## Stage34 – phong cách trắng xanh theo ảnh bộ cài – 29/12/2026 – TEST/HOLD

Chủ dự án cung cấp ảnh bộ cài và yêu cầu đúng phong cách trắng xanh. Sidebar navy logo gốc QuangNV Word Add-in, phần phải pale canvas, 2 hàng phiên bản hiện có/bản mới, nút xanh lá và trắng, hai nút cân nhau; 508x216 để đủ chỗ, title Thông báo cập nhật, không modal. Chỉ đổi paint, kích thước/vùng bấm và tọa độ test; 14/14 ca vùng bấm mới + 5/5 hồi quy binary mới = 19/19 PASS, vet và Windows x86 compile PASS. Preview mô phỏng, chưa có render Windows thật Stage34; kit xem thử tùy chọn, không yêu cầu lặp Stage30. Full source P18 và kit Drive riêng ZIP/SHA/permission khớp. Timer 20s, noactivate, gesture, consent, signed policy, Word/installer, giữ V2/R47/legacy/link/khóa; HOLD true, V1 disabled. Còn nghiệm thu bộ cài/OTA thật, wizard/handoff, gỡ/cài lại, bảo trì chuỗi, ký owner-local. Không GPT Library, chưa phát hành.


## Stage35 – bỏ logo, thu nhỏ bảng – 29/12/2026 – TEST/HOLD

Chủ dự án xác nhận bố cục trắng xanh Stage34 ổn trên Windows qua ảnh, muốn bỏ logo và nhỏ hơn. Bỏ vẽ logo trong popup, giữ tên chữ QuangNV Word Add-in căn giữa cột navy. Scale 0.88, 447x190 tại 96 DPI (-12% mỗi chiều), giới hạn work area; tọa độ gốc/transform hit, title, timer 20s, noactivate, gesture/consent/policy giữ nguyên. 9/9 ca sizing + 15 assertion center hit các DPI + 5/5 hồi quy exact binary PASS; vet/cross-compile Windows x86 PASS. Preview TEST tùy chọn, chưa xem render Stage35 thực tế Windows. P19 full source và kit lưu Drive riêng, ZIP/SHA/permission khớp. Word/installer, V2/R47/legacy/link/key không đổi, HOLD true, V1 latest disabled; không GPT Library, chưa phát hành. Còn nghiệm thu bộ cài và OTA thật, wizard/handoff, gỡ/cài lại, bảo trì chuỗi, ký owner-local.


## Stage36 – bỏ khung chữ nhật phiên bản – 29/12/2026 – TEST/HOLD

Theo ảnh Windows Stage35 của chủ dự án, bỏ nền/viền chữ nhật và đường phân cách giữa 2 hàng phiên bản. Chỉ drawNotice đổi, giữ kích thước 447x190 tại 96 DPI, chữ/màu/vị trí/nút, timer 20s/noactivate/gesture/consent/policy. 5/5 hồi quy exact bundle binary PASS, vet/cross-compile Windows x86 PASS; preview mô phỏng, native Stage36 chưa xem. P20 đầy đủ source/kit Drive riêng ZIP/SHA/permission khớp, không lặp test đã đạt. HOLD true, Word/installer, V2/R47/legacy/link/key không đổi, V1 latest disabled. Còn nghiệm thu bộ cài OTA thật, wizard/handoff, gỡ/cài lại, bảo trì chuỗi, ký owner-local. Không GPT Library, chưa phát hành.


## Stage37 – bỏ dòng nhắc dưới phiên bản – 29/12/2026 – TEST/HOLD

Chủ dự án xác nhận Stage36 chạy OK, yêu cầu bỏ chữ Bạn có thể tiếp tục làm việc. Chỉ xóa một dòng paint, không đổi bố cục/kích thước/nút, timer 20s/noactivate/gesture/consent/policy. 5/5 hồi quy exact binary PASS, vet và Windows x86 compile PASS; native Stage37 chưa chạy, preview tùy chọn. P21 đầy đủ source/kit Drive riêng ZIP/SHA/quyền khớp. Word/installer, V2/R47/legacy/link/key giữ nguyên, HOLD true, V1 disabled; không GPT Library, chưa phát hành. Còn nghiệm thu bộ cài và OTA thật, wizard/handoff, gỡ/cài lại, bảo trì chuỗi, ký owner-local.


## Stage38 – thu gọn chiều cao 30%, chiều ngang 20% – 29/12/2026 – TEST/HOLD

Chủ dự án xác nhận Stage37 OK trên Windows. Thu canvas 508x216 -> 406x151, 96 DPI 447x190 -> 357x132, giữ cỡ chữ danh định/scale 0.88, nội dung và phong cách trắng xanh; căn lại các hàng, nút và hit rectangles. 23/23 ca kích thước/bố cục + 15 assertion DPI + 5/5 exact bundle binary PASS; vet/cross-compile Windows x86 PASS. Preview mô phỏng và kit riêng, chưa xem Stage38 native. P22 full source và kit Drive riêng, ZIP/SHA/permission khớp. Không đổi timer 20s/noactivate/gesture/consent/policy, Word/installer/V2/R47/legacy/link/key. HOLD true, V1 feed disabled; không GPT Library, chưa phát hành. Còn nghiệm thu bộ cài và OTA thật, wizard/handoff, gỡ/cài lại, bảo trì chuỗi, ký owner-local.


## Stage39 – đổi nhãn phiên bản hiện tại – 29/12/2026 – TEST/HOLD

Theo yêu cầu chủ dự án, đổi đúng một dòng từ Phiên bản hiện có: thành Phiên bản hiện tại:. Giữ bố cục và cỡ chữ Stage38, timer/noactivate/gesture/consent/policy, Word/installer/V2/R47/legacy/link/key. 5/5 hồi quy exact binary PASS, vet/cross-compile x86 PASS, không lặp native test đã đạt; preview mô phỏng, native Stage39 chưa kiểm tra. P23 full source và kit Drive riêng ZIP/SHA/quyền khớp. HOLD true, V1 disabled; chưa phát hành, không GPT Library. Còn nghiệm thu bộ cài/OTA thật, wizard/handoff, gỡ/cài lại, bảo trì chuỗi, ký owner-local.


## Chốt giao diện Stage39 – bàn giao chuyển chat 29/12/2026

Chủ dự án phản hồi “ok rồi” và yêu cầu lưu hồ sơ, chuyển chat. Chốt giao diện thông báo P23; không mở lại các vòng chỉnh thẩm mỹ khi không có yêu cầu/lỗi mới. Đây là xác nhận giao diện của chủ dự án, không thay thế nghiệm thu cài đặt/OTA Windows thật; chưa có log native Stage39 riêng. Không có sửa mã mới; P23 giữ nguyên và đã kiểm SHA/size owner-only. Mốc kế tiếp Stage40: ưu tiên kiểm soát gỡ/cài lại sau OTA, wizard/handoff và bảo trì chuỗi có giới hạn; chuẩn bị ứng viên ký owner-local và gom một lượt nghiệm thu Windows cài mới/nâng cấp, vá ký thật, rollback và hồi quy Word. Không lặp các bài test đã đạt, không thay L37 chính thức/V2/R47/legacy/link/key; HOLD true, feed V1 disabled. Chỉ phát hành chính thức khi đủ nghiệm thu và được chủ dự án chấp thuận. Không GPT Library.


## Stage40 – bảo toàn nhật ký sau gỡ/cài lại – 29/12/2026 – INTERNAL TEST/HOLD

Đã khôi phục P23 trực tiếp từ Drive và kiểm ZIP/SHA, exact L37 pinned và Go 1.25.5. Audit bộ gỡ L37 cho thấy các nhật ký mới nằm ngoài danh sách xóa; Stage40 thêm luồng bảo toàn lịch sử khi cài lại sau khi đã gỡ hoàn toàn V1. Chỉ khi không còn Word/QuangNV chạy, nắm lock, không còn ARP/COM V1 trong hai registry view/hive, không còn root/admin/template/legacy backup/layout, và người dùng đồng ý, mới chuyển nhật ký V1 có tên/cấu trúc giới hạn vào thư mục lưu trữ riêng, không xóa, không tái sử dụng làm quyền/receipt; trạng thái thiếu/không rõ, link/hardlink, shared root và dữ liệu lạ bị chặn. 17/17 ca mới Linux (gồm cài lại sau patch ký TEST và nhận patch lần nữa), 5/5 exact bundle mới PASS; Go vet Linux/Windows x86 + setup tag và cross-build Windows x86 PASS. Sửa lỗi tên preview cũ ở bước hash cuối recipe; đã xác minh độc lập hai binary. Chưa chạy native uninstall/registry/Word thật, chưa xử lý shared root hoặc giữ dữ liệu cá nhân trong layout, chưa hoàn thiện wizard/Word handoff/baseline rotation. P24 đầy đủ source (187 tệp), log và gói review held riêng đã lưu Drive owner-only, SHA/size đối chiếu. Stage39 UI, nguồn Word L37, V2/R47/legacy, khóa OTA và link chính thức không đổi; feed V1 disabled, HOLD true, anchor unsigned. Không GPT Library; không phát hành. Tiếp tục wizard/gate Word, bảo trì chain và một lượt nghiệm thu Windows cần thiết trước khi xin duyệt phát hành.


## Stage41 – trình cài, giám sát Word, phục hồi hiển thị và tiền kiểm bảo trì – 29/12/2026 – INTERNAL TEST/HOLD

Tiếp P24, bổ sung wizard Win32 1.1.0 với điều khoản L37 1.3 nguyên văn, consent rõ, tiến độ theo milestone đã xác minh, không 100% trước khi file/version/ARP đạt; held preview không cài. Máy mới vẫn dùng wizard L37 exact trung gian để cài nền/chọn đường dẫn; còn tích hợp wrapper thống nhất và animation mượt. Thêm process observer 150ms có latch khi phát hiện Word/QuangNV mở lại, guard ngay trước bootstrap replace/remove, chặn Center mới khi supervisor đang giữ lock; không kill hoặc sửa Office/VBA, không bảo đảm chặn tuyệt đối Word launch. Sửa đồng bộ Control Panel sau RESTORED, guard từng ghi và readback; CHAIN_LIMIT báo bảo trì, không tải. Bổ sung preflight full maintenance đọc-only miền chữ ký riêng, 55 slot và exact source/receipts, không apply/rebase hay nới protected slot/limit. 29/29 ca mới và 5/5 exact rebuilt bundle PASS Linux fixture; vet Linux/Windows x86/setup tag và cross-build Windows x86 PASS. Không lặp native suite đã đạt; chưa render wizard Windows hay nghiệm thu live. P25 full source 204 tệp, logs, acceptance plan và held review lưu riêng Drive, SHA/size/owner-only đối chiếu. Giữ Stage39 notification/Word payload/V2/R47/legacy/key/link, HOLD true, anchor unsigned, V1 disabled; không GPT Library. Tiếp wizard thống nhất, gate Word co-operating, gỡ/cài lại và signed maintenance rebase; chỉ ký owner-local và phát hành sau nghiệm thu/chấp thuận.


## Stage42 – tiến độ bộ cài và chặn cài mới khi còn dấu vết V1 – 29/12/2026 – INTERNAL TEST/HOLD

Tiếp P25. Wizard Win32 1.1.0 tăng từng 1% bằng timer 25ms, không vượt milestone xác minh; 100% chỉ sau thành công thực, hiển thị trước màn hoàn tất; lỗi không giả thành công, fallback nếu timer lỗi. Fresh path kiểm tra cả ARP và COM V1 trong HKCU/HKLM và hai views trước chuẩn bị/lần cuối trước chạy L37, không xóa registry; existing upgrade unchanged. 10/10 ca mới PASS (motion 5, structural/HOLD/tamper 4, gate thứ tự tĩnh 1); vet Linux/Windows x86/setup tag và hai cross-build x86 PASS. Fixture 55 asset không còn trong runtime, không lặp native hoặc tuyên bố fresh/live PASS. P26 full source 213 tệp, private Drive xác minh SHA256 76341e2c184a5691924c549493a94d6b2807a7acd903b749ca083dbb8446e2d2 và size 67055759, owner-only. Scope audit 4 mục cũ đổi (2 source + 2 generated); các mục cũ khác nguyên vẹn. Stage39 notification/Word payload/V2/R47/legacy/key/link giữ nguyên. HOLD true; anchor unsigned; hai feed giữ blob cũ, V1 disabled. Chưa nghiệm thu native, wizard L37 trung gian, signed maintenance rebase, shared parent/reinstall và projection repair còn phải xử lý. Chỉ phát hành sau Windows acceptance và chủ dự án chấp thuận riêng. Không GPT Library.


## Stage43 – phục hồi hiển thị, bảo toàn nhật ký, full maintenance review – 29/12/2026 – INTERNAL TEST/HOLD

Tiếp P26, P27. Center phát hiện owned DisplayVersion lệch ở READY/RESTORED/CHAIN_LIMIT trước feed, cho Phục hồi metadata-only dưới supervisor/Word gate, kiểm chain và tất cả registry views trước/sau; không tải, rollback, hay sửa Word payload. Thiếu/malformed value hoặc ownership sai chặn; HOLD không ghi. Sửa luồng archive journal khi gỡ/cài lại: mọi legacy backup prefix chặn move, không xóa dữ liệu/unknown shared parent. Full maintenance ZIP preflight xác minh canonical signed plan miền riêng, đủ 55 slot + plan/signature, SHA/size, DOTM target version, reject thiếu/thừa/duplicate/traversal/encrypted; explicit local --maintenance-preflight đọc-only dưới guard, recheck source, pinned public key, không apply/rebase/extract/execute. Source receipt binding hiện machine-specific. 38 check outcomes PASS (6 registry read, 13 repair, 2 backup prefix, 12 ZIP + 4 review, 1 freshly rebuilt structural/HOLD); vet Linux/Windows x86/setup tag và cross-build x86 PASS. Không lặp native suite; exact 55-asset live fixture unavailable, không tuyên bố native PASS. P27 224 files private Drive SHA256 9f7637d5608895be991e669058da04e029411fbe5d718965e56b1a59a0c103d3 size 67123393 verified owner-only; held review riêng verified. Scope 4 old source + 2 generated changed; others byte-exact. Stage39 notification/Word payload/V2/R47/legacy/key/link nguyên vẹn, V1 feed disabled và legacy unchanged. HOLD true, anchor unsigned. Unified fresh legacy wizard, signed maintenance rebase, shared-parent handling and native acceptance remain. Không GPT Library; chỉ phát hành sau nghiệm thu và duyệt riêng.


## Stage44 / P28 — 29/12/2026 (private, RELEASE HOLD)
- Recovered pinned L37 engine exactly and reconstructed 55/55 inventory assets; built unified Go one-window installer + original L37-derived headless C# helper with 19 exact resources. Fresh-only gate, independent owner-signature bindings, exact inventory/ARP readback, rollback/retry. Existing V1 update keeps installed path. Stage39 notification and Word payload byte-identical; no V2/R47/legacy OTA/download/key changes.
- Scoped new auth/lifecycle checks, static native handoff, exact unsigned RC fixture lifecycle and signature verifier tests PASS; Windows x86 cross-build, .NET Framework 4.8 helper cross-build and Go vet PASS. Actual native Windows setup/Word/OTA not run. Signed full maintenance rebase remains outstanding; read-only maintenance and fail-closed chain limit retained.
- Full source P28 archived privately on Google Drive (owner-only, verified SHA-256 `50e8eb033b8f59d29defc96467ed5b557a9f2afdb09856ff2c68882c345bdaf1`, 67,252,774 bytes). Private held review SHA-256 `2212a7e705993f9d715fbb97bfada0356d0016c48addc94677846b3022a616ae`. The separately frozen unsigned acceptance materials are NOT a runnable installer and must not be deployed. No owner signatures received; two exact messages must be signed locally with existing OTA key after private acceptance consent, then private candidate can be assembled. No private key transfer.
- Native acceptance grouped into one Windows session; private signed test patch/channel needed. Official V1 OTA remains disabled; public EXE and OTA activation require successful acceptance plus separate owner approval. Existing production/legacy feeds untouched.

- Stage44 PEM owner-local signing utility archived separately (source included in private ZIP SHA-256 `29cd4fcd6ce0d16d131560de4f6eb72e726dc4f703f708187d02f7e7eb86a5c4`, 4,500 bytes). Same frozen two inputs and same RSA public pin, no key stored/transferred, signature generation locally only; ephemeral positive test, wrong-key, tampered-input and overwrite rejection passed. No native Windows execution or owner signature yet. No release/feed action.


### Stage44/P29 — private signed acceptance candidate (29/12/2026)
- Owner supplied the two exact signatures; both verified against existing pinned OTA RSA key. No key transfer. Go Windows 386 GUI candidate built successfully, 7 exact embedded assets verified, deterministic rebuild from complete source and then from transport source ZIP plus archived BaseHelper matched byte-for-byte. Candidate SHA256 `1515e038039ade756418f00daa9d7d7f5d68d95293e50e9d8dfab6fed2c29abe` (92,862,976 bytes); private acceptance ZIP SHA256 `26fb2075237d49359ff92dbcf23e45e6fea345f796aca2e2f5c5e67e8a9416b2` (60,111,535 bytes). Source P29 archived owner-only SHA256 `61a9d4c6024a23d217a56db43263adb7aee7ddd9daa9bc85a50a44a895dfb042` (67,282,309 bytes); only regenerable helper binary stored in existing exact RC materials archive, full helper source and recipe in source ZIP. No official EXE publication, OTA feed still disabled, legacy OTA unchanged. Actual Windows acceptance, isolated signed patch and full signed maintenance rebase remain pending. No change to Stage39 notification, V2/R47 or official download.

- P29 native report: Center displayed unverified installed identity; exact stage21Status error hidden by generic UI. Acceptance NOT passed. Owner-only read-only diagnostic ZIP (source entry included, built from P29, SHA256 `4addf334aef1ef38e85c89d4b8b391146d3330dadce9d49b9271eda91a88713f`, 1,957,953 bytes) archived. Await exact scope/ARP/bootstrap/pilot/chain status and Center/DOTM hashes; no installation writes, no key request, no changes to payload or feed.

- P29 native diagnostic received: all ten read-only stages OK, signed seed and exact chain READY 1.1.0, Center SHA `0065f282472a99819d480108d4b310dfd957d43ec983a604d6414594ae7ca947`, DOTM SHA `d59abdb5b7939ced0dc567948f88b70becf81d1b7ba7ce3349cb28edf8486a46`; default layout, original technical receipt 1.0.8, Stage22 restored journal OK. Confirms installed signed 1.1.0 integrity at diagnostic time, not native OTA acceptance. Previous generic failure may be transient file sharing while Word open; request one targeted identical read-only diagnostic with Word open to isolate; no loosened verification or production feed action.


## Stage45/P30 — 29/12/2026 — Word sharing fix / HOLD
- Native controlled comparison: closed Word signed 1.1.0 chain READY, open Word DOTM sharing violation; same installed Center SHA and signed anchor. Not corruption. Added advisory read-only DOTM sharing fallback only on Win32 sharing violation, double byte reads + exact signed digest/size, no share-delete, unchanged strict worker after Word close. If still locked, report busy without claiming integrity failure. Background notice layout unchanged; actual verified chain version used in detail.
- Scoped P29-only repair via newly signed corrected seed, strict exact old anchor SHA, no patch journals, authorized rollback to verified L37, archive journal and bootstrap replacement. No legacy reinstall. 4 repair cases + 3 advisory verification cases passed, x86 Go vet/build and native Windows share test cross-compile passed. Native Windows execution not yet verified; general signed maintenance rebase and signed OTA trial channel remain pending.
- Held unsigned P30 full source archive owner-only SHA256 `3d621321b2cd926588463dd08363efb4830c675fdfcf2b01b27a3084b94bc52c` (67,298,025 bytes); exact helper binary restored from previously archived P29 materials. New frozen unsigned Center SHA `8067261db10786497054e59b432fbc4f82255dade5173f3f13d057fe4d86bbee`; new anchor SHA `33dc7ff374874328d7a34a6cfd1d16d01e6548b3606fa7c0256ddc38ccbd6105`. Owner must sign two newly frozen identities locally using same key, no key transfer. No official release, no feed change, V2/R47/old OTA/link unchanged.

- Morning handoff 29/12/2026 closed at Stage45/P30; private Drive handover verified SHA256 `c543120b55255ba1ca6c85ead4477cdd2b47c757f532f50d527500c8a73fd7f2` (6,807 bytes). Exact source and PEM signing kit verified owner-only. Afternoon resume: wait for the two NEW P30 signatures, verify frozen inputs, build private RC, verify native sharing and repair, then isolated OTA/fresh/uninstall acceptance and maintenance. Do not activate official release. No key or feed changes.

## Stage45/P30 — chiều 29/12/2026 — Đã ký gói nghiệm thu riêng
- Hai chữ ký OTA mới đã xác minh bằng Python và Go. Đã đối chiếu 7 thành phần nhúng, hai lần dựng khớp từng byte. Đã lưu riêng bộ cài và mã nguồn kèm hồ sơ trên Drive, xác minh SHA-256. Khôi phục mã nguồn cùng BaseHelper.bin lưu riêng cho kết quả giống bộ cài.
- Trên bản sao Linux, chuyển từ P29 đã ký sang P30 đã ký đạt READY 1.1.0 và không gọi cài lại nền. Năm tình huống lỗi đọc mô phỏng bổ sung đạt.
- Tiếp theo cần xác nhận trên Windows thật khi Word đang mở, kiểm tra Ribbon, Control Panel và một chức năng. Chưa nghiệm thu gỡ và cài mới, OTA thử biệt lập hay bảo trì tổng quát. Giữ nguyên kênh chính thức, khóa, V2, R47 và liên kết tải. Chưa phát hành chính thức.

### Kết quả kiểm tra trên máy — Stage45/P30
- Ảnh sau cài cho thấy Trung tâm cập nhật nhận đúng 1.1.0 và đến bước truy vấn kênh. Không còn thông báo lỗi xác minh bản đang dùng trong lượt này. Chưa tải hoặc cài bản vá. Chủ dự án xác nhận Word vẫn mở khi bấm kiểm tra. Đạt ca nghiệm thu P30 kiểm tra phiên bản khi Word mở trên máy thực tế ngày 29/12/2026. Không lặp lại ca này. Còn kiểm tra phiên bản Ribbon, Control Panel và một tính năng.
- GitHub trả 404 tại ota-baseline-v1/from/1.1.0.json. Thử ngoại tuyến dữ liệu schema 3 cho đúng 1.1.0 với enabled=false và các trường gói trống cho kết quả “Chưa có bản cập nhật mới”. Chưa đăng tệp kênh, chưa bật OTA, chưa nghiệm thu cập nhật thực tế.

### Stage46 — Kênh chờ 1.1.0 và kiểm tra một lần
- Đã tạo ota-baseline-v1/from/1.1.0.json theo phê duyệt của chủ dự án, commit 8f56ddc00872c5c9302d94758dd036b5f21a53df. Đã đọc lại đúng địa chỉ raw của P30. Schema 3, enabled=false, không chứa gói. Đã thử bộ đọc ngoại tuyến và nhận “Chưa có bản cập nhật mới”.
- Đã lưu bộ kiểm tra Windows và mã nguồn bổ sung trên Drive riêng. SHA-256 ZIP 21755b3c503845194717803429ca4a470c82a52211f17cf8ebb6755c1b2c3058. Không thay đổi P30.
- Nghiệm thu trên Windows ngày 29/12/2026 lúc 13:34 đạt cho bản cài P30 và kênh chờ. Center và chữ ký đạt. Control Panel và thuộc tính Ribbon đúng 1.1.0. Chủ dự án xác nhận Ribbon và một chức năng hoạt động. Kênh V1 trả HTTP 200. Trung tâm cập nhật báo “Chưa có bản cập nhật mới”. Đã hết lỗi 404. Không lặp các bước đã đạt.
- Không tải bản vá hoặc thay đổi bản cài trong lượt này. Chưa phát hành chính thức. Còn thử bản vá có chữ ký trên kênh cách ly, phục hồi, gỡ và cài mới, hoàn thiện bảo trì tổng quát.

### Stage47 — 29/12/2026 — Thử cập nhật và phục hồi trước phát hành
- Chủ dự án yêu cầu phát hành 1.1.0. Đã xác minh chữ ký chủ dự án trên dữ liệu P30, thử bản vá 1.1.1 chỉ đổi thuộc tính phiên bản trong bản sao tạm dùng khóa thử độc lập. Máy chủ HTTPS nội bộ chỉ phục vụ bài thử. Đã xác nhận trình đọc chính thức từ chối gói thử.
- Trên Linux, tải và kiểm tra chữ ký, SHA-256 đạt. Ngắt sau ghi tệp, phục hồi 1.1.0 đủ 55/55, thử lại lên 1.1.1 TEST đủ 55/55. Không thực thi macro. Windows x86 vet và dựng lại từ nguồn lưu trữ khớp từng byte. Mã nguồn và gói thử đã đối chiếu SHA-256 trên Drive riêng.
- Nhật ký Windows 29/12/2026 lúc 13:42:42 xác nhận PASS trên bản sao cách ly. Xác minh chữ ký P30, tải HTTPS cục bộ và kiểm tra gói thử đạt. Phục hồi 1.1.0 đủ 55/55, cập nhật lại 1.1.1 TEST đủ 55/55. Không chạy lại Stage47. Còn nghiệm thu gỡ và cài mới trên Windows thật. Bài thử cách ly không xác nhận tải vá từ GitHub bằng khóa chính thức. Chưa hoàn tất bảo trì tổng quát. Chưa thay EXE L37 hoặc bật OTA. Không phát hành gói thử. Giữ nguyên kết quả Stage45/46.

### Stage48/P31 — Sửa lỗi cài lại sau gỡ, 29/12/2026
- P30 dừng khi thiếu mục Control Panel nhưng còn dấu vết V1. Bộ gỡ giữ thư mục cha dùng chung trong khi hai lớp cài đặt đều chặn cả thư mục. Chẩn đoán xác nhận thư mục cha còn 1 mục ngoài 13 mục V1, không có liên kết, không còn admin, DOTM hay backup. Có 5 mục nhật ký phục hồi, chưa xác minh nội dung trên máy.
- P31 sửa bộ cài và helper để phân biệt 13 mục V1 với dữ liệu khác. Chặn xung đột, liên kết, đăng ký còn sót. 22 ca mới trên bản sao đạt. Giữ nguyên tệp Center đã ký của P30, mẫu Word và anchor. Khi dựng Center phải dùng nguồn P30 gốc. P31 chỉ dựng lại bộ cài và helper.
- Đã xác minh chữ ký P31 bằng Python và Go, khớp 7 thành phần nhúng và hai lần biên dịch. Trên bản sao với năm nhật ký giả lập hợp lệ, giữ dữ liệu và cài lại đạt READY 1.1.0. ZIP nghiệm thu và nguồn đã ký đã lưu Drive riêng và kiểm tra SHA-256. Chờ cài lại trên Windows thật. Chưa thay L37 hoặc bật OTA.

## Stage49 P32 • 29/12/2026
- Tái hiện lỗi P31 khi dùng đúng năm tên thư mục. Bộ thử cũ có thêm một thư mục SignedBootstrap đã phục hồi và thiếu Stage13.
- P32 nhận diện chính xác tên Stage13 theo giới hạn nhật ký hai tệp của Stage18, báo rõ mục lạ. Giữ kiểm tra đăng ký và dữ liệu V1, chỉ chuyển nhật ký sau khi người dùng đồng ý.
- Bảy ca kiểm tra mới đạt. Cài trên bản sao Linux với dữ liệu mô phỏng và cloneL37 đạt READY 1.1.0. Hai chữ ký OTA hợp lệ, bảy thành phần nhúng giữ nguyên, hai lần dựng EXE khớp. Đã lưu ZIP nghiệm thu và nguồn trên Drive riêng, kiểm tra SHA-256.
- Chờ nghiệm thu cài lại trên Windows và kiểm tra Word nạp bản mới. Giữ L37 và kênh chờ.

## Stage50 P33 • 29/12/2026
- Đối chiếu nguồn R46 L36. Khôi phục nguyên văn thỏa thuận 1.3 và chuyển bố cục, trình tự của L36 sang bộ cài Win32 hiện hành. Giữ bước đồng ý riêng, nút xanh, trang phiên bản, thư mục, xác nhận, tiến độ và kết quả. Dùng các mốc thực của 1.1.0.
- Ẩn nút khi cài, vẽ qua bộ đệm và bỏ lượt vẽ khi trạng thái không đổi. Mô phỏng điều hướng và 400 nhịp chờ ở 35% đạt. Hai lần dựng khớp, 7 thành phần nhúng giữ nguyên P32, hai chữ ký OTA hợp lệ.
- Đã lưu ZIP nghiệm thu và mã nguồn riêng, đối chiếu SHA-256.  
- Ngày 29/12/2026, chủ dự án xác nhận cài P33 thành công trên Windows. Đã lưu biên bản riêng. Không yêu cầu cài lại hoặc lặp Stage45–47. Chủ dự án xác nhận quá trình cài không còn nhấp nháy và Word hiển thị đúng 1.1.0. Đạt nghiệm thu cài đặt và hiển thị P33 trên máy đã thử. Bản tải L37 và kênh chờ giữ nguyên.

## Phát hành 1.1.0 ngày 29/12/2026

Theo yêu cầu của chủ dự án, đã thay EXE tại liên kết tải hiện hành bằng đúng P33 đã được xác nhận cài thành công, không nhấp nháy, hiển thị đúng 1.1.0. Đã lưu riêng EXE L37 để phục hồi. [Tải phần mềm](https://drive.google.com/file/d/1HNViihycpm8WuH_-FbAWuSzld4qtXr-6/view) · [Cẩm nang 69 trang](https://drive.google.com/file/d/1Scm4DwWtp-XBOHOQZZQQReJ6qtb5y4XA/view). Giữ nguyên hai ID, xác nhận quyền đọc công khai và đối chiếu SHA-256.

- QuangNV_Word_Add-in_1.1.0.exe `23b3fb256006847a994f7a45fd60c3de571cd095d94dbeecd90040bbcd3a8390`
- QuangNV_Cam_nang_1.1.0.pdf `ffaa133e5850fb3195a403c0f969a5304e475ce7f119ddb98915de27b72d55d3`
- Cẩm nang bổ sung cài đặt, OTA và xử lý sự cố ở trang 67–69. Bản Word và nguồn lưu riêng.
- Hai chữ ký OTA của thành phần nhúng đã xác minh. EXE chưa ký Authenticode. Chưa thử trên máy hoàn toàn mới hoặc phát gói vá 1.1.1 thật. Kênh V1 tiếp tục ở trạng thái chờ.

## Stage51 • Trang Tải phần mềm, 29/12/2026
- Đã sửa nguồn trang tạo cục bộ trong Word theo mẫu L36. Cột trái giữ nội dung thương hiệu, phần phải chỉ có liên kết tới EXE chính thức. Bỏ số phiên bản tĩnh.
- Đã đối chiếu HTML với nội dung tạo từ mã nguồn, kiểm tra liên kết, lưu riêng nguồn và ảnh xem trước. Chưa dựng mẫu mới bằng Word trên Windows, chưa ký hoặc phát hành thay đổi này. EXE 1.1.0 công khai vẫn là P33. Không thay kênh OTA.
- Stage51B/C • Đổi nhãn thành “Tải phần mềm QuangNV Word Add-in”, giữ nguyên cột xanh. Nút yêu cầu tải trực tiếp EXE từ ID hiện hành. Đã kiểm tra đích liên kết trong HTML và lưu các mốc nguồn riêng. Chưa xác nhận lượt tải trong trình duyệt hoặc Word. Chưa phát hành thay đổi này.
- Stage51D • Theo yêu cầu mới nhất, chỉ sửa giao diện. Nút “Tải phần mềm QuangNV Word Add-in” mở lại đúng thư mục Drive như P33. Bỏ phương án tải tự động Stage51C. Ảnh giữ nguyên như Stage51B. Đã lưu riêng mã nguồn, chưa phát hành thay đổi giao diện.

## Stage52 • Chuẩn bị OTA 1.1.0 lên 1.1.1 ngày 29/12/2026
- Nền P33 và giao diện Stage51D. Dự kiến chỉ thay mẫu Word ở vị trí 037 trong 55 tệp, cập nhật số phiên bản và giao diện Tải phần mềm. Giữ liên kết thư mục.
- Đã đối chiếu thông tin nền có chữ ký, mã VBA trong mẫu thật và kiểm tra cấu trúc đóng gói bằng khóa thử trong bộ nhớ. Đã lưu riêng công cụ tạo gói và nguồn, đối chiếu SHA-256. Chờ Word trên Windows tạo bản sao và chủ dự án ký gói cùng thông tin phát hành tại máy. Chưa nghiệm thu gói thật hoặc công bố 1.1.1. Kênh 1.1.0 vẫn chờ.

## Stage53 • 29/12/2026 • Giữ kênh chờ
- Bản vá 1.1.1 đầu tiên có hai chữ ký hợp lệ. Mã P33 thử phục hồi và cập nhật trên bản sao đạt 55/55 tệp nhưng kiểm tra mã trong mẫu Word phát hiện hai mô-đun QR và bìa bị cắt giữa hàm. Loại gói này, không phát hành.
- R2 khôi phục hai mô-đun từ nguồn L37, chia nhỏ các dòng dữ liệu nhúng, kiểm tra nội dung ghép lại và bổ sung kiểm tra biên dịch cùng mã đã lưu trước khi ký. Bộ kiểm tra R2 từ chối đúng bản lỗi. Đã lưu nguồn và bộ công cụ trên Drive riêng, đối chiếu SHA-256. Chờ dựng và ký R2 tại máy chủ dự án. Giữ P33 công khai, chưa thay đổi kênh.

## Stage54 • 29/12/2026 • Dựng lại mẫu OTA 1.1.1

- R2 dừng khi Word báo lỗi nạp QNV28_TextTools. R3 tạo mẫu trống trong phiên Word riêng, nhập 7 mô-đun và 7 biểu mẫu từ nguồn đã lưu. Kiểm tra lại nội dung VBA trong tệp trước khi cho phép ký.
- Bộ kiểm tra đã từ chối gói đầu tiên và ba trường hợp mô phỏng cắt mã. Đã lưu bộ dựng và nguồn R3 trên Drive riêng, đối chiếu SHA-256. Chờ biên dịch bằng Word trên Windows, ký tại máy chủ dự án và nghiệm thu gói mới. Chưa phát hành 1.1.1. Giữ kênh 1.1.0 ở trạng thái chờ.

## Stage55 • 29/12/2026 • Đã nhận gói OTA 1.1.1 R3 có chữ ký

- Xác minh đạt cả hai chữ ký và đối chiếu đủ mã của 14 thành phần VBA với nguồn đã lưu. Chỉ thay mẫu Word tại vị trí 037. Giao diện Tải phần mềm giữ nguyên thư mục Drive.
- Trên bản sao Linux dùng mã P33, thử ngắt khi ghi và khôi phục 1.1.0 đủ 55/55 tệp, sau đó cập nhật lên 1.1.1 đạt 55/55. Tệp Word sau cập nhật trùng từng byte với mẫu đã ký. Đã thử từ chối áp dụng lặp.
- Lưu riêng gói ký, nguồn, nhật ký và bộ nghiệm thu Windows. Đã đối chiếu SHA-256 trên Drive. Chờ kết quả mở lại mẫu từ bản sao sau cập nhật trong Word thực tế. Giữ kênh 1.1.0 ở trạng thái chờ. Chưa công bố 1.1.1.

## Stage56 • 29/12/2026 • Nghiệm thu kỹ thuật Windows đạt

- Bản sao Windows từ P33 đã nhận gói ký 1.1.1 R3. Cả hai chữ ký hợp lệ, kết quả 55/55 tệp, chặn cập nhật lặp. Word mở lại mẫu chỉ đọc, nhận đúng phiên bản và đủ 14 thành phần VBA, kiểm tra mô-đun QR, bìa và tham chiếu đạt. SHA-256 của gói và mẫu khớp với hồ sơ đã ký.
- Đã lưu hồ sơ nghiệm thu riêng. Chưa xác nhận thao tác bấm nút trên Ribbon sau cập nhật trực tuyến. Giữ nguyên bộ cài P33. Kênh từ 1.1.0 đang chờ phát hành.

## Stage57 • 29/12/2026 • Đã phát hành chính thức OTA 1.1.1

- [QuangNV Word Add-in 1.1.1](https://github.com/quanglci/QuangNV-Word-Addin/releases/tag/v1.1.1) thay giao diện Tải phần mềm theo bộ cài, giữ nguyên thư mục tải. Bộ cài mới máy vẫn là 1.1.0 P33. Người đang dùng 1.1.0 chọn Kiểm tra cập nhật, lưu tài liệu và đóng Word khi được yêu cầu.
- [Đã tải lại gói công khai](https://github.com/quanglci/QuangNV-Word-Addin/actions/runs/52484033928) và xác minh SHA-256 b09d7817fbb18a2b5808b9eb8bdac1c85fe80fc8859a668f256d4ad6c9b17e61 trước khi kích hoạt. Tuyến từ 1.1.0 đang bật, tuyến 1.1.1 chờ bản kế tiếp.
- [Kiểm tra qua địa chỉ công khai của add-in](https://github.com/quanglci/QuangNV-Word-Addin/actions/runs/52484276112) đạt cả hai tệp JSON và ZIP tải theo URL đã ký. Đã lưu hồ sơ riêng. Chưa có xác nhận thao tác Ribbon sau cập nhật trực tuyến trên máy chính.

## Stage58 • 29/12/2026 • 1.1.2 REVIEW

- Chủ dự án xác nhận OTA 1.1.1 hoạt động. Sửa giao diện Trung tâm cập nhật theo yêu cầu: bỏ nhãn kỹ thuật và nút Chi tiết, giữ bảng Nội dung cập nhật có cuộn, hai nút Cập nhật và Cập nhật sau, giữ logic đóng an toàn. Bỏ giới hạn ngày ở VBA và Center, giữ kiểm tra tự động theo tùy chọn, một lần mỗi phiên Word, thông báo tự ẩn 20 giây.
- Đã đối chiếu nguồn R3, chỉ thay QNV_Update và các tệp liên quan giao diện/thông báo. Kiểm tra chính sách thông báo, bố cục, HOLD, Go vet và biên dịch Windows x86 đạt. Thử đích xác nhận Center bị từ chối khi đưa vào file patch thông thường, ngay cả khi có chữ ký hợp lệ bằng khóa thử. Mẫu Word 1.1.2 chưa biên dịch bằng Word thật.
- Đã lưu riêng nguồn và bản dựng REVIEW có khóa cài đặt, đối chiếu SHA-256. Cần triển khai và nghiệm thu bảo trì có chữ ký để nâng chính thành phần OTA được bảo vệ. Chưa phát hành 1.1.2, giữ nguyên cả hai tuyến V1, EXE P33, V2 và kênh cũ.


## Stage59 • 29/12/2026 • 1.1.2 — nghiệm thu nâng cấp bảo trì riêng

- Tiếp tục Stage58, giữ nguyên giao diện đã chỉnh và kiểm tra tự động một lần mỗi phiên Word khi bật tùy chọn. Thông báo tự ẩn sau 20 giây (không phải chờ 20 giây trước khi kiểm tra).
- Thêm đường bảo trì riêng có chữ ký cho đúng 1.1.1 → 1.1.2. Chỉ cho thay hai slot Center và DOTM, giữ launcher, uninstaller, 53 mục còn lại, anchor và lịch sử. Receipt được cập nhật đồng bộ và journal đủ bản sao trước/sau. File patch thường vẫn từ chối slot Center. Worker riêng dùng khóa cài đặt, guard Word, xác nhận và kiểm tra ARP.
- Kiểm thử đích trên bản sao đầy đủ với khóa RSA thử đạt: sai domain/khóa, từ chối consent, hai điểm gián đoạn, phục hồi, thử lại, commit 1.1.2, OTA file-data tiếp theo lên 1.1.3, phát hiện receipt drift/tamper. Cross-build Windows x86 và Go vet đạt. Đối chiếu chữ ký thật anchor và plan 1.1.1 đủ 55 mục. Đã lưu hai ZIP riêng, xác minh SHA-256 Drive, không công khai nguồn, khóa hay binary nghiệm thu.
- Đã chuẩn bị một lệnh dựng Word bằng Windows thật, ký tại máy chủ dự án, chạy worker và xuất gói kết quả. Chưa có mẫu Word 1.1.2 đã biên dịch native, chữ ký bảo trì của chủ dự án và nghiệm thu Windows; chưa phát hành. Không bật feed 1.1.1 cho gói schema mới vì Center đang cài không hiểu schema đó. Giữ nguyên phát hành 1.1.1, EXE P33, V2 và mọi tuyến OTA hiện hành. Sau khi nghiệm thu sẽ chuẩn bị tuyến tải nâng cấp riêng và feed chờ cho 1.1.2.


## Stage60 • 29/12/2026 • 1.1.2 — sửa worker R2, giữ nguyên gói đã ký

- Chủ dự án gửi gói owner đã ký và kết quả Windows FAIL/EXIT=1. Xác minh anchor và plan 1.1.1, chữ ký owner của maintenance 1.1.2, 55 mục, đúng hai payload, SHA và Word Ribbon 1.1.2 đều đạt. Không cần dựng hay ký lại.
- Ảnh lỗi cho thấy bộ nâng cấp bị chặn ở kiểm tra thư mục chạy, trước bước áp dụng. Worker R2 thay phép tính đường dẫn tương đối (báo lỗi khi khác ổ) bằng so sánh cây thư mục của dự án và danh tính thư mục; tiếp tục chặn chạy trong cây đã cài và giữ mọi guard. R2 chỉ thay worker độc lập, không thay payload đã ký. Bổ sung báo cáo checkpoint/lỗi, không chứa khóa. 
- Test đích đường dẫn và gói owner thật đạt, cross-build/vet Windows x86 đạt; test C:/D: Windows đã biên dịch nhưng chưa chạy native. Chuẩn bị ZIP chạy ngay chứa worker R2 và nguyên gói đã ký. Chờ kết quả Windows R2. Chưa phát hành 1.1.2, không bật feed hay thay EXE P33.


## Stage61 • 29/12/2026 • Worker 1.1.2 R3 — tự chọn tuyến nền

- Kết quả R2 Windows: vượt kiểm tra thư mục khác ổ, SHA đúng, bản cài đã xác minh 1.1.0 READY; bộ bảo trì chỉ hiểu nền 1.1.1 nên dừng trước khi ghi. Không có xác nhận người dùng đang ở chính xác anchor P33; R3 phải đối chiếu đầy đủ trước khi chạy.
- Worker R3 kiểm tra 1.1.0 P33, gói OTA 1.1.1 chính thức và gói bảo trì 1.1.2 đã ký trước khi hỏi một lần. Dùng luồng OTA hiện hành, feed đang bật và tái xác minh khi thực hiện, đồng bộ phiên bản sau mỗi bước; hai journal riêng. Nếu máy đã ở 1.1.1, chỉ áp gói bảo trì. Không đổi bất kỳ payload hoặc chữ ký nào.
- Test đích trên bản sao đủ 55 mục với anchor P33 và cả hai gói production thật đạt: 1.1.0 → 1.1.1 → 1.1.2, chặn gói bị phá hoặc kênh bị vô hiệu hóa, bảo toàn nền khi từ chối. Cross-build/vet Windows x86 đạt. ARP/online trên Windows R3 chưa nghiệm thu. Đã chuẩn bị bộ nâng cấp một lượt và lưu nguồn riêng. Chưa phát hành 1.1.2, giữ nguyên các tuyến công khai.


## Stage62 • 29/12/2026 • Windows thật nghiệm thu đạt 1.1.2

- Nhật ký R3 Windows 19:24:30–19:25:11 xác nhận nền 1.1.0 P33, hai gói chữ ký hợp lệ, online feed 1.1.1 hợp lệ, consent, commit 1.1.1 và đồng bộ Control Panel; tiếp tục commit 1.1.2, CURRENT=1.1.2 STATUS=READY và đồng bộ hiển thị, RESULT=PASS. Chủ dự án mở lại Word, xác nhận Ribbon 1.1.2 và chức năng chạy bình thường.
- Đã lưu riêng kết quả nghiệm thu. Chủ dự án đồng ý công bố bộ nâng cấp 1.1.2 và tạo feed chờ từ 1.1.2. ZIP công bố chỉ sửa hướng dẫn; EXE R3 và hai gói ký giữ nguyên từng byte. SHA-256 bản công bố 863a8623f051ad794447f492964f0550532810793ca2c613d0b874b926fbcc9f.
- Chuẩn bị Release v1.1.2 dưới dạng bộ nâng cấp bảo trì độc lập. Không đưa gói maintenance vào feed file patch 1.1.1. Giữ EXE P33 cho máy mới và tuyến OTA 1.1.0 → 1.1.1. Khi có bản mới sau 1.1.2, dùng feed của 1.1.2. Chưa có release 1.1.3 để kiểm chứng OTA online tiếp theo.


## STAGE63 – 29/12/2026 – Công bố chính thức bộ nâng cấp 1.1.2

- Windows thực tế: Stage62 PASS; người dùng xác nhận Ribbon 1.1.2 và chức năng hoạt động bình thường. Bộ công bố chứa đúng EXE R3 và hai gói đã ký đã nghiệm thu; chỉ thay hướng dẫn phát hành trong ZIP ngoài.
- Release chính thức (không draft/prerelease): https://github.com/quanglci/QuangNV-Word-Addin/releases/tag/v1.1.2
- Asset: QuangNV_Nang_cap_1.1.2.zip, 23,635,907 bytes; SHA-256: 863a8623f051ad794447f492964f0550532810793ca2c613d0b874b926fbcc9f.
- GitHub Actions công bố và tải lại công khai đối chiếu SHA-256 thành công: https://github.com/quanglci/QuangNV-Word-Addin/actions/runs/52520683568
- Kênh chờ `ota-baseline-v1/from/1.1.2.json` đã tạo, schema 3, enabled=false; đã đọc lại qua raw công khai. Kênh 1.1.0 → 1.1.1 giữ nguyên enabled=true và SHA-256 gói cũ; kênh 1.1.1 vẫn disabled. Không phát OTA trực tiếp 1.1.1 → 1.1.2 vì Center cũ không cho tự thay thế; dùng bộ nâng cấp bảo trì một lần. Máy mới vẫn cài nền 1.1.0 P33 trước khi nâng cấp.
- Bản 1.1.2 sẵn sàng nhận OTA kế tiếp; chưa phát hành 1.1.3, chưa có kiểm thử nâng cấp 1.1.2 → 1.1.3 trên máy thật. Stage59 chỉ kiểm thử mô phỏng cơ chế.
- Mã nguồn, chữ ký và hồ sơ riêng đã lưu Drive theo quy định; không công bố khóa PEM, mã nguồn bộ dựng hoặc nhật ký riêng.


## STAGE64 – 29/12/2026 – Full Setup 1.1.2 (chờ nghiệm thu Windows)

- Đóng gói ứng viên một EXE `QuangNV_Setup_1.1.2.exe` (89,695,232 bytes, SHA-256 `33a9e5e1b1873f40289d4227608350ef21eb87ce15e5db26e2d19b080e480e4c`). Giữ thiết kế R46 L36/P33 và điều khoản 1.3; không thay Center/mẫu Word 1.1.2 đã chốt. Nhúng nguyên nền P33 ký, gói OTA 1.1.1 và gói maintenance 1.1.2 đã ký. Nén riêng helper ở lớp vận chuyển, giải nén nguyên byte và kiểm tra chữ ký trước cài.
- Máy mới cài nền và tự nâng cấp liên tiếp trong cùng wizard; nền 1.1.0 P33 nâng cấp tuần tự, nền 1.1.1 nâng thẳng 1.1.2; 1.1.2 READY chỉ xác minh/đồng bộ phiên bản. Bảo toàn nhật ký, cấu hình; không hạ cấp, không tự mở Word. Cần Internet xác minh kênh 1.1.1 khi cài mới hoặc đang dùng 1.1.0.
- Test bản sao đầy đủ 55 mục: fresh, existing-110, existing-111, chạy lại 112, kiểm Ribbon, giữ tệp người dùng mô phỏng, chặn thiếu consent/feed disabled/gói hỏng; tất cả đạt. Kiểm thử tiến độ và cổng phiên bản đích, Windows 386 vet/build, 9 tài nguyên, giải nén/chữ ký: đạt. Chưa chạy chính EXE Full Setup trên Windows thật, chưa xác minh Control Panel thực; chưa ký Authenticode ngoài. Không nhầm nghiệm thu R3 với nghiệm thu Full Setup.
- Đã lưu Drive riêng EXE và hai kho nguồn đầy đủ (nguồn hiện hành cùng payload ký, nguồn nền L37 nguyên gốc), kiểm tra SHA-256 cả ba bằng metadata Drive. Không công khai link riêng, mã nguồn hay khóa. Chưa thay EXE công khai; kênh OTA giữ nguyên Stage63. Chờ cài thực tế trên máy mới và máy nâng cấp, Ribbon/Control Panel đúng 1.1.2, một chức năng chạy thành công; giữ báo cáo GUI_LAI_SETUP112_*.txt.


## STAGE65 – 29/12/2026 – Full Setup 1.1.2 R2 tối ưu tốc độ (chờ nghiệm thu)

- Chủ dự án phản hồi thử cài mới Stage64 trên Windows chậm toàn bộ quá trình; chưa nhận log thời gian hoặc xác nhận đầy đủ nghiệm thu. Không đổi giao diện, chức năng, điều khoản, Word/Center hay 9 tài nguyên ký.
- Tối ưu wrapper Full Setup: mở wizard nhanh, giải nén/xác minh đầy đủ một lần sau consent; đọc file/ZIP/gzip đúng kích thước giới hạn, kiểm CRC/EOF và chữ ký; bỏ thao tác xác minh trùng không ghi giữa các lần, dùng chứng cứ strict readback sau đồng bộ registry. Dùng manifest kỳ vọng preflight nhưng giữ toàn bộ live recheck chống thu hồi; không bỏ qua kiểm tra trước ghi/commit/hậu kiểm, lịch sử phục hồi hoặc Word guard. Bổ sung thời gian ms trong báo cáo, không thay UI. Không sửa Center đã phát hành.
- A/B hai lượt cùng fixture Linux 55 mục, registry mô phỏng, chưa gồm helper Windows/mạng/UI: trung bình 11.372s → 5.770s (giảm 49.3%); tổng cấp phát bộ nhớ 18.569 GB → 2.993 GB (giảm 83.9%; không phải RAM đồng thời). Các tuyến fresh/110/111/112, bảo toàn tệp, phiên bản, cổng consent, CRC, truncation, gzip, thu hồi feed sau preflight và final proof đạt; Windows 386 vet/build, 9/9 tài nguyên nhúng xác minh đạt. Thời gian thực tế Windows cần người dùng nghiệm thu riêng.
- Ứng viên `QuangNV_Setup_1.1.2_R2.exe` 89,699,840 bytes, SHA-256 `5b0aa094b3244b5d05d18b16098be5c3cc2b7d3b2858a749191eaa59e11b0a43`. EXE và source đầy đủ đã lưu Drive riêng, SHA-256 đã kiểm tra lại. Nền L37 lưu riêng không đổi. Ngoài EXE chưa ký Authenticode, chữ ký gói đã xác minh. Chưa thay bản tải công khai, kênh OTA giữ nguyên Stage63. Chờ Windows test R2 và nhận báo cáo `GUI_LAI_SETUP112_*.txt`.


## STAGE66 – 29/12/2026 – Full Setup 1.1.2 R3: gỡ sạch (chờ nghiệm thu)

- Phản hồi Windows R2: còn 3 thư mục nhật ký OTA sau gỡ, wizard hỏi lưu kho. Chủ dự án yêu cầu gỡ sạch, không giữ nhật ký cũ. R3 giữ nguyên L36, tối ưu R2, 9 tài nguyên đã ký và product 1.1.2.
- Trang review cài mới giải thích rõ việc xóa nhật ký cũ đã nhận diện; chỉ dọn sau khi không còn V1, Registry/COM/Word/footprint sống, có consent và khóa. Xóa các tệp hợp lệ trong nhật ký và archive đã xác định danh mục, không dùng xóa đệ quy theo prefix, giữ V2/tài liệu ngoài phạm vi; từ chối unknown/link/hardlink/trạng thái thay đổi, không đụng history sống. Không tạo kho lưu mới.
- Nút Gỡ sạch trong Setup gọi bộ gỡ V1 gốc đã kiểm SHA theo lệnh công khai, chọn Yes xóa cả thiết lập cá nhân, chờ gỡ hoàn tất rồi dọn nhật ký; không đổi Uninstall.exe hoặc ARP vì là thành phần bảo vệ OTA. Không thay quyết định giữ thiết lập cá nhân của bộ gỡ gốc; kiểm tra nếu còn thiết lập thì báo chưa gỡ sạch. Gỡ qua Control Panel cũ vẫn như cũ; cài lại R3 dọn đúng nhật ký đã nhận diện. Muốn thay trực tiếp bộ gỡ Control Panel cần lộ trình trust ký riêng.
- 15 tình huống dọn sạch/an toàn + 1 fixture ký thật 1.1.2 → chặn xóa live → mô phỏng gỡ hoàn tất → dọn → cài lại 1.1.2 đủ 55 mục đều PASS; Windows 386 vet/build và 9/9 input nhúng, helper phục hồi hash cũ đạt. Chưa nghiệm thu Windows thật luồng Gỡ sạch, ngoài EXE chưa ký Authenticode.
- Ứng viên `QuangNV_Setup_1.1.2_R3.exe` 89,747,968 bytes, SHA-256 `f9b7673626d486c50c52cbc3a06a032845febfdf2b25f1f8a09ad7dd59512805`; EXE và source đầy đủ đã lưu Drive riêng, SHA xác nhận từ metadata. Không công khai mã nguồn, khóa, log hoặc liên kết riêng. Kênh OTA Stage63 và EXE công khai không đổi. Chờ Windows nghiệm thu gỡ sạch, cài mới không còn popup lưu nhật ký, Control Panel/Ribbon 1.1.2 và một chức năng.


## STAGE67 – 29/12/2026 – Full Setup 1.1.2 R4 và công cụ gỡ sạch độc lập R1 (chờ nghiệm thu Windows)

- Đọc 3 nhật ký Windows do chủ dự án gửi. R3 PASS trong 36.757s, CLEAN_RETIRED_ITEMS=0; helper đã ký 10.539s tại mốc 35%, bootstrap/kiểm tra + nâng cấp/đồng bộ 23.534s sau helper, mạng khoảng 713ms. R2 70.844s gồm ~32.77s chờ consent cũ. Không coi thời gian chờ popup là tốc độ cài.
- R4 stream SHA-256 toàn bộ file trên handle kiểm tra chặt, pool 256KiB, tối đa hai đọc độc lập song song, đợi toàn bộ kết quả trước ghi; xác minh readback, flush và khóa giữ nguyên. Bỏ đọc lặp helper đã pin; không thay helper ký, Center, template, uninstaller, payload hoặc logic OTA. Tiến độ theo mốc thật; không tăng % giả, giữ L36. A/B cùng fixture signed Linux 2 lượt: trung bình 6.675s → 4.821s (giảm 27.8%), phần cấp phát giảm ~35.6%. Không phải thời gian Windows.
- Test tác động: bootstrap sai chữ ký/payload/gián đoạn/rollback, filepatch gián đoạn/slot bảo vệ/tệp lạ, feed thu hồi, cài lại sau gỡ đủ 55 mục, digest/readback, policy gỡ dữ liệu an toàn, template nhận diện, mốc tiến độ PASS; Windows 386 vet/build và 9/9 tài nguyên byte-for-byte PASS.
- Công cụ `QuangNV_Go_sach_R1.exe` độc lập, không payload cài, giao diện L36; quét trước, xác nhận riêng, không silent. Gọi bộ gỡ V1 có SHA xác minh từ nền L37 qua 1.1.2, sau gỡ dọn nhật ký/thiết lập đã nhận diện. Nhận diện một số dấu vết V1 cũ và đăng ký V2 đã đối chiếu. Không xóa tài liệu Office, link, mã nguồn, HKLM hoặc mục lạ; bản/đăng ký chưa xác minh cần gỡ hoặc xem xét thủ công. Không khẳng định bao phủ mọi bản lịch sử; GUI/registry/gỡ thực Windows cần nghiệm thu.
- `QuangNV_Setup_1.1.2_R4.exe` 89,758,720 bytes SHA-256 `96af482e782cfa075f4d0bb9b1ed845a6cdecc37342ea7404d850fab6f5fa1ea`; `QuangNV_Go_sach_R1.exe` 4,145,664 bytes SHA-256 `a334053ce882ebffd7055a48b8cc9fab115672be2b94ba3461829b37bd448ccd`. Cả hai EXE và đầy đủ source + hồ sơ/log lưu Drive riêng, SHA-256 và trạng thái riêng tư xác minh. EXE ngoài chưa Authenticode, payload ký giữ nguyên. Không công khai mã nguồn, hồ sơ riêng hoặc khóa. Không thay EXE/kênh OTA công khai Stage63 trước nghiệm thu; chờ báo cáo gỡ sạch và cài R4 thật.

## STAGE68 – 29/12/2026 – Gỡ sạch R2, bổ sung QuangNV Unicode 2026.11.21

- Cả ba báo cáo R1 đều còn mục Unicode Cấu hình AI 2026.11.21 và thư mục chung. R1 chưa ghi rõ thành phần trong thư mục đó. Chưa nhận được kết quả cài đặt Windows R4.
- R2 đối chiếu bản cài Unicode lưu trước, xử lý khóa gỡ HKCU đúng danh tính và đường dẫn cố định, kể cả khi tệp gỡ bị thiếu. Không chạy lệnh lấy từ Registry. Kiểm tra tệp cài, mẫu Startup, cấu hình cũ, biên nhận và bản sao mẫu cài đặt bằng danh mục đã đối chiếu. Thư mục chung chỉ xóa khi rỗng. Bổ sung danh sách mục con còn lại và nút Mở thư mục. Giữ mục không khớp, bản sửa riêng và đăng ký cấp máy.
- Kiểm thử trên bản sao đạt với hai bộ cài cũ, 15 mẫu Word, kiểm tra thay đổi, liên kết, dừng thao tác, bảo vệ tài liệu riêng và quét lại. Windows 386 vet/build đạt, dựng lại từ ZIP mã nguồn khớp từng byte. EXE và nguồn lưu Drive riêng, đã xác minh SHA-256. QuangNV_Go_sach_R2.exe 4,193,792 bytes, SHA-256 `d1da0b8d692f680cea9e047e1f1591e65591e5104b91606185e23f8c2cfaa66c`.
- Chưa ký Authenticode hoặc nghiệm thu gỡ thật trên Windows. Chờ kiểm tra R2, xem GUI_LAI_GO_QUANGNV_R2_*.txt nếu còn mục. Không thay bộ cài R4, bản tải công khai hoặc kênh OTA.

## STAGE69 – 29/12/2026 – Gỡ sạch R3, bổ sung từ điển D040 và mẫu Unicode trước 1.1.x

- Ba báo cáo R2 trên Windows không còn mục đăng ký Unicode. Còn 5 tài nguyên từ điển D040 và một bản sao mẫu Word. R3 đối chiếu đúng đường dẫn, tên và SHA-256 tài nguyên theo mã R23. Dọn thư mục chỉ khi rỗng. Bổ sung bốn dấu vân tay bản sao cũ trong thư mục sao lưu. Bản có dấu hiệu QuangNV nhưng khác bản gốc cần xác nhận riêng theo từng tệp. Giữ các tệp chưa nhận diện.
- Đã thử dữ liệu gốc trên bản sao, bao gồm giữ và xóa theo quyết định, thay đổi sau xác nhận, tệp lạ, liên kết, ngắt giữa chừng và quét lại. Hai dấu vết riêng lẻ không kích hoạt nhận diện cài đặt V1 của R4 trong thử nghiệm. Windows 386 vet/build đạt, dựng lại từ ZIP nguồn khớp từng byte.
- `QuangNV_Go_sach_R3.exe` 4,236,800 bytes, SHA-256 `711a584f7bf68cd1309ce5c26eeb5de4923f4e0ccbbb1a39a861fa460148c86c`. EXE và hồ sơ nguồn lưu riêng, đã xác minh SHA-256 trên Drive. EXE chưa ký Authenticode, chưa nghiệm thu R3 trên Windows. Giữ nguyên Setup R4, bản tải công khai và kênh OTA.


## STAGE70 – 29/12/2026 – Setup 1.1.2 R5 tích hợp Gỡ sạch (nghiệm thu riêng)

- Tác giả báo Gỡ sạch R3 cơ bản dùng OK, yêu cầu tích hợp vào Setup và gỡ độc lập qua Control Panel cùng cơ chế, không còn mục Control Panel sau khi gỡ.
- R5 dùng chung giao diện quét/xác nhận/gỡ của R3 trong Setup, giữ giao diện L36, phiên bản và 9 đầu vào đã ký nguyên byte. Đã thêm xử lý mục ARP V1 chuẩn còn sót khi đủ bằng chứng sở hữu, không còn thành phần hoạt động, chỉ HKCU, kiểm tra lại dưới khóa; không xóa mục lạ, dữ liệu ngoài phạm vi hay mục cấp máy. 
- 21 nhóm kiểm thử chọn lọc PASS, gồm 17 ca ARP, gỡ/cài lại trên fixture ký và các kiểm tra hồi quy liên quan. Vet/build Windows 386 PASS; kiểm tra 9 đầu vào R5 nhúng giống R4. EXE `QuangNV_Setup_1.1.2_R5.exe` 89,903,616 byte, SHA-256 `7ae603aea04f20b7138ead7af9fb801397e412f6ba3de09c01d1767873898cde`. Bộ cài thử và nguồn đầy đủ lưu Drive riêng, xác minh SHA-256. Chưa nghiệm thu Windows thật R5.
- **Còn mở:** gỡ từ Control Panel hiện vẫn gọi bộ gỡ V1 đã ký, không dọn hết dấu vết lịch sử như R3. Không sửa `UninstallString` hoặc thay `admin/Uninstall.exe` trái danh mục bảo vệ OTA. Cần thiết kế chuyển nền có ký của tác giả, cập nhật Center nhận biết và rollback, nghiệm thu cả hai đường gỡ trên Windows. Giữ mục Control Panel của bản đang cài để OTA xác minh; sau gỡ chỉ xóa mục đã xác minh. Không phát hành R5 ra công khai và không sửa kênh OTA. Chưa đánh dấu hoàn tất yêu cầu gỡ trực tiếp Control Panel.


## STAGE71 – 29/12/2026 – Setup 1.1.2 R6 tối ưu tốc độ cài mới

- Tác giả xác nhận Gỡ sạch R5 OK, cài mới hoàn toàn vẫn chậm. Chưa có log thời gian Windows R5. R6 không đổi cleaner, chức năng, giao diện L36, 1.1.2 hay các payload đã ký; Windows 386 như R5.
- Read-only chain inspection xác minh mọi backup bằng SHA-256 dạng stream, dùng proof bootstrap trong chính một lần kiểm tra (không cache qua guard/ghi/phục hồi/lần kiểm tra mới); receipts vẫn giữ byte để xác minh transform. Phục hồi/ghi vẫn đọc payload đầy đủ, kiểm tra chữ ký và SHA, feed recheck, khóa, Word, flush, commit/rollback nguyên vẹn.
- Đo trên Linux x64 cùng fixture signed thật: R5 một lượt 4476ms, cấp phát lũy kế 1,925MB; R6 hai lượt 3926/3405ms, 506/505MB; trung bình ~18% nhanh hơn, cấp phát ~74% thấp hơn. Không phải đo Windows/tiến trình helper. R6 vẫn cần helper nền đã ký.
- 10 nhóm test liên quan PASS (Stage21/23/25/59/65/66/70/71), kiểm tra sai/thiếu backup và duy trì phục hồi. Stage25 lần đầu thiếu đường dẫn fixture, chạy lại với đúng biến môi trường PASS. Vet/build Windows 386 và 9 đầu vào nhúng giống nguyên byte R5. EXE `QuangNV_Setup_1.1.2_R6.exe` 89,911,296 bytes SHA-256 `97359f1dfc06c4195dd8c1640857bb5b719f5a388dbcfb42b16122ccbea5f41d`. EXE và source/hồ sơ lưu Drive riêng, xác minh SHA-256. Chưa nghiệm thu Windows R6, chưa thay trang tải hoặc OTA. Yêu cầu gỡ sạch từ Control Panel độc lập Stage70 vẫn mở.


## CHỐT TẠM DỪNG SAU STAGE71 – 29/12/2026

- Tác giả quyết định sử dụng tạm bản hiện có, hoãn sửa tiếp. Không có bản Stage72 đã build, không công bố 1.1.3 hoặc thay feed. R6 là ứng viên Setup 1.1.2 mới nhất đã build và lưu riêng; chưa có nghiệm thu Windows R6. Gỡ sạch trong Setup R5 được tác giả xác nhận OK, mã cleaner R6 giữ nguyên.
- R6 hỗ trợ cài mới và nâng cấp từ 1.1.0/1.1.1 đã xác minh; không tự gỡ sạch bản đang dùng, không ghi đè mù. Bản R6 còn chuỗi cài nền/nâng cấp trung gian. Chờ nhật ký Windows nếu đo lại tốc độ.
- Việc mở lại: Stage72 thiết kế nền cài trực tiếp signed với đầy đủ 55 mục, giữ chức năng, OTA và route nâng cấp bản đã cài, không tạo lịch sử giả, chốt phiên bản mới nếu cần vì một phiên bản phải có inventory nhất quán. Gỡ sạch độc lập qua Control Panel còn mở, giữ bảo vệ OTA. Nghiệm thu Windows thật trước phát hành; khóa PEM không rời máy tác giả. Hồ sơ tạm dừng cùng các liên kết và SHA-256 EXE/source R5/R6 đã lưu trong Drive riêng. Không thay bản tải công khai hoặc kênh OTA.
