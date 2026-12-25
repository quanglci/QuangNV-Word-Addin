# QuangNV Word V1 1.0.8 R46 AutoBuild46L6 TEST — 25/12/2026

Base exact Auto46L5 full source SHA-256 66b84b430a99e97797e9e99446401371ca312d837cc7c25e64971683729571d2. Stable fallback Auto46K (owner confirmed OK). L4 owner screenshot proves successful 4/4 GTTL and Vietnamese native title. L5 native results have not been received.

Owner requires feature dialog titles to show only their purpose, without repeated product branding, including Xóa màu soát lỗi (current Ribbon label), Tạo mã QR and Số tiền bằng chữ. Also mandatory rule for all future V1 feature dialogs; see QUANGNV_V1_RULES.md.

- Seven notification call sites across three features use new opt-in TT_ThongBaoTheoTieuDe; full Unicode text, exact purpose caption. No duplicate internal title. Shared QNV_DocTypeForm added opt-in rendering only: native caption verified with same-thread MSForms class + instance token, Unicode default procedure fallback without hooks/subclass, then native Unicode message box if title cannot be applied. Existing legacy notifications and other dialogs retain old behavior. Removed unnecessary product branding in one clear-proof notice. Successful QR, money and clear-proof remain silent as before.
- 85/94 build-directory files identical, including every template file (8 Word/Excel pairs), all printing and merge modules, L5 timer/progress/result, GTTL, Word/PDF and installer logic (installer/build version strings incremented only). Legacy methods retained: Module1 1027; text tools 28; shared form 10. Changed execution lines in clear-proof/QR/money are notifications and caption selection only. 93/93 hashed inputs, 375 rejected invalid-input cases; static scope and identifier checks pass; money 25 cases, QR 7 inputs + 160 capacity/mask cases; watchdog 16, Canon/multicopy/catalog/GTTL/merge45/progress reference tests pass. Historical Auto41 exact-source comparison to Auto40 fails equally on L5 and L6 because the merge source evolved; no change to that test, native gate retained.
- Added three native modeless caption and layout checks within existing QNV28_SelfTest; builder gates unchanged. Windows VBA compilation and actual dialogs remain pending, no EXE generated in this Linux session. No V2/R47/OTA edits.

Close Word/Excel, extract fresh, run TAO_EXE.cmd, expected QuangNV_Add-in_Setup_1.0.8_R46_AutoBuild46L6_TEST.exe; send GUI_LAI_R46_Auto46L6.zip or LOI_R46_Auto46L6.zip. Test no-selection/invalid content for QR and money, clear proof on an unmarked document; verify exact Vietnamese caption and no duplicate inner title; then check correct data operations and L5 result timer. Keep full source in owner Drive, V1 GitHub handover/rules; no GPT Library.

Source archive: QuangNV_R46_AutoBuild46L6_TAO_EXE_TIEU_DE_TEST.zip
SHA-256: 2f8d0a8190c595ac08952cad378d7e741c0af049aa0c825eb157555b0a77f14f
Size: 39825716 bytes. Google Drive checksum/size and private owner-only visibility verified. Full source saved; no GPT Library. No private Drive link in GitHub.
