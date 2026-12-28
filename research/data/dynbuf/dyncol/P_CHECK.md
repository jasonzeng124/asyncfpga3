# dyncol: dynwave PREDICTION P1-P8 / W1-W3 against the dynrj341b farm rows (steps 1-2)

Helper dyncol, cluster-research-34200543-1. Results read from origin/claude/cluster 999f37163393 (git archive, 09:1xZ 12-24).
Old row = dynwave's data/hist2.tsv (the farm rows the wave replaces, the last request of a row: f20cr after f20a-d), classed
by dynwave's predict_parts.py cls(). New row = result.txt of the dynrj341b part. Script: tools/p_check.py (full row lists:
pass2/p_check.txt). NEG: pass2/p_check_NEG.txt (one non-port-B fasm and one old-OK status altered: P6 lists 1, P1 lists 10).
Every routed row: nextpnr **npnr_a21 e5015ac1c00ecc25** (1945 / 1945 result.txt), patches=902edb1d502b.

## Step 1: wave_check.py (pass2/wave_check.txt), rc 0, PASS
- 30 parts, 1961 routes rows, each in exactly one array; 0 duplicates; 0 rows in no array.
- One patches= value: 902edb1d502b (1945 rows). tree= 4eace6126c (115), 76f27c5b1a (1469), 07769fc054 (361): `git diff`
  between them is EMPTY on cells/gls, cells/flow.sh, cells/verify, cells/rtl, research/tools/{static,dyn38,ctl,dynbuf},
  research/tools/suite/dyn_sta.py, research/data/static/patches/dynsta, routes_*.tsv, fronts_manifest.sha256, bdc.
- fasm_md5 vs the old row (--old = dynbuf_om{a,b,c}, f20{a-d}, f22{a-d}, edn22, ompb, alt{a,b}): same 1670, port-B changed 209,
  NON-port-B changed **0**, not comparable 82 (16 no result + 66 rows with no old fasm_md5: old NO-CHECK rows, and f20c 457 / 458 whose old result is in f20cr, not named in --old).
