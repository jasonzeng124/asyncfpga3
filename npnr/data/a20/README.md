# a20: a18's data closure on split C-elements (flow v27+)

## The bug
- a18 (adopted in flow v18 onward) gives every handshake connection criticality 0.95.
  - Handshake means a kernel net whose driver is not in the data closure.
  - The data closure is the combinational cells reached forward from a latch, RAM or DSP output. The walk crosses no
    delay-line element, no latch and no state node.
  - A state node was a cell whose output feeds one of its own inputs.
- Flow v27 (research, 12-11) made each link's C-element a bd_c2n_split, a LUT6_2:
  - O5 = the hold loop h, read by both halves.
  - O6 = q, read by every reader.
  - The packer splits it into `ctl.u.u$LUT5` (h, feeds itself: state) and `ctl.u.u$LUT6` (q). The q half reads h, but
    not its own output, so it was not state.
- So the closure walked into the q half from a steer's select gate (a data cell), and the C-element's nets became
  "data".

## Measured (countloop s1, estimate sizes, seed 1; chk_a18.sh / chk_a20.sh)
| flow / nextpnr | data closure | handshake connections at 0.95 | link C nodes in the closure |
|---|---|---|---|
| v26 / a18 (x34) | 966 cells | 5943 | - (no split) |
| v29 / a18 (x34) | 996 | 5256 | **29 of 114** (`ulink_n_trueResult_*` and others) |
| v29 / a20 | 960 | 6205 | 0 |
| v26 / a20 | 960 | 5982 | - |

- On v26, a20 also takes out 6 cells that were walked into the same way: three control merges' arbiter-state halves
  (`ucontrol_merge*.uarb1.ustate$LUT5`, whose sibling feeds itself) and the merges' OR.
- a18's own comments call arbiters state and merges handshake, so this is the same fix.

## The fix (patches/a20, npnr-dev e30919de)
- A cell is a state node if its output feeds one of its own inputs, or if it reads the output of its LUT6_2 pair
  sibling and that sibling is one. The packer links the pair: the 5LUT's constr_parent is the 6LUT.
- NEXTPNR_ASYNC_DPATH_EN is removed: no flow set it, and it found enables by the name `*.ctl.u.u` (audit T260).
- Desktop proof route (ref20.sh: v14 binary_search s1, sizer off): sdf c592c074, fasm 38edfba3, bench clock
  98.50 MHz, identical over two runs.
- One v29 build (countloop s1, estimate sizes) missed the bench harness's 83 MHz at its first seed (81.25 MHz). The
  flow re-places on that; how often it happens is part of the A/B.

## Screen (screen.sh, flow v29, a18 = tc/x34, estimate sizes, seed 1): a18 takes C halves on every kernel
Complete (screen.txt; the last three finished 20:22 UTC). First written 2026-12-20T20:21Z 
Link C-node q halves in a18's data closure:
- 9: collatz, collatz64.
- 12: sqrtsub.
- 20: lfsrfind.
- 29: horner, iterative_division (and countloop).
- 33: fold64.
- 48: twoloops.
- 62: quadrec.
- And xorshift 26, iterative_sqrt 33, varshift 37: every kernel screened.

That is roughly a fifth to a quarter of each kernel's link C nodes. Arbiter-state halves: 6-18 per kernel.

## The farm A/B (draft: ab_body.draft; filed after np_build_a20 gives the farm binary's sha)
- **Setup:** flow v29 (research c42537904d) with a20, on 12 loop kernels x 4 seeds (collatz, collatz64, countloop,
  fold64, horner, iterative_division, lfsrfind, quadrec, sqrtsub, twoloops, varshift, xorshift). It runs as two parts
  of 24 tasks x 2 cores.
- **Control:** v29's composition rows (research/data/tripfuse/comp_ab_rows.tsv: comp_lat, comp_form), the same
  (kernel, seed).
- **PREDICTION** (written 2026-12-20T20:21Z, before the build or any A/B task):
  - Call latency over the 48 tasks: geomean -1 .. -5 % against v29 (central -2.5 %). No kernel's 4-seed mean worse
    than +4 %.
  - PASS, rule-clean, EQUIVALENT wherever v29's row is.
  - The shipped form (x2 / x4) is the same on at least 40 of 48.
  - **Why:** a fifth to a quarter of each kernel's link C nodes get their handshake weight back. Their nets are the
    latch enables (28-45 % of a binding data path, npnr/data/dpen) and the requests into the lines. a18 was tuned with
    them at 0.95, which is what the flows up to v26 ran.
  - **What would falsify it:** a geomean at or above v29's, or a kernel worse than +4 %. Either would mean the
    "data" placement these nets got by accident since v27 was better for them.

