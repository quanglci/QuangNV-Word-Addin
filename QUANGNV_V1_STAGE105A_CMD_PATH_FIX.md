# Stage105A — 1.1.5 OTA staging CMD path correction

2026-12-31 Vietnam. Stage105 incorrectly used the first Python bootstrap argument (the CMD filename) as the output directory, causing FileNotFoundError. Stage105A uses the resolved parent of the actual CMD, not argv or current working directory. The exact already signed 1.1.5 asset and manifest remain unchanged. No PEM, rebuild or live install required.

Offline test of the actual embedded payload under Python isolated mode in different current working directory and Unicode/space-containing target path: two consecutive executions, exact signature validation, outputs beside CMD, report ZIP readback passed using an offline stub publisher. Windows public-asset staging still pending; no feed activation. Corrected source and CMD preserved on the owner-only Drive.
