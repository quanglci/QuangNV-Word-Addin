# V1 – 1.0.9 R46 AutoBuild46L22 TEST

Status: transparent PNG export test candidate; native Windows build failed at VBA compile; user acceptance pending. Earlier checkpoints preserved. V2, R47 and OTA unchanged.

## Restore verification — 26/12/2026

Exact L22 source restored with matching ZIP SHA-256 and CRC; 308/308 root manifest and 93/93 build input hashes verified. Re-ran independent offline models: 375 invalid-input cases, 16 watchdog cases, 25 money cases, 60 PNG round-trips and 180/180 light-background decodes passed. Private Drive restoration checkpoint saved. Source bytes unchanged; native Windows build and live acceptance still pending. No new version; current candidate and stable fallback unchanged. V2, R47 and OTA unchanged.

## Native Windows failure received — 26/12/2026

Submitted L22 input hashes 93/93 exact. Native Home/print/Canon and all 12 VBA imports passed. Compile command returned 0 but compile was not verified; build stopped in QNV28_TextTools. GetSelection diagnostic failed with Type mismatch (not the underlying compiler error); source line unavailable. No native QR/PNG, subsequent Word tests or EXE reached. Log and private checkpoint archived; need actual VBE compiler message and selected source line before targeted fix. L22 source unchanged, no new candidate. V2, R47 and OTA unchanged.
