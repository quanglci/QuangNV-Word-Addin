# Stage104 — QuangNV Word Add-in 1.1.5 R11

2026-12-31 (Vietnam). Private release candidate; not published.

- Windows R11 candidate return: x86/x64 native tests, two-color printer status policy, print-plan/duplex regression and COM identity audit passed. Live printer on/off and actual print on R11 remain pending.
- Exact two-slot delta from 1.1.4 (Home DLL and Word template version only); 53 other signed slots unchanged.
- Outer Setup source incorporates guarded Stage100 orphan backup cleanup. Existing signed installed Control Panel uninstaller and OTA Center remain unchanged. Ordinary OTA cannot deploy outer Setup changes.
- Source verification: 480 immutable base files, existing 1.1.4 owner signature, Stage104 overlay and input hash readback passed. Windows 1.1.5 signing and installer build/fixture gates pending owner execution. Proposed signed feed is to be held until actual release acceptance and asset verification.
- Do not replace 1.1.4 OTA or activate 1.1.5 before owner acceptance. Preserve the 1.1.3 → 1.1.4 channel for older clients.
- Source and test/build materials are kept in the owner's private Drive. No private key or private source in this repository.
