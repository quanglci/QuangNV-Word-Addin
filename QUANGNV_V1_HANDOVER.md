# QuangNV Word Add-in V1 — 1.0.9 R46

**Mốc làm tiếp và bản phát hành hiện tại: L37, ngày 28/12/2026.** Chủ dự án xác nhận cơ bản ổn và yêu cầu công bố EXE. [Tải EXE L37](https://drive.google.com/file/d/1HNViihycpm8WuH_-FbAWuSzld4qtXr-6/view) · [Cẩm nang PDF L37](https://drive.google.com/file/d/1Scm4DwWtp-XBOHOQZZQQReJ6qtb5y4XA/view). Đã xác minh SHA-256 và quyền anyone-reader; link EXE cũ giữ nguyên. Native log chưa nhận, không đánh đồng kiểm tra thực tế của chủ dự án với nghiệm thu độc lập đầy đủ. Bản EXE giữ byte bản TEST đã kiểm thử, tên phát hành bỏ TEST; nhãn TEST nội bộ vẫn còn.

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
