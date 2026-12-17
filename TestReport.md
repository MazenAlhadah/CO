| ID / Purpose | Lookup Table | Encoded Indices | Decoded Values | Byte Offsets | Total |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **T01 — Normal** | 10, 20, 30, 40, 100, 200, 300, 65535 | 7, 0, 3, 7, 1, 2 | 65535, 10, 40, 65535, 20, 30 | 14, 0, 6, 14, 2, 4 | 131170 |
| **T02 — All zero** | 0, 0, 0, 0, 0, 0, 0, 0 | 0, 0, 0, 0, 0, 0 | 0, 0, 0, 0, 0, 0 | 0, 0, 0, 0, 0, 0 | 0 |
| **T03 — Maximum accumulation** | 65535, 65535, 65535, 65535, 65535, 65535, 65535, 65535 | 7, 7, 7, 7, 7, 7 | 65535, 65535, 65535, 65535, 65535, 65535 | 14, 14, 14, 14, 14, 14 | 393210 |
| **T04 — Ascending indices** | 1, 2, 3, 4, 5, 6, 7, 8 | 0, 1, 2, 3, 4, 5 | 1, 2, 3, 4, 5, 6 | 0, 2, 4, 6, 8, 10 | 21 |
| **T05 — Descending indices** | 1, 2, 3, 4, 5, 6, 7, 8 | 7, 6, 5, 4, 3, 2 | 8, 7, 6, 5, 4, 3 | 14, 12, 10, 8, 6, 4 | 33 |
| **T06 — Repeated table values** | 9, 9, 9, 9, 9, 9, 9, 9 | 0, 7, 1, 6, 2, 5 | 9, 9, 9, 9, 9, 9 | 0, 14, 2, 12, 4, 10 | 54 |
| **T07 — Mixed boundaries** | 0, 65535, 0, 65535, 0, 65535, 0, 65535 | 0, 1, 2, 3, 4, 5 | 0, 65535, 0, 65535, 0, 65535 | 0, 2, 4, 6, 8, 10 | 196605 |
| **T08 — Repeated nonsequential access** | 100, 200, 300, 400, 500, 600, 700, 800 | 3, 3, 0, 7, 3, 1 | 400, 400, 100, 800, 400, 200 | 6, 6, 0, 14, 6, 2 | 2300 |

# Project Test Report — MASM-P10
**Project Title:** Lookup Table Data Reconstruction Engine  
**Team Number:** Team 24  

---

## Test Execution Summary

| Test ID | Result | Observed Results and Notes | Console Evidence | Debugger Evidence |
| :--- | :--- | :--- | :--- | :--- |
| **T01** | Pass | Offsets: `14, 0, 6, 14, 2, 4` \| Decoded: `65535, 10, 40, 65535, 20, 30` \| Total: `131170`. Matches expected normal execution; inputs preserved. | `T01_ConsoleOutput.png` | `T01_DebuggerEvidence.png` |
| **T02** | Pass | Offsets: `0, 0, 0, 0, 0, 0` \| Decoded: `0, 0, 0, 0, 0, 0` \| Total: `0`. Verified zero initialization and proper memory clearing. | `T02_ConsoleOutput.png` | `T02_DebuggerEvidence.png` |
| **T03** | Pass | Offsets: `14, 14, 14, 14, 14, 14` \| Decoded: `65535, 65535, 65535, 65535, 65535, 65535` \| Total: `393210`. Verified 32-bit accumulator handles values exceeding 16-bit WORD limit without overflow. | `T03_ConsoleOutput.png` | `T03_DebuggerEvidence.png` |
| **T04** | Pass | Offsets: `0, 2, 4, 6, 8, 10` \| Decoded: `1, 2, 3, 4, 5, 6` \| Total: `21`. Verified ascending sequential indexing and 2-byte stride calculation. | `T04_ConsoleOutput.png` | `T04_DebuggerEvidence.png` |
| **T05** | Pass | Offsets: `14, 12, 10, 8, 6, 4` \| Decoded: `8, 7, 6, 5, 4, 3` \| Total: `33`. Verified descending indexing order and accurate memory retrieval. | `T05_ConsoleOutput.png` | `T05_DebuggerEvidence.png` |
| **T06** | Pass | Offsets: `0, 14, 2, 12, 4, 10` \| Decoded: `9, 9, 9, 9, 9, 9` \| Total: `54`. Verified distinct relative byte offset calculations despite identical lookup table entries. | `T06_ConsoleOutput.png` | `T06_DebuggerEvidence.png` |
| **T07** | Pass | Offsets: `0, 2, 4, 6, 8, 10` \| Decoded: `0, 65535, 0, 65535, 0, 65535` \| Total: `196605`. Verified unsigned extension of boundary `WORD` values (`0` and `65535`). | `T07_ConsoleOutput.png` | `T07_DebuggerEvidence.png` |
| **T08** | Pass | Offsets: `6, 6, 0, 14, 6, 2` \| Decoded: `400, 400, 100, 800, 400, 200` \| Total: `2300`. Verified nonsequential and repeated index access accuracy. | `T08_ConsoleOutput.png` | `T08_DebuggerEvidence.png` |

---

## Overall Statistics
* **Passed:** 8
* **Failed:** 0
* **Not run:** 0
* **Known Limitations:** None. All functional requirements and memory preservation rules were verified across all eight public test cases.