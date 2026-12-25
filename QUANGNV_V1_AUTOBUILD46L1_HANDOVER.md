# V1 R46 AutoBuild46L1 TEST — 25/12/2026

Auto46K remains the owner-accepted running baseline. Auto46L failed the native VBA compilation gate. Owner returned LOI_R46_Auto46L.zip (SHA-256 5cd9d0a6fa69ccf13ae754ee2f1621e08cfed55340471a4fde035baf7633912a). Native input manifest matched all 93 exact parent source hashes; Canon 2900 native printer checks and import of 12 VBA components passed; compile command remained enabled, diagnostic selected QNV35_MailMerge but did not capture exact compiler message or line.

Auto46L1 is derived from exact Auto46L source (SHA-256 c90d488ff46002bbba14f2d375eabd083b4226b32fbc86e8a3c053130a58d4a8). Fixed VBA reserved parameter name preserve to keepOriginalLayout in Q46LPreview. Added diagnostic markers to build-only Q46LNativeTest and Build.vbs selection diagnostics. No test gates bypassed. No other production functional changes; eight integrated Word/Excel template pairs, mail merge form, print and normalization remain byte-identical to parent (except the indicated generic preview rename). No V2, R47 or OTA changes.

Source archive: QuangNV_R46_AutoBuild46L1_TAO_EXE_FIX_COMPILE_TEST.zip
SHA-256: 3672b17bfafc720d00e049abdef7cffec2388b1a56d8ca34e7cc6e66cccc8c4e
Bytes: 39932753
Storage: owner private Google Drive, uploaded and verified by Drive SHA-256 and size. Original error logs included privately in archive. Static scope and ZIP checks PASS; 785 typed declarations scanned, 93/93 inputs, 375 invalid input cases rejected, watchdog model 16 cases PASS. Native Windows compile, native merge test, EXE and actual installation remain pending. Close Word, Excel and VBE, extract to a fresh directory, run TAO_EXE.cmd. Expected installer QuangNV_Add-in_Setup_1.0.8_R46_AutoBuild46L1_TEST.exe; return GUI_LAI_R46_Auto46L1.zip or LOI_R46_Auto46L1.zip. If failure dialog is visible, capture compiler message screenshot. Do not replace accepted Auto46K until actual test succeeds.

## Owner UI feedback — superseded by Auto46L2

Owner tested installed UI and reported selection, lifecycle Automation 80010007, Vietnamese title and branding issues. Detailed native build result absent. See [Auto46L2](QUANGNV_V1_AUTOBUILD46L2_HANDOVER.md). Auto46K remains stable fallback.