- 16 rows without result.txt (brief's count): 14 Slurm-level FAILED in 1-3 s with an EMPTY log.txt (the farm wrapper's first
  line, "== date job ... on node", never written; no exit code): om 341 / 364 (1omc2), f20 27 (2f20a), f20 96 / 97 (3f20b1),
  f22 35 / 36 / 67 / 68 (2f22a), 409 / 434 (3f22c2), 518 (3f22c3), 561 / 586 (3f22d1). 2 TIMEOUTs (body ran):
  f20 30 (iterative_sqrt u8 fpga20_64, 2f20a, 45:21, stopped after gls.log's provenance header; old row 242 s) and
  f22 51 (twoloops u8 fpl22_64, 2f22a, 75:15, stopped in gls38's fasm2net: fasm2net.log and fid/board.fasm 0 bytes; old row 197 s).

## Step 2: pass 2 (pass2/cols_p1.tsv, cols_pb.tsv)
- **README section 6's command as written would drop 350 of the 385 om rows**: its glob `results/dynrj341b_1om?` matches only
  dynrj341b_1oma (the parts were split to <= 80 tasks at filing: 1omb1-3, 1omc1-2). Run with `1om*` instead; `2f2??` and `3*`
  match every filed part. Nothing else changed; the dynsta-patched collect_cols.py (collect_cols.patch, the post-loop tree).
- cols_p1.tsv: 1600 OK rows; refused_p1.tsv 133 rows (16 no-result rows give no line: 1749 - 16 = 1733 = 1600 + 133).
  cols_pb.tsv: 84 OK rows, refused_pb.tsv 0. No results/dynbuf_* directory in either.

## P / W verdicts (old class -> new status; per original part as in dynwave README section 5)
| check | predicted | measured | verdict |
|---|---|---|---|
| P1 old OK rows stay OK, <= 1 % CF | <= 1 % | 9 / 1381 CF (0.65 %) overall; per part 3f20c 4 / 208 (1.9 %), 3f22d 2 / 153 (1.3 %), 3f20b 2 / 202 (0.99 %), 3f22c 1 / 219 | **MISS on parts 3f20c and 3f22d** (holds overall and on the other 13 parts) |
| P2 CF-P/2 rows stay CF | >= 95 of 102 | 99 / 100 (2 have no result) | holds |
| P3 CF-at-P rows become OK | >= 16 of 19 | 16 / 19 (branchloop 117 hang, fold64 265 and if_loop_2 321 wrong result, flip at P) | holds (at its bound) |
| P4 lost-arc rows: 0 lost arcs; REBUILD-FAILED stay | - | 43 old GLS-FAILED: 35 OK, 7 CF, 1 NO-CHECK GLS-FAILED (om 359, 0 lost arcs: 32 SDF "interconnect-unplaced" ADDRB lines); 17 REBUILD-FAILED stay; 8 tool errors: 6 OK, 2 still PLUMBING_FAILED (crcu8 184 / 191) | holds |
| P5 om rows CF on P/2 | 10-45 (exp. 26) | 3 / 383 (om 150 fold64 x4 s5, om 203 / 205 ipow p8 s3 / s5: no seed-1 row) | **MISS (below range)** |
| P6 fasm = old on non-port-B, differs on port B | all | 1672 / 1672 same; 209 / 209 port-B differ | holds |
| P8 sta_meas never > ~47 ps below old | 0 rows | 16 rows, all port-B (test_memory_18 x 13 at -496.0, tm10 -357, share_test_2 -86, tm18 -121) | **MISS on 16 port-B rows** |
| W1 GLS-check P moves / falls | 1200 (900-1650) / 600 (350-900) | 1218 / 430 of 1881 | holds |
| W2 / P7 sign-off P moves, all up, DI only | ~200 (25-600), never down | 453 move: 438 up (median +447 ps, p90 +1538, max +7927: usqrt), 15 down, all port-B | count holds; **"never lowers" MISS on 15 port-B rows**; rise size far above the drafts' "40-300 ps" |
| W3 rows refused by carrydi's fail-closed DI writer | 0 | 0 (the one NO-CHECK GLS-FAILED is om 359's SDF annotate gate, not the DI writer) | holds |

## Explanations of the misses
- **P1 (3f20c, 3f22d; all 9 rows):** every miss is ctl_neg=BAD(passed_at_P/2) with ctl_flip ok and P UP by 50-810 ps (DI arcs:
  sta_meas_old = the no-band value, the rise is DI): fold64 x4 254 / 261, ipow p8 339, sqrtsub p8 499, usqrt x2 / x4 543 / 551 /
  620, ipow x2 378, while_loop_3 p8 678. A higher P puts P/2 above the route's GLS edge on the suite vectors, so the must-FAIL point
  passes and the row is refused (correctly: the 0.5x control). **None fails at a new, LOWER P: no counterexample to the clock-band
  column.** The rows become refusals; they are not wrong figures. Main decides whether this explanation releases 3f20c / 3f22d
  for the pick (step 4 uses them; the picks they touch are listed there).
- **P8 / W2 down (16 / 15 port-B rows):** READ_FIRST, not the clock band. The rows' critical path ends at a RAMB18 DIB pin
  (e.g. ompb 65: mem_x_0/DOADO5 -> ... -> mem_x_1/DIBDI15); the sign-off setup line moves -963.0 -> -1459.0 ps with the same
  launch (4354.0): xray_delay.py's ram_checks_b() takes the DIB window per WRITE_MODE_B (prjxray _WF / _RF entries), so READ_FIRST's
  DIB setup is 496 ps shorter at SLOW_MAX than WRITE_FIRST's. The prediction had READ_FIRST moving sign-off on 0 of 2 port-B rows;
  on 15 of 209 it lowers it.
- **P5 (3 vs 10-45):** fewer on-merges seeds fail P/2 than the MILP-rate model predicted; the 3 are fold64 x4 and ipow p8, all with
  P up. Not a stop rule.
- **W2 size:** DI arcs put CARRY4 DI pins on the sign-off path (f22 631 usqrt x4: 0 -> 4 DI lines, 46688 -> 54615 ps). usqrt
  rows rise 5-8 ns (+12-17 %); the drafts' header said "40-300 ps on ~200 rows". The count was right, the size was not.

## Decision rule (as written: P1, P3, P6 hold -> new columns replace the old; a P1 or P6 miss stops that part until explained)
- P3 and P6 hold. P1 holds on 13 of 15 parts and overall; **P1 misses on 3f20c and 3f22d**, explained above (P/2 rose above the GLS
  edge; no lower-P failure). Pending main's acceptance, those two parts are used in step 4 with this explanation attached, and
  step 4 lists every pick that depends on a 3f20c / 3f22d row.
