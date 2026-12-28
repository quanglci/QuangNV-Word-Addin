# OTA V1 — Giai đoạn 06 (TEST) — 28/12/2026

**Nền phát hành bất biến 1.0.9 R46 L37. RELEASE HOLD.** Không sửa L37, V2/R47, legacy OTA, link EXE/PDF hay cẩm nang. Không GPT Library.

## Mã nguồn mới
- Coordinator C# native TEST: mutex riêng, snapshot trước/sau SHA, index hash, append-only journal chain với active slot ghi trước mutation; File.Replace/Move, Flush(true), kiểm link-count/reparse và readback. Journal pending không phải commit. Hoàn nguyên nếu chưa commit; backup/unknown state thì dừng an toàn.
- Registry participant TEST chỉ dùng key ngẫu nhiên HKCU Software, marker/token, 7 leaf/view. Snapshot typed subtree/key vắng, partial active slot chỉ chấp nhận subset của before/after đã xác minh. Không truy cập key Office/QuangNV đang cài.
- Native fixture lấy đúng tên 55 target L37, 9 receipt/marker/record, Registry TEST; nội dung text inert, không chạy payload. 13 ca Windows dự kiến (self-worker thoát tại các checkpoint và recovery). Chưa build/chạy native; không tương đương Word install, mất điện, ACL hoặc true junction/Registry aliases.
- Prototype handoff Linux: schema 2/RSA canonical Stage01, chữ ký TEST, consent/readiness/baseline, session HMAC, nonce một lần, TTL 120 giây, recheck process-state input và package/manifest; chống replay, tráo gói, symlink/hardlink. Chỉ trả bytes fixture, không launch. Production handoff luôn HOLD. Readiness/process-state là input TEST, không phải bằng chứng Windows thực tế.
- Hợp đồng tích hợp wrapper: kiểm chữ ký và scope, khóa, đóng Word tự nguyện, authenticated IPC, journal bao ngoài engine/wrapper, xác minh toàn bộ trước commit. Wrapper L37 vẫn không nhận OTA trực tiếp; không gọi engine riêng để bỏ qua wrapper.

## Kết quả
- 23/23 handoff test PASS; kiểm tĩnh native source/scope PASS (không phải compiler hoặc runtime).
- Chạy lại Stage05 32/32, Stage01 14/14, Stage02 7/7, Stage03 23/23 PASS. Stage04 kiểm tĩnh PASS; 491 tệp source L37 byte-exact. Windows Stage03 log 15/15 trước đó, không tính là Stage06.
- Còn thiếu build/run Windows Stage06, chính xác toàn bộ source/write-set engine 1.0.8, native handoff + rollback trên Word thật, NTFS default/custom, ACL/Registry views, power loss, hồi quy chức năng. Không ký/phát hành/enable OTA khi chưa đủ.

## Lưu nguồn
ZIP Stage06 chứa toàn bộ Stage05 nguyên vẹn (lịch sử Stage01–05 và nền L37), native source, handoff, test/log và tài liệu. Google Drive owner-only, SHA-256 `e961f492494a3d4f7247e193c4e3bcb02e5ac119f168fad9d5184a7d86093c81`. Bộ Windows TEST source-only riêng SHA-256 `1f8b24be0505a240791c48fac61049a7ff9ce79fdc4e8fbc75180d1b9bde9eff`. Không công khai source hoặc EXE mới. Feed V1 giữ disabled, blob `f1d73a36710d362634db0b307ebcc027bf6dc38c`; legacy/index không đổi.

**Bước tiếp:** build + chạy bộ native TEST trên Windows/VM NTFS qua script .NET Framework (không cài Word hoặc QuangNV). Nhận log thực tế và xử lý lỗi; tiếp tục lấy exact engine source sạch và tích hợp có khóa/rollback rồi nghiệm thu. Không vượt cảnh báo Drive, không thay engine hiện hành bằng lịch sử.

## Kết quả Windows của chủ dự án — 28/12/2026

Đã nhận log gốc `KET_QUA_OTA_STAGE06_WINDOWS.txt` (327 byte): **NATIVE_OUTER_TEST_PASS=13**. 13/13 ca báo PASS:

```
PASS successful_transaction
PASS after-engine
PASS mid-catalog
PASS before-commit
PASS after-commit
PASS file-temp
PASS journal-commit
PASS registry-delete
PASS rollback-registry-delete
PASS rollback-file-temp
PASS corrupt_backup_hold
PASS unexpected_change_hold
PASS exception_rollback
NATIVE_OUTER_TEST_PASS=13
```

Log gốc lưu Google Drive riêng chỉ chủ sở hữu, SHA-256 nhận từ Drive khớp file nhận: `4ccbb0bf553caba107828a1469f73f352017794be98ba1b859dc1231a2b19515`. Kết quả này cập nhật trạng thái native Stage06 từ dự kiến/chưa chạy sang **owner-reported TEST PASS**. ZIP nguồn và KIT đã lưu trước đó giữ nguyên byte và SHA; không thay mã nguồn.

Phạm vi bằng chứng: fixture cô lập Windows, file inert theo 55 tên target L37 và Registry TEST dưới key ngẫu nhiên; không phải log build độc lập, không chạy payload cập nhật thật, không cài QuangNV/Word, không chứng minh xử lý mất điện thật/ACL/junction hoặc write-set engine thực tế. Chưa nghiệm thu OTA phát hành.

Bước tiếp: đối chiếu source-only sạch và đầy đủ của FullSetup engine 1.0.8 dùng trong L37; không dùng source lịch sử không khớp, không vượt cảnh báo tải Drive. Sau đó triển khai handoff/rollback tích hợp, kiểm build native, kiểm hồi quy Word, cài đặt/gỡ cài đặt và khôi phục trước khi chủ dự án duyệt EXE. **RELEASE HOLD**; không bật feed V1, không thay đổi link chính thức L37, V2, R47, legacy OTA hoặc cẩm nang.

