# Stage107 — QuangNV Word Add-in 1.1.5 OTA activated

2026-12-31 Vietnam. Owner live acceptance: printer powered on showed green; printing worked normally; unplugging the printer showed red. Exact tested R11 candidate and signed Stage104 1.1.5 Setup package review passed. No separate live OTA transaction from Word was witnessed after channel activation yet.

Public canonical asset downloaded and byte-verified (8,982,982 bytes, SHA-256 b7b0435107c6c2513022f48693da2a629b339634089cdb23009e8844e02371fa). Owner-signed prospective feed exact SHA-256 f6ee8ad28d303a2137a79f1fae5a6fe82234bbc61f1019411248bf8f52ca615d. Activate only from/1.1.4.json. Commit 00c7bbad7c0762a1b27ebd432a483560dc62f3c9, blob eeaa3ee6edc95db8967ddbda8a58d3f323ed13a7. Readback byte-for-byte identical to signed manifest.

- from/1.1.3.json remains active → 1.1.4, unchanged blob 033b09aee5e59e04a4e0a0416baf90fd1b9aede7.
- from/1.1.4.json active → 1.1.5, canonical signed asset: https://github.com/quanglci/QuangNV-Word-Addin/releases/download/v1.1.5/QuangNV_V1_FilePatch_1.1.5.zip
- from/1.1.5.json idle disabled with no future release, blob 2926b33b136f7c358d3a0de3023b52bfe1d1c81e.
- Machines 1.1.3 update in two accepted OTA steps; full Setup can install 1.1.5 in one operation. 1.1.0–1.1.2 use full Setup. Outer installer Stage100 cleanup fix does not deploy over ordinary OTA. Signed installed uninstaller remains unchanged. No private key uploaded; all sources saved in private Drive.

Stop/rollback announcement if needed: read current from/1.1.4.json and confirm its exact current blob, then restore its prior disabled schema 3 1.1.4 manifest (blank URL/SHA/signature/notes). This stops new OTA offers; do not downgrade installed 1.1.5 or delete signed assets. Inspect live Word update on one machine for subsequent evidence.
