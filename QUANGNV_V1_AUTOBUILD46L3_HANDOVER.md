# QuangNV Word Add-in V1 1.0.8 R46 AutoBuild46L3 TEST – 25/12/2026

## Base and scope
Exact Auto46L2 source SHA-256 8ba61397145dd9830db40d9498db0150842144eb1d1e4644bd75b33065500ec8. Owner screenshots show L2 installed/running, with UI and workflow enhancements requested; detailed Windows result ZIP not received. Keep owner-confirmed Auto46K stable fallback and Auto46H physical Canon 2900 2/4-copy manual duplex acceptance. Never modify V2/R47/OTA.

## Changes
- Custom template designer: select *only the name* once, editable suggested canonical field Họ và tên after Ông/Bà, add exact repeat matches by default (at least five characters, case sensitive, complete boundaries, non-overlapping, up to existing safe limits), check or uncheck individual occurrences. Short/ambiguous values can be found manually. Each linked key maps to one Excel column.
- Optional defaults: add one person to a unique Nơi nhận block before Lưu in the same cell (or within a bounded non-table block); existing linked recipient is not duplicated. Warn when safe block is missing/ambiguous. Auto-convert adjacent Ông/Bà to one Excel Xưng hô column and preserve upper/lower initial. Only custom generated templates, no source document edits. Original Word/PDF export and layout-preservation logic unchanged.
- Generic separate output naming: auto (department/name or agency), name, organization, explicit Excel header; use old duplicate-safe stem and file writer. Organization field alias Tên cơ quan, name alias Họ và tên. Built-in naming and templates unchanged.
- Removed interactive preview question before merge, preserved native selftests and per-document validations. Purposeful Unicode merge notices and internal Unicode headings with blank native MSForms caption to avoid ANSI title corruption; Windows/Office system picker chrome language depends on host; explicit action label Vietnamese. Separate dark-orange bold warning: Hãy kiểm tra lại nội dung trước khi ban hành! Green success remains.
- Installer: same geometry, FitLines adjusts only the two labels to available width/DPI; success stays one line and sidebar wraps at deliberate phrase boundaries with của Đảng together. Install/uninstall logic untouched. Native wizard fixture checks each planned line at three window sizes.

## Validation
93/93 manifest inputs, 375 rejection cases, all 16 integrated template files byte-identical, 86 build files untouched, 76 legacy merge methods untouched (including apply, Word/PDF writer, built-in read, normalization, output naming collision checks), 967 typed identifier declarations audited, 22 header alias roundtrips. Independent repeat/recipient/honorific model and 16 watchdog cases pass. Nine legacy reference tests (canon46h/f, catalog46c, merge45/44, gttl46, multicopy46e/duplex, mailmerge40_progress) pass. Existing 20 modeless-cycle native fixture retained; added exact repeat selection fixture and synthetic three-name decision, same-cell recipient, no duplication, signature protection, single Xưng hô column, Word/PDF output and name checks. New installer tests integrated into required native selftest. Native VBA compile, actual Windows form/installer layout, Word/Excel/PDF and physical printer tests NOT run in Linux. No EXE yet. User-supplied document not included in source package.

## Build
Close Word/Excel, extract to fresh folder, run TAO_EXE.cmd. Expected QuangNV_Add-in_Setup_1.0.8_R46_AutoBuild46L3_TEST.exe. Return GUI_LAI_R46_Auto46L3.zip or LOI_R46_Auto46L3.zip. Keep previous versions in private Google Drive; update GitHub V1 checkpoint. No GPT Library.

Source archive: QuangNV_R46_AutoBuild46L3_TAO_EXE_TRON_THONG_MINH_TEST.zip
SHA-256: aca0429d04edadc963123c62177ddb6700aeaba83220c905e3f5a82bf77ef96d
Bytes: 39803147
Storage: owner private Google Drive, verified SHA-256/size/parent, not shared. ZIP integrity PASS (167 entries).
