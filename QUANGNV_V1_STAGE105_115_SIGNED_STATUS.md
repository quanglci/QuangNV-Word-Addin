# Stage105 — 1.1.5 R11 signed RC

2026-12-31 (Vietnam). Native Stage104 signed Setup returned and verified. Windows fixture tests passed for exact 113→114→115 and 114→115, rollback/retry, same-version repeat, guard, no downgrade, guarded orphan backup, stale catalog and compact transport. Package review PASS. Signed 114→115 patch and prospective feed independently verified with the pinned owner key; tested candidate payload unchanged, 2/55 slots.

The current OTA protocol pins a single canonical release URL per target version, and ordinary deltas authenticate an exact base inventory. Do not publish a competing 113→115 package under the 1.1.5 URL. Preserve 113→114, then 114→115; a single-action 113→115 is available through the full signed Setup. Existing OTA 1.1.4 remains active; 1.1.5 feed has not been activated. Release-asset staging helper prepared; public asset verification and real printer/Word acceptance pending. The Stage100 orphan backup fix is outer Setup only, not an ordinary OTA or installed uninstaller change.

Private signed return, build sources and staging helper preserved on owner Drive. No private PEM or private source in this repository.