## A/B progress (12-21 01:56 UTC, 18 of 48 tasks; score_partial.txt)
- **The setup reproduces v29 exactly.** repro.sh runs the A/B body's checkout and env locally with a18 (tc/x34) on
  sqrtsub s1. It gives sdf eb5c08b4, P=23594, 3420 ns: v29's row byte for byte. Every A/B difference is a20's.
- **Kernel ratios so far:**

  | kernel | seeds | a20 / v29 |
  |---|---|---|
  | collatz | 4 | 0.974 |
  | collatz64 | 4 | 0.992 |
  | iterative_division | 4 | 1.018 |
  | sqrtsub | 3 | 1.018 |
  | lfsrfind | 3 | 1.201 |

  Everything else is PASS, clean, EQUIVALENT; forms are the same except lfsrfind s2.
- **lfsrfind: the x2 route is neutral.** a20 / v29 x2 is 1.037, 0.934 and 1.044 on seeds 2-4.
- **The loss is the x4 form's search pick.**
  - From the it 0 route (P ~51-54k in both arms), the search picks a BDC_FORK_OUT_LINK set.
  - The set with n55__1 leaves 4 cycles unfixable, finds no clean route, and ships it 0. v29 drew it on s1 (so its
    s1 row is x2 5766), a20 on s2: x4 6504 > x2 6300, so x2 ships, +39 % against v29's x4.
  - The other sets reach P 35-36k (v29 s2-s4; a20 s3 36708).
  - a20 s4 drew a third set (with n_result_30, without n55__4): 45305, +20 %.
  - So it is a discrete draw on the it 0 route. a20 has drawn badly 2 of 3, v29 1 of 4: not yet separable from chance.

## VERDICT (12-21 07:19 UTC, 46 of 48 tasks; score_final.txt): a20 DROPPED, a18 stays. The prediction failed.
- **Result:** a20 / v29 call latency, geomean 1.004 over all 12 kernels (1.015 over the 10 with 4 seeds).
  - Predicted 0.95-0.99. All 46 tasks are PASS, rule-clean, EQUIVALENT.
  - The forms are the same on 44 of 46 (the prediction asked for 40 of 48).
  - The last two tasks (fold64 s1, varshift s1, still running at 6 h) move the geomean by about 0.5 % at +-10 %. They
    are appended when they land.
- **Per kernel:** 0.97-1.04 on ten kernels; lfsrfind 1.085 and varshift 0.922.
  - **Both outliers are the x4 search's draw, not the route:**
    - lfsrfind: a20's x2 routes are 0.93-1.04 of v29's, and its x4 search drew the unfixable link set on s2.
    - varshift: the x2 routes are even (4056 against 4218, 4242 against 4260); v29's s3 search drew badly
      (P 29230 against a20's 23152).
- **What it means:**
  - Giving the bd_c2n_split link C halves their handshake weight back (a fifth to a quarter of each kernel's link C
    nodes; screen.txt) does not move call latency.
  - The "data" placement a18 gave them by accident since v27 costs nothing. It may even help xorshift and sqrtsub
    (+2-4 %), but not separably from noise.
  - So the bug is real but harmless. a20 would change every route the board agent reproduces, for no gain: dropped.
- **Kept:**
  - the patch: patches/a20/npnr-async-timing.patch;
  - nextpnr branch npnr-a20 at e30919de;
  - the screen, repro.sh and this table.
- **For research:** on lfsrfind and varshift, the x4 search's link-set pick is a discrete draw on the it 0 route, worth
  up to 40 % per seed (FOR-RESEARCH 12-21).

## Final (12-21 07:54 UTC, 48 of 48): a20 / v29 geomean 1.007 over 12 kernels x 4 seeds; all PASS-clean. Verdict unchanged.
- The last two tasks: fold64 s1 0.975, varshift s1 1.073 (x4 both arms).
- Per kernel: fold64 0.982, varshift 0.958; the rest as in the table above.
