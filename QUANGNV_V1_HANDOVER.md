# QuangNV Word Add-in V1

## Cẩm nang 1.1.5 – Stage110 · 31/12/2026

- **[PDF cẩm nang 76 trang](https://drive.google.com/file/d/1Scm4DwWtp-XBOHOQZZQQReJ6qtb5y4XA/view)** – thêm 36 hình vào các chương, giữ nguyên 126 liên kết, nội dung OTA và các trang cũ; [checkpoint Stage110](QUANGNV_V1_STAGE110_115_ILLUSTRATED_GUIDE.md). Tài liệu và nguồn lưu riêng, không đổi bản phần mềm.

## Lịch sử cẩm nang 1.1.5 – Stage109 · 31/12/2026

- **[PDF cẩm nang 76 trang](https://drive.google.com/file/d/1Scm4DwWtp-XBOHOQZZQQReJ6qtb5y4XA/view)** – cập nhật cùng ID, 20 chương cũ và phần thực hành mới trang 67–76; [hồ sơ tài liệu](QUANGNV_V1_STAGE109_115_USER_GUIDE.md). Bản Word, PDF và nguồn tài liệu lưu riêng. Không sửa bộ cài, OTA hoặc mã nguồn. Mốc kỹ thuật tiếp tục Stage108 dưới đây.

## Mốc hiện hành — 31/12/2026 · 1.1.5 R11 · Stage108

**OTA 1.1.5 đã phát hành chính thức.** Chủ dự án xác nhận bật máy in báo xanh, rút kết nối báo đỏ, in bình thường. Máy 1.1.4 đã nhận thông báo OTA; chưa có xác nhận cài xong OTA trên máy đó. Full Setup Stage104 đã biên dịch, kiểm thử native Windows và được chủ dự án sử dụng trên máy thật; EXE còn trên máy gốc, chưa sao lưu chính binary lên Drive. Không thay liên kết tải EXE công khai trong mốc này.

- [Bàn giao Stage108](QUANGNV_V1_STAGE108_HANDOVER.md) — điểm tiếp tục duy nhất.
- [OTA Stage107](QUANGNV_V1_STAGE107_OTA_115_ACTIVE.md) — kênh 1.1.3 → 1.1.4 giữ nguyên, 1.1.4 → 1.1.5 hoạt động; 1.1.5 không có bản mới hơn.
- [Stage104 R11 Setup](QUANGNV_V1_STAGE104_R11_SETUP_STATUS.md) · [Stage105A sửa CMD](QUANGNV_V1_STAGE105A_CMD_PATH_FIX.md) · [Quy tắc V1](QUANGNV_V1_RULES.md).
- Mã nguồn và hồ sơ chi tiết của từng mốc đã lưu trên Drive riêng chủ dự án. Bảo toàn các chức năng đã nghiệm thu, UI, bộ gỡ sạch, OTA; không làm lại, không sửa V2/R47. Khi tiếp tục, ưu tiên xác nhận cài OTA thực tế và sao lưu bộ cài EXE đúng hash trước các bước phát triển mới.

**Phần dưới là lịch sử các mốc trước, không phải điểm tiếp tục hiện hành. Các thông tin phát hành cũ chỉ có giá trị tại thời điểm ghi nhận.**

## Mốc phát triển ngày 30/12/2026 · 1.1.3 R8 · Stage92

**Bản thử nội bộ, chưa phát hành 1.1.3.** Chủ dự án xác nhận đã cài và gỡ thành công trên máy thử Windows. R8 tích hợp chức năng Gỡ sạch vào bộ gỡ trong Control Panel. Hồ sơ và mã nguồn R8 được lưu riêng theo [quy tắc V1](QUANGNV_V1_RULES.md).

**Kết quả Ribbon Fix 03 ngày 30/12/2026.** Chủ dự án xác nhận các nút đã hiện lại trên máy Word 16.0 x64 gặp lỗi. Word tự kết nối với tiện ích và yêu cầu nạp Ribbon khi mở bình thường. Công cụ sửa riêng đã được thử trên một máy. Kết quả này chỉ áp dụng cho công cụ sửa riêng.

**Stage93 · 1.1.3 R9 · 30/12/2026.** Đã tích hợp vào mã nguồn bộ cài thử bước kiểm tra kết nối Ribbon dành cho Word 16.x x64. Khi kết nối hoạt động, bước sửa bỏ qua việc ghi đăng ký. Đã lưu riêng mã nguồn và bộ tạo R9, đã đối chiếu nguồn ngoại tuyến. Còn chờ tạo EXE trên Windows, thử máy bình thường, máy gặp lỗi, kiểm tra hoàn tác và gỡ sau sửa. Chưa phát hành R9.

**Stage93 · 1.1.3 R9B · 30/12/2026.** Mã nguồn thử mở rộng kiểm tra Ribbon sang Word 16.x 32-bit và 64-bit trên Windows x86/x64. Bước sửa bỏ qua cấu hình không xác định hoặc xung đột. Đã kiểm tra tĩnh các tệp tham chiếu. Chưa tạo EXE và chưa kiểm thử R9B trên Windows. Cần thử riêng Word 32-bit trên Windows 64-bit, máy đang hoạt động tốt và máy gặp lỗi. Không thay đổi OTA hoặc liên kết phát hành.

Bước tiếp theo của Stage93 là kiểm tra nâng cấp tại chỗ từ 1.1.0, 1.1.1 và 1.1.2 trên Windows, đối chiếu dữ liệu và vị trí cài đặt sau nâng cấp, kiểm tra OTA và khả năng phục hồi khi bị gián đoạn. Kết quả cài và gỡ trên một máy chưa xác nhận các trường hợp này. Không thay đổi liên kết tải hay kênh OTA trong lần bàn giao.

## Lịch sử phát hành

## Phát hành 1.1.0 ngày 29/12/2026

Theo yêu cầu của chủ dự án, đã thay EXE tại liên kết tải hiện hành bằng đúng P33 đã được xác nhận cài thành công, không nhấp nháy, hiển thị đúng 1.1.0. Đã lưu riêng EXE L37 để phục hồi. [Tải phần mềm](https://drive.google.com/file/d/1HNViihycpm8WuH_-FbAWuSzld4qtXr-6/view) · [Cẩm nang 69 trang](https://drive.google.com/file/d/1Scm4DwWtp-XBOHOQZZQQReJ6qtb5y4XA/view). Giữ nguyên hai ID, xác nhận quyền đọc công khai và đối chiếu SHA-256.

- QuangNV_Word_Add-in_1.1.0.exe `23b3fb256006847a994f7a45fd60c3de571cd095d94dbeecd90040bbcd3a8390`
- QuangNV_Cam_nang_1.1.0.pdf `ffaa133e5850fb3195a403c0f969a5304e475ce7f119ddb98915de27b72d55d3`
- Cẩm nang bổ sung cài đặt, OTA và xử lý sự cố ở trang 67–69. Bản Word và nguồn lưu riêng.
- Hai chữ ký OTA của thành phần nhúng đã xác minh. EXE chưa ký Authenticode. Chưa thử trên máy hoàn toàn mới hoặc phát gói vá 1.1.1 thật. Kênh V1 tiếp tục ở trạng thái chờ.

[Nhật ký OTA và nghiệm thu](QUANGNV_V1_OTA_STAGE15.md)

## Lịch sử L37 và các mốc trước

**Bản phát hành trước đây: L37, ngày 28/12/2026.** Chủ dự án xác nhận cơ bản ổn và yêu cầu công bố EXE. [Liên kết EXE hiện hành](https://drive.google.com/file/d/1HNViihycpm8WuH_-FbAWuSzld4qtXr-6/view) · [Cẩm nang hiện hành](https://drive.google.com/file/d/1Scm4DwWtp-XBOHOQZZQQReJ6qtb5y4XA/view). Đã xác minh SHA-256 và quyền anyone-reader; link EXE cũ giữ nguyên. Native log chưa nhận, không đánh đồng kiểm tra thực tế của chủ dự án với nghiệm thu độc lập đầy đủ. Bản EXE giữ byte bản TEST đã kiểm thử, tên phát hành bỏ TEST; nhãn TEST nội bộ vẫn còn.

**Cẩm nang:** 66 trang, 20 chương, 3 trang phụ lục, 91 liên kết nội bộ và 3 liên kết ngoài; Word/PDF gốc lưu riêng. L35 fallback lưu riêng nguyên EXE, PDF L35 vẫn truy cập theo link phiên bản cũ.

## Hồ sơ hiện hành
- [Checkpoint L37 đã phát hành](QUANGNV_V1_AUTOBUILD46L37_HANDOVER.md)
- [Checkpoint L36 TEST](QUANGNV_V1_AUTOBUILD46L36_HANDOVER.md)
- [Checkpoint L35 đã nghiệm thu](QUANGNV_V1_AUTOBUILD46L35_HANDOVER.md)
- [Mốc mới nhất và SHA-256](QUANGNV_V1_LATEST.json)
- [Cẩm nang sử dụng](QUANGNV_V1_USER_GUIDE.md)
- [Quy tắc phát triển V1](QUANGNV_V1_RULES.md)
- [Checkpoint L34 TEST](QUANGNV_V1_AUTOBUILD46L34_HANDOVER.md)
- [Checkpoint L33](QUANGNV_V1_AUTOBUILD46L33_HANDOVER.md)

## Lịch sử đầy đủ trước L35
[Đọc nguyên văn hồ sơ bàn giao lịch sử V1](https://github.com/quanglci/QuangNV-Word-Addin/blob/a303e294b7d5c4e2ca906c73e65822640a2eabaf/QUANGNV_V1_HANDOVER.md). Bản lịch sử được giữ nguyên tại commit cố định; file này là đầu mối luôn trỏ đến checkpoint mới nhất. Kho đầy đủ mã nguồn từng phiên bản và hồ sơ riêng ở Google Drive của chủ dự án; không công khai ZIP nguồn.

## Kỷ luật phát triển
Tiếp tục từ checkpoint gần nhất; không làm lại từ đầu, giữ chức năng đã ổn định, kiểm tra hồi quy, lưu đủ mã nguồn, đồng bộ Word/PDF; phân biệt bản TEST và bản được nghiệm thu. Chưa sửa V2, R47 hoặc OTA. Không lưu GPT Library.

## OTA V1 — mốc riêng 28/12/2026
Chủ dự án đã yêu cầu tiếp tục phát triển OTA V1. [Checkpoint giai đoạn 01](QUANGNV_V1_OTA_STAGE01.md): khôi phục nguồn L37, xác minh lại EXE và nguồn tham chiếu OTA; tạo endpoint schema 2 riêng `ota-baseline-v1/latest.json` ở trạng thái **enabled=false**, raw URL đã đọc lại, không có asset/chữ ký phát hành. 14 kiểm thử gate offline đạt. Mã nguồn đầy đủ lưu Drive riêng và SHA-256 xác minh. L37 vẫn là bản phát hành, chưa OTA thực tế; chờ Windows và khắc phục tương thích installer/receipt rồi ký và nghiệm thu. V2/R47/legacy OTA giữ nguyên, không GPT Library.

### OTA V1 – giai đoạn 02
[Checkpoint giai đoạn 02](QUANGNV_V1_OTA_STAGE02.md): ảnh chủ dự án xác nhận bước kiểm tra phiên bản hoàn tất, chưa phát hành bản OTA. Đã xác định sai lệch nhãn sản phẩm và version kỹ thuật 1.0.8; mã ứng viên nhận diện L37 và kiểm thử offline lưu đầy đủ Drive riêng, SHA-256 đã xác minh. Chưa biên dịch/chưa tích hợp vào Center hiện hành. Feed tiếp tục tắt; L37, link EXE/PDF, V2/R47/OTA legacy giữ nguyên.

### OTA V1 – giai đoạn 03 TEST
[Checkpoint giai đoạn 03](QUANGNV_V1_OTA_STAGE03.md): 23 test giao dịch OTA cô lập Linux đạt, chạy lại 14 test Stage01 và 7 test Stage02; 491 tệp nguồn L37, 38 tài nguyên EXE, 16 mẫu trộn nguyên vẹn. Toàn bộ nguồn và bộ kiểm thử Windows riêng đã lưu Drive owner-only, SHA xác minh. Đã nhận log Windows 15/15 ca TEST cô lập đạt và xác minh đúng L37 (receipt kỹ thuật 1.0.8); chưa thử cài OTA thật. Nguồn chính xác bị chặn truy cập, không vượt cảnh báo. Giữ RELEASE HOLD, không sửa feed hoặc L37/V2/R47/OTA legacy, link và cẩm nang giữ nguyên.

**Cập nhật kết quả Windows 28/12/2026:** log gốc của chủ dự án lưu Drive riêng, SHA-256 xác minh; xem [kết quả giai đoạn 03](QUANGNV_V1_OTA_STAGE03.md#kết-quả-windows-của-chủ-dự-án--28122026). Đây không phải native log biên dịch EXE L37. Cần source sạch khớp Center/Launcher/FullSetup và hoàn tất kiểm thử tích hợp trước nghiệm thu; kênh vẫn tắt.

### Khôi phục nguồn OTA ngày 28/12/2026
[Hồ sơ khôi phục nguồn](QUANGNV_V1_OTA_SOURCE_RECOVERY.md): tìm được FIX13 R1 Source Milestone chứa Go/OTA_Center có bằng chứng output SHA trùng binary L37; FIX11 R1 ghi nguồn Launcher và hash khớp. Cả ba kho lịch sử độc lập kiểm CRC/inventory 310 mục đạt, lưu Drive riêng. Không cần chủ dự án tải lại; FullSetup chính xác 1.0.8/L37 vẫn cần đối chiếu. Chưa biên dịch/chưa tích hợp, bản L37 và feed tắt giữ nguyên.

### OTA V1 — giai đoạn 04 TEST
[Checkpoint giai đoạn 04](QUANGNV_V1_OTA_STAGE04.md): ứng viên Center đọc-only tách riêng, nhận diện L37 đúng qua SHA/receipt, khóa mọi tải/cài đặt; thêm bộ audit Windows 60 mục dựa trên 55 thành phần thật của L37. Chạy lại 14+7+23 test offline đạt; log Windows Stage03 15/15; 491 file L37 nguyên byte. Phát hiện wrapper từ chối OTA trực tiếp và thiếu hoàn nguyên bao ngoài sau engine commit. Chưa build/chạy Windows Stage04 hoặc nghiệm thu OTA thực tế. ZIP toàn bộ nguồn và bộ TEST riêng đã lưu Drive owner-only, SHA xác minh. L37, V2/R47, legacy OTA, link EXE/PDF và cẩm nang không đổi; feed V1 tắt, không GPT Library.

### OTA V1 — giai đoạn 05 TEST
[Checkpoint giao dịch hoàn nguyên](QUANGNV_V1_OTA_STAGE05.md): prototype journal bao cả engine/wrapper, 55 tài nguyên thật L37 (44.240.106 byte) dùng làm dữ liệu TEST, 78 mục và 2 trạng thái thư mục; 32 nhóm test Linux PASS gồm ngắt tiến trình thật và hoàn nguyên từ journal, không mở Word/cài thật. Source Registry snapshot TEST Windows đã viết, chưa biên dịch/chạy native. Chạy lại 14+7+23 PASS, 491 tệp L37 nguyên byte. Scope review chưa chứng minh write-set chính xác của engine 1.0.8; tiếp tục RELEASE HOLD đến khi tích hợp native và kiểm hồi quy đủ. Toàn bộ Stage05 và lịch sử trong ZIP Drive owner-only, SHA xác minh. L37, link EXE/PDF, V2/R47/legacy OTA/cẩm nang giữ nguyên; feed V1 tắt, không GPT Library.

### OTA V1 — giai đoạn 06 TEST
[Checkpoint native coordinator và handoff](QUANGNV_V1_OTA_STAGE06.md): mã C# journal/snapshot/file/Registry TEST, scope 55 target L37 bằng dữ liệu inert; 13 ca Windows dự kiến chưa build/chạy. Handoff Linux 23/23 PASS với schema/chữ ký TEST, nonce, readiness/consent, recheck package/process-state input; không launch. Hồi quy 14+7+23+32 PASS, 491 tệp L37 nguyên byte. Cần native log và exact engine 1.0.8/write-set trước tích hợp thật. Full source/histories Stage06 và bộ Windows source TEST đã lưu Drive owner-only, SHA xác minh. L37, link EXE/PDF, cẩm nang, V2/R47/legacy OTA giữ nguyên, feed V1 tắt, không GPT Library.

**Kết quả Windows Stage06 28/12/2026:** đã nhận `KET_QUA_OTA_STAGE06_WINDOWS.txt` của chủ dự án, 13/13 ca PASS (ngắt tiến trình, hoàn nguyên file/Registry, lỗi backup/unknown state và ngoại lệ). Log 327 byte lưu Drive owner-only, SHA-256 xác minh `4ccbb0bf553caba107828a1469f73f352017794be98ba1b859dc1231a2b19515`; [chi tiết](QUANGNV_V1_OTA_STAGE06.md#kết-quả-windows-của-chủ-dự-án--28122026). Đây là fixture TEST, không phải log build hoặc OTA/Word thật. Giữ nguyên ZIP nguồn Stage06 và L37; cần exact source-only engine FullSetup 1.0.8 và tích hợp/hồi quy native trước nghiệm thu. RELEASE HOLD, không thay link, V2/R47 hoặc feed OTA.

### OTA V1 — giai đoạn 07 TEST
[Checkpoint khôi phục FullSetup 1.0.8](QUANGNV_V1_OTA_STAGE07.md): chủ dự án gửi source Compact ZIP, kiểm đủ 144/144 SHA manifest và hồ sơ lịch sử khớp. 38/38 tên engine khớp L37, 33 payload byte-identical, 5 nâng cấp giữ nguyên L37. Đối chiếu source/wrapper/PE và phạm vi 55 target + Registry/receipt/layout; chưa tái build engine lịch sử. Planner TEST 16/16 PASS, khóa fingerprint và cấm thay 52 target ngoài OTA ở ứng viên đầu tiên. 491 tệp L37 nguyên byte; Stage06 native log 13/13 trước đó. Stage07 source-only toàn bộ source nhận được lưu Drive owner-only, SHA `f62379bfba0c8102aeaf63e3143e67950fdc215845aac4f498ce9312551fa242`; archive Stage06 đầy đủ lịch sử giữ nguyên. Bước sau tích hợp native có journal/authenticated handoff và hồi quy Word thật, chưa build/đóng gói/phát hành. RELEASE HOLD, feed V1 tắt, V2/R47/legacy OTA/link/cẩm nang không đổi, không GPT Library.

### OTA V1 — giai đoạn 08 TEST
[Checkpoint native bridge Stage08](QUANGNV_V1_OTA_STAGE08.md): signed handoff native source TEST nối journal Stage06, nonce/ticket two RSA SHA-256 checks, worker self-launch và inert package chỉ 3 OTA target, 52 target khác giữ nguyên; 20 native ca **chưa chạy**. Audit L37 read-only, 65/71 mục tùy bitness, đúng versioned Center và COM scope. Static PASS, 83/83 offline regression, 491 L37 file nguyên byte. Stage08 full supplemental source và Windows TEST ZIP lưu Drive owner-only SHA xác minh, histories Stage06/07 không đổi. Chờ hai log Windows, actual integration/pinned key/Word regression và duyệt EXE; release HOLD, feed disabled, L37/link/cẩm nang/V2/R47/legacy OTA nguyên vẹn, không GPT Library.

**Windows Stage08 28/12/2026:** chủ dự án gửi đủ hai log, handoff native 20/20 PASS và audit L37 thực tế layout DEFAULT, Windows 64-bit 71/71 PASS, 0 FAIL. Log gốc lưu Drive owner-only, hash xác minh (`33308475f43e3b1d5fbfaace81ea2624a58994a89d35a9b2577708e811ec8881`; `cf8f2c7ce76d0333041f2f23c5dbe14ec77409fe9ba5366e80ccb345135ce961`). [Checkpoint Stage08](QUANGNV_V1_OTA_STAGE08.md#kết-quả-windows-của-chủ-dự-án--28122026). TEST fixture + read-only audit, chưa actual installed OTA/functional regression. Release HOLD, không sửa L37, feed, EXE/PDF link, V2/R47/legacy OTA hoặc cẩm nang.

### OTA V1 — giai đoạn 09 TEST
[Checkpoint Stage09](QUANGNV_V1_OTA_STAGE09.md): xác minh trực tiếp 38 resource engine L37 và byte-scope gate chỉ Center/optional Launcher, 10/10 static tests (in-memory fixture, không ra EXE) PASS, 16 catalog source match, Stage01 14/14 PASS. Center TEST strict schema2 parser sử dụng official pinned key, product 1.0.9, chặn URL/schema/version sai, HOLD; chưa compile Go. 491 L37 source nguyên byte. Stage09 full supplemental source lưu Drive owner-only, SHA `204964e576fa8463c55a1911ba79f129d6eda989923e733d07caa0720e25050f`; Stage08 logs 20/20 + 71/71 đã lưu riêng. Còn actual signed full wrapper/native application/Word regression và approval; không kích hoạt OTA hoặc thay EXE/PDF/cẩm nang/V2/R47/legacy OTA, không GPT Library.

**Chuẩn bị biên dịch lại Stage09 — 28/12/2026:** 491/491 L37 nguyên vẹn; môi trường Linux thiếu Go, tải SDK trực tiếp bị giới hạn. Đã lưu ZIP toàn bộ Center TEST source + script biên dịch chéo độc lập, `QuangNV_OTA_V1_STAGE09_BUILD_SOURCE_TEST.zip` SHA-256 `dab870d2c13d6daacbedde2ae2f5a7cc97fee847a823588612d60a772612cc22` trên Drive owner-only, SHA xác minh. Chờ SDK Go Linux amd64 chính thức; chưa ra EXE, không phát hành, nguyên trạng các chức năng L37 và feed. [Checkpoint](QUANGNV_V1_OTA_STAGE09.md).

**Biên dịch thành công OTA Center Stage09 TEST — 28/12/2026:** Go 1.27.5 chính thức SHA xác minh; 19 nhóm + 55 subtest Go Linux PASS (0 FAIL/SKIP); Windows x86 go vet + cross-compile PASS, chưa chạy native. Actual standalone EXE SHA `cbb3d7aff4d2f1f021b673f099cb429bfa9005764afa5909e89b07eaa090685f`, không phải bộ cài. Kit Windows độc lập và source/build log lưu Drive owner-only SHA xác minh. [Checkpoint Stage09](QUANGNV_V1_OTA_STAGE09.md). Chờ log native TEST + ảnh cửa sổ; không cài đè L37 (491/491 source nguyên vẹn), không phát hành/cập nhật feed, không đổi link EXE/PDF/cẩm nang/V2/R47/legacy OTA, không GPT Library. Còn full signed wrapper/production rollback/Word regression.

**Windows Stage09 28/12/2026:** đã đối chiếu log chủ dự án, cả hai EXE SHA PASS; 71/71 L37 trước và 71/71 sau giống hệt, Windows x64 DEFAULT, 0 FAIL. Go native 20 nhóm PASS, 53 subtest PASS, 2 SKIP do Windows không cấp symlink (Linux đã PASS), ABI Windows PASS; process Center exit 0, screenshot chưa nhận. Raw log Drive owner-only SHA `2d77da53e9aeb84c8a195811aa4d49d4ecd26736ab90a0a0af68bd6b7fba00c6` xác minh. [Checkpoint Stage09](QUANGNV_V1_OTA_STAGE09.md). TEST độc lập, read-only; chưa actual update/Word functional regression; L37, V1 feed tắt, EXE/PDF/link/cẩm nang/V2/R47/legacy OTA giữ nguyên, không GPT Library. Tiếp theo tích hợp gói cài thử và giao dịch cập nhật/rollback thực tế có giới hạn; chỉ phát hành sau nghiệm thu.

### OTA V1 — giai đoạn 10 TEST
[Checkpoint Stage10](QUANGNV_V1_OTA_STAGE10.md): **actual** Stage09 Center EXE được tích hợp vào bản sao exact engine L37, 37/38 resource còn lại nguyên byte, engine metadata scope gate PASS, 11/11 offline tests PASS, 491/491 L37 source unchanged. Internal raw engine .bin SHA `9c24a003cb3d07840b744ebcc93d63bf4ad065dc550112d1b40ab01d426bb182`, không chạy/cài/phát hành. Native TEST runner dùng 55 tệp thật và 2 receipt đọc từ nền L37 DEFAULT, sao chép vào TEMP NTFS, chỉ thay Center và receipt center_sha256 trong bản sao, reuse journal Stage08; 10 ca Windows chưa compile/chạy, trước/sau audit 71 mục. Không ghi Registry/cài thật. Source/Windows TEST/internal engine archive Drive owner-only SHA xác minh. Chờ log; chưa production signed wrapper/actual update/Word regression. RELEASE HOLD, feed tắt, L37/EXE/PDF/cẩm nang/V2/R47/legacy OTA nguyên vẹn, không GPT Library.

**Windows Stage10 28/12/2026:** 10/10 native real-payload fixture PASS, native exit 0, đúng 71/71 mục audit L37 trước và sau giống hệt, 0 FAIL; rollback sau lỗi/gián đoạn và từ chối SHA/DOTM sai đạt. 55 tệp + 2 receipt thật chỉ đọc rồi clone; original 57 byte readback unchanged theo log. Log gốc Drive owner-only SHA `d34f5b2ba5c422ff46d765583caffecfda7a9208143fcf42cf57018ca9ef9ecf` xác minh. [Checkpoint Stage10](QUANGNV_V1_OTA_STAGE10.md). TEST fixture đã chạy native, không actual install; tiếp theo production integration/signing/rollback startup/Word regression, giữ L37 và V1 feed tắt, link/cẩm nang/V2/R47/legacy OTA giữ nguyên; không GPT Library.

### OTA V1 — giai đoạn 11 TEST (28/12/2026)
[Checkpoint Stage11](QUANGNV_V1_OTA_STAGE11.md): thêm luồng tải/xác minh package từ manifest schema 2 với khóa RSA public hiện hữu, HTTPS allowlist, giới hạn 256 MiB, SHA-256 đọc lại, PE, kiểm tra lại manifest trước/sau tải. Chỉ download TEST sau hành động người dùng và xác minh L37/manifest; dọn tệp tạm, không chạy bộ cài. 21 nhóm/83 ca con Go Linux PASS, gồm 28 ca mới và actual compiled Stage09 PE bằng HTTP giả lập/khóa TEST; Go vet, Windows x86 cross-compile PASS; actual Center SHA `7925a52b75bbbe7c70da989c48312b199cc58decd44bdd24f61fba53c7b744e9`. 491/491 L37 unchanged. Full baseline+Stage11 source+reference Stage10+build evidence ZIP SHA `63ce836d5cf393a066c19974830678376a31fcdcd218fb4c18ffece78ed349a4` Drive owner-only đã đọc lại SHA. Chưa native Stage11, chưa download chính thức, chưa production signed wrapper/rollback/cài thực tế; không yêu cầu chạy lại Stage08-10. Tiếp theo authenticated handoff và wrapper transaction, ký bằng khóa owner-held tương ứng public key, kiểm thử Word thực tế rồi chờ chủ dự án phê duyệt phát hành. RELEASE HOLD, V1 feed tắt, không thay đổi L37/link/cẩm nang/V2/R47/legacy OTA, không GPT Library.

### OTA V1 — giai đoạn 12 TEST (28/12/2026)
[Checkpoint Stage12](QUANGNV_V1_OTA_STAGE12.md): ghép actual Stage11 Center vào đúng engine L37, 37/38 tài nguyên khác nguyên byte, engine .bin SHA `4faa15d5f169371a07f0bd6f8105f5fdf49ba7c72a888693233f48eab2cc82b3`. Tải lại outer L37 được phê duyệt SHA `ddf0db63a95587de7dab2c5dc442b56cc536629221ea80d4b2f2ed41176b0fdd`; trích chính xác 18 tài nguyên gồm engine, 16 catalog, uninstaller SHA `f5816ac9ccb3e9c76c2b7c6c877d3acaf049206769f8afc7859d5b49556b0947`. Wrapper source copy thêm guarded --ota-preflight đọc-only, RSA pin, self-SHA, 55 asset + 2 receipt, default/custom verified mapping; compile recipe HOLD, không chạy/cài, chưa compile C# native. Go wire và công cụ ký local owner (khóa riêng chưa xác minh) 2 nhóm/3 subtests Linux PASS, Windows x86 cross-compile PASS; 8 offline tests PASS, 491/491 L37 unchanged. Full source ZIP SHA `c0e17297ea785a4574d2f3064c520b1538f7420b3598b0fff83ca0d1a0be6293`, actual build inputs internal ZIP SHA `b32cbb251222ebf819d1538a01cd83ecd593e5f54e72015fbf6a7918d88ffd17`, Drive owner-only đã đọc lại SHA. Chưa có C# outer EXE, chưa signed release, chưa actual authenticated apply/production rollback/Word regression. Tiếp theo transaction cài có phạm vi rõ, đóng gói Windows, native kiểm thử rồi nghiệm thu; không lặp Stage08-10. RELEASE HOLD, V1 feed tắt, L37/link/PDF/cẩm nang/V2/R47/legacy OTA nguyên vẹn, không GPT Library.

### OTA V1 — giai đoạn 13 TEST (28/12/2026)
[Checkpoint Stage13](QUANGNV_V1_OTA_STAGE13.md): actual Go two-file bootstrap transaction chỉ versioned Center (exact Stage11 SHA `7925a52b75bbbe7c70da989c48312b199cc58decd44bdd24f61fba53c7b744e9`) + installed.json center_sha256; 54 asset khác + template receipt + marker được audit, giữ technical 1.0.8. Journal backup flush, canonical intent bound to exact paths, Win32 ReplaceFileW + MoveFileExW, commit/restore markers, recovery known before/after, fail closed, Windows process/installer locks & read-only ARP gate, DEFAULT NTFS only. Linux 4 nhóm/26 ca con PASS (16 actual child exits; 55 asset thật + receipt mẫu), 491/491 L37 source không đổi. Windows x86 go vet/test cross-compile PASS; native chưa chạy. Native TEST EXE SHA `1ad8be7ca840ec7eb4ebd83d1f5d285d0a647db42450c5fe37c8d42fb5f7a879`, test kit Drive SHA `9aba5ecc3d2c16562634b12456cc5a9d76e2b24d4275052d56dc6f78583a6c44`, full source ZIP SHA `20cfb8118d28d6c602aafd533f9d338312a31b923004899b4d6084cbb88fe6e5` owner-only SHA readback verified. Giao native kit TEST đã compile, đọc L37 71 mục trước/sau và chỉ ghi TEMP clone; chờ `KET_QUA_OTA_STAGE13_WINDOWS.txt`. Internal pilot .bin chỉ lưu riêng, không trong kit, no use/release. Chưa signed package/actual live bootstrap/automatic launcher recovery/full install/functional Word regression; giữ L37, V1 feed tắt, V2/R47/legacy OTA/EXE/PDF/link/cẩm nang nguyên trạng, không GPT Library.

### OTA V1 — Stage14 TEST (28/12/2026)
[Trạng thái Stage14](QUANGNV_V1_OTA_STAGE14.md). Đã đánh giá kết quả Stage13; tiếp tục kiểm thử cài đặt và khôi phục OTA có kiểm soát. Chưa nghiệm thu OTA; giữ nguyên L37, V1 feed chưa kích hoạt, không thay đổi bản phát hành, V2/R47/cẩm nang/legacy OTA. Hồ sơ chi tiết và mã nguồn lưu riêng cho chủ dự án.
