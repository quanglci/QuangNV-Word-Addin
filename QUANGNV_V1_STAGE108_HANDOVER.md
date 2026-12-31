# Stage108 — QuangNV V1 1.1.5 R11 — bàn giao 31/12/2026

Mốc hiện hành: Stage104/R11 Setup + Stage105A staging + Stage107 OTA activation. Owner đã xác nhận bật máy in báo xanh, rút máy in báo đỏ, in bình thường. Native x86/x64 print/COM tests and signed Setup package gates passed. Owner reported that 1.1.4 subsequently received the OTA notification. Completion of the actual OTA transaction on that machine has not yet been reported.

- [Stage107 OTA activation](QUANGNV_V1_STAGE107_OTA_115_ACTIVE.md): 1.1.3 → 1.1.4 active unchanged; 1.1.4 → 1.1.5 active; 1.1.5 idle. The actual raw feed returned HTTP 200 with exact signed bytes. No change to the OTA core/protocol.
- [Stage104 Setup](QUANGNV_V1_STAGE104_R11_SETUP_STATUS.md): only Home DLL and version DOTM slots change. Stage100 guarded orphan backup is outer Setup only; ordinary OTA does not deliver that cleanup or change signed Control Panel uninstaller.
- [Stage105A](QUANGNV_V1_STAGE105A_CMD_PATH_FIX.md): output next to actual CMD, never filename treated as directory.
- Full Setup 1.1.5 RC was built and owner-tested locally. Reported EXE SHA-256 e70cf777d0c0ca0365bb84cfef0b9731be89a1f82e0ae6076fb13cac8fef3a1d, 132933120 bytes. Actual EXE is on owner PC; not independently archived on Drive yet. No public installer download link replaced here.
- All archived source dependencies, signed return files, and latest private handover are verified owner-only in private Drive. No private source, Drive links or keys in this public repo. Maintain all features and rules; V2/R47 untouched. Continue checking actual OTA installation and archive the exact Setup binary, not repeat passed gates.
