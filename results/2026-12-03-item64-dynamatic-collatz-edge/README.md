# Item 64: Dynamatic's collatz at its edge on silicon, 2026-12-03 13:07-13:38 UTC: the bench works on all four seeds, and silicon's edge is ABOVE the routed GLS's on every seed (133-148 MHz against a predicted 121-125)

BOARD-QUEUE item 64 (claude/research cc5c27dc36, which contains 1c3b9efa4b): one session, commands as written, `XRAY_DB`
set, from the repo root. `stage64.sh` is the exact sequence and `stage64.log` its output. The sweep is far shorter
than the item guessed: 4.7-5.7 minutes per seed (`wall_s` 279-343), 31 minutes for the whole session.

## Verdicts
| step | line | |
|---|---|---|
| `cells/verify/toolchain.sh` | exit 0; ten fingerprint lines "ok" | sha256 6460a0773a673b7d (the native build; the item names the farm's binary 6e5d2244, the same source and patches) |
| `test_dynedge.sh` | `test_dynedge: 17 / 17 OK` | |
| `rebuild.sh` seeds 1-4 | `BIT OK` and `REBUILD OK` for every seed | the rebuilt fasm and bit equal the GLS'd route (`seedS/rebuild_lines.txt`); fasm md5 e0efc16f / c3ead2da / 3af280ef / 1dabd349 |
| seeds 1-4 | `DYNEDGE_PASS seed=S` and exit 0 for all four | at the reference (66.67 MHz) 330 / 330 calls right before and after the sweep, fmeas 66.6666-66.6667 MHz |
| negative control | `neg exit 1`, `DYNEDGE_FAIL seed=1 reason="reference start 66.6667 MHz: 32/33 right; reference end 66.6667 MHz: 32/33 right"` | `DYNBAD` lines for call=5 only (result aa, want 5a5a5af0), as the item requires |

The bench works as the item defines it, so the edges below are measurements.

## The measurement (`DYNEDGE_SUMMARY`, 16 frequencies per seed, 330 calls each, FCLK1 measured in the PL, |dev_ppm| <= 1)
| seed | **edge (highest all-right)** | **lowest fail** | predicted edge / lowest fail | steps above the prediction | GLS edge (README) | edge / GLS edge | STA K->K | edge / STA |
|---|---|---|---|---|---|---|---|---|
| 1 | **148.15 MHz** | 152.38 | 121.21 / 125.00 | 4 grid steps | 123.5 | 1.20 | 106.9 | 1.39 |
| 2 | **133.33 MHz** | 142.86 | 125.00 / 133.33 | 1 | 124.8 | 1.07 | 97.3 | 1.37 |
| 3 | **142.86 MHz** | 148.15 | 121.21 / 125.00 | 3 | 123.8 | 1.15 | 95.6 | 1.49 |
| 4 | **133.33 MHz** | 142.86 | 125.00 / 133.33 | 1 | 126.6 | 1.05 | 101.2 | 1.32 |

The true edge lies between the two columns (grid steps of 3-7 %). The sweep's grid ends at 166.67 MHz, which every seed
fails at. **Every first failure is a hang, no wrong answer** (`wrong=0` at every frequency of every seed), as predicted.
Right counts (of 330) at the frequencies around the edges:

| seed | 133.33 | 142.86 | 148.15 | 152.38 | 166.67 |
|---|---|---|---|---|---|
| 1 | 330 | 330 | 330 | 246 (84 hang) | 186 (144 hang) |
| 2 | 330 | 320 (10 hang) | 259 (71) | 140 (190) | 20 (310) |
| 3 | 330 | 330 | 253 (77) | 180 (150) | 21 (309) |
| 4 | 330 | 310 (20) | 291 (39) | 223 (107) | 45 (285) |

Every frequency from 88.89 to 125.00 MHz is 330 / 330 on every seed (full lists in `seedS/dynb_sS.log`).

## Against the prediction (README, written before any run): the "Higher than predicted" case of the item's table
The prediction was edge / lowest fail 121.21 / 125.00 (s1), 125.00 / 133.33 (s2), 121.21 / 125.00 (s3), 125.00 / 133.33
(s4). Silicon is higher on every seed, by 1, 4, 3 and 1 grid steps: **this die computes right 5-20 % above the routed
GLS's edge** (1.05-1.20 x on the GLS edges in research's README), and 1.3-1.5 x the STA frequency. By the item's own
reading: the GLS is pessimistic at this operating point, and the static column undersells Dynamatic's collatz even more
than the GLS said.

**Ring ratio** (August ring route, `RO_FORCE=1`): **0.9243** before and **0.9243** after (`ring-s0_before/`,
`ring-s4_after/`). The die was at its usual operating point (0.9241-0.9247 over items 62 and 63).

## Not done
- The routed GLS's edge for the same bits is research's number; I did not simulate anything.
- Nothing finer than the PS7 divisor grid: the edge is a grid point, with the failing next step.

Files:
- `seedS/dynb_sS.log` is `~/runs/dynb_sS.log` (every `DYNEDGE` line, summary and verdict), `seedS/rebuild_lines.txt` the
  rebuild's two lines, `seedS/{rebuild.log,pnr.log,fasm_audit.log,toolchain.txt}` the rebuild's logs.
- `negative-control/dynb_neg.log`.
- `ring-s0_before/`, `ring-s4_after/`: `measured.tsv`, `measure.log`, `ratio.txt`, `raw/`.
- `toolchain64.txt`, `test_dynedge.txt`, `stage64.sh`, `stage64.log`, `common.sh`.
