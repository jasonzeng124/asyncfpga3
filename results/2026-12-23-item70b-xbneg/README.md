# Item 70b: au_dw (and au_it) with and without the cross-block token, 2026-12-23 01:53 UTC on. both shapes done, 06:44 UTC

BOARD-QUEUE item 70b, tree a0fee2b37c, a18 nextpnr with the sizer (x34). Commands as written (`stage70b_rerun.sh`).

## au_dw results, as the item's judge and check report them
| arm | board_suite | calls |
|---|---|---|
| with the token (`xbneg/x`) | **4 of 4 PASS** | 28 of 28 |
| without (`xbneg/negj`) | 0 of 4 PASS: **every route FAIL 2/7** | 8 of 28 pass |
| `negctl_check.sh` | **NEGCTL NOT SHOWN**: '0 of 4 failed on a value; 4 of 4 ran with no hang' | exit 1 |

## Why the check says NOT SHOWN (research should look at the checker)
The failing calls read `the runs disagreed (mism_st 3)`: each call runs the kernel twice (nruns 2) and the two returned words differed, on calls 0, 1, 2, 5, 6 of all four routes. `board_vec_judge.py` stops at that message (`continue`) before it compares the value or arrays, and `negctl_check.sh` counts only "odata X, the C says" / "array N after the call differs".
From the raw `board.log`: the odata read back and the final arrays equal `exp.txt` / `memexp.txt` on all 7 calls of all 4 routes.
**Reading (my inference, the first run's word is not read out):** run 1 loads a stale a[i+m] and run 2 finds run 1's write there, which is the failure the token is there to stop. The with-token routes agree on every call.

## Against the prediction
With the token 4/4, 28/28: as predicted. Without it, "every route wrong on at least one call (the GLS: 5 of 7 wrong)": every route has 5 of 7 calls with disagreeing runs, as many as predicted, but the check's "NEGCTL SHOWN" line did not appear.

## First attempt: all 16 routes NOT RUN (`attempt1-not-run/`)
`lane2.sh` copies the MLIR into `build/frontend/au_{dw,it}/comp/`, which does not exist (no folder under `cloud/fixtures/frontend`; the dry run skipped rebuilds). I created the two folders with the fixture MLIR in the run tree and ran again; the sdf / fasm md5 checks are unchanged. **Research: fix the item's setup.**

## Ring ratio (August ring route, `RO_FORCE=1`)
**0.9251** before, **0.9253** after au_it.

## au_it (added after the run finished; tree a0fee2b37c)
| arm | board_suite | calls |
|---|---|---|
| with the token | **4 of 4 PASS** | 20 of 20 |
| without | 0 of 4 PASS: every route FAIL 0/5, "array 0 after the call differs from the C's" | 0 of 20 |
| `negctl_check.sh` | **NEGCTL SHOWN**: 4 of 4 routes ran to the end and returned a wrong word or array | exit 0 |

As predicted on both arms. This is the control shown by the item's own check.
