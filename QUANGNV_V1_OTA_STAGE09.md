# OTA V1 — Stage09 TEST — 28/12/2026

**ACTUAL ENGINE BYTE-SCOPE REVIEW / CENTER SOURCE TEST / RELEASE HOLD.** 491 files L37 unchanged; L37 official EXE/PDF and links, V2/R47/legacy OTA unchanged. No GPT Library.

- Stage08 owner Windows logs 20/20 native isolated PASS and 71/71 actual read-only L37 audit, default layout Windows x64; raw logs owner-only Drive SHA verified. Not actual update/Word functional regression.
- Center candidate hardened existing schema 2 feed decoder: exact fields, no duplicates/unknown/null/trailing, strict version/hash/URL/signature, official existing pinned public key reused, upgrade compare product 1.0.9; reject L37 EXE as new candidate. One existing Stage04 TEST file changed, two Go files added. No launch/download; release HOLD retained. Go compiler unavailable; new Go tests not compiled/run.
- Python offline review actual approved L37 engine: 38 embedded resources SHA, PE and manifest verified; future OTA-only append gate restricts Center/optional Launcher and exact packager metadata, preserves all other original engine bytes. 10/10 tests PASS incl actual baseline + synthetic in-memory scope/tamper cases; no new executable emitted. 16 source catalog files match L37, not verification of new wrapper binary. Stage01 14/14 regression; L37 491/491 source unchanged.
- Source-only supplemental ZIP `QuangNV_OTA_V1_STAGE09_L37_SOURCE.zip`, 279.042 bytes SHA-256 `204964e576fa8463c55a1911ba79f129d6eda989923e733d07caa0720e25050f`, Drive owner-only SHA readback confirmed. Earlier source archives retained.
- Actual full wrapper candidate, signed package, native peer identity/process/write-scope and integrated rollback are not complete; first bootstrap must be separately built, verified and approved. No official feed activation or EXE release. No changes V2/R47/legacy OTA. 

## Chuẩn bị biên dịch lại — 28/12/2026

- Rechecked 491/491 L37 source and Stage09 source scope; STATIC PASS. Build host Linux x86-64 does not have Go compiler; direct official download connection timed out, no native compiler installed. No compiled EXE emitted.
- Preserved full existing Center TEST source + isolated Linux cross-build script and README as `QuangNV_OTA_V1_STAGE09_BUILD_SOURCE_TEST.zip`, 261540 bytes, SHA-256 `dab870d2c13d6daacbedde2ae2f5a7cc97fee847a823588612d60a772612cc22`; owner-only Drive metadata SHA verified. Bash syntax checked only; build script not executed end-to-end. Requires official Go Linux amd64 archive `go1.27.5.linux-amd64.tar.gz` with published SHA-256 verified before extraction. Linux tests, Windows x86 test compilation and GUI binary cross-compile planned; no execution of Windows test binary until native validation. No changes to L37 installer, original Center source, guide, official EXE/PDF or feeds. RELEASE HOLD.
