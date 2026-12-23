# M5c part 1: the corner sign-off ("sosize") in C++, without M5b

This is a helper run on 2026-12-23, from 14:09 to 22:30 UTC.
- Branch: `npnr-m5c`, local and never pushed, made from `npnr-m6` (f59f67fc) in the worktree `runs/m5c/npnr`.
- Bulk output: `runs/m5c/`, which is not backed up.
- Scripts and these notes: `scratch/m5c/`.
- Predictions were written before any run, in `scratch/m5c/PREDICT.txt`.

STATUS: final, 2026-12-23 evening.

**The routes are gone.** Every routed design this reference was recorded on has been deleted:
- `runs/cyc/` and `runs/cyc4/`, which held the 10 countloop rounds, were deleted outright after 16:00 UTC.
- `runs/m5/tm_p` and `runs/m5b/hn_pA` (test_memory_10 and horner) were pruned by `prune_lane.sh` (hn_pA at 17:09 UTC).

What that means:
- The recorded rows (`runs/m5c/ref2/*/dump*`, sizes.vh, negative_sized) and every check below stand.
- No reference round can be re-run, by the Python or by the C++, until its route is rebuilt.
- `runs/m5c/ref2/inputs.md5` has the md5 of each round's xray SDF, plus the md5 of tm's and horner's routed.json, which
  come from their lanes' outputs.md5. A rebuilt route can be checked against those.
- So part 2 needs at least one RAM route rebuilt (test_memory_10), and should keep it whole (KEEP), before it can check
  C / Ch / S against the Python.
- I stopped the 8 extra full rounds I had queued, since they could not run. Only cyc4_sel_s1_r2's SLOW corner had
  finished; it is reported below.

**The reference is sosize v2.** Research posted it at 14:50 UTC, mid-run, and the coordinator said to use it if it
applies.
- What v2 is: `research/data/signoff/sosize/v2/sosize_v2.patch` (md5 f22f8084...) applied on a3cb05fa07 +
  `sosize.patch` (md5 bffc68cf...). The patch applies cleanly. The tree is `runs/m5c/research2`.
- What v2 changes:
  - check() rows take the minimum over every (start, late pin) pair, with formal A117's prune_exact (CAP 500).
  - The join dip gets a gate (`signoff_size.py --dip-gate`) and a carry (`--dip`).
- What the v1 runs are for: they used a3cb05fa07 + sosize.patch only (`runs/m5c/research`, `runs/m5c/ref`). They stay
  as the v1 check, and they are what showed the M5b items (section 3).

## 1. The reference

**The driver.** `scratch/m5c/ref3.sh` runs sosize v2; `ref2.sh` runs v1. Both run one job at a time, under nice 10.
- **The SDF.** It rebuilds the four-value xray SDF with a3cb05fa07's `cells/gls/fid/xray_delay.py`, giving
  `route/pnr/soak_xray.sdf`. v2 reuses v1's copy.
- **The sizer.** It runs `signoff_size.py --corner slow` and `--corner fast` through `scratch/m5c/so_dump.py`:
  - so_dump.py is signoff_size unchanged, plus a JSON dump of every audit run's rows after b_apply. It writes one file
    per run, in the process that made the run.
  - The env is size_step.sh's: CA_JOBS=1, CA_FAST=1, CA_PAD_STALL_PS=10, CA_SIZERULE=1, PYTHONHASHSEED=1 and the
    BD_SKEW_* set.
- **After the sizer:**
  - `merge_rules.py` builds `rule/`.
  - v2 only: v2's `signoff_size.py --dip-gate`, as size_step.sh runs it.
  - On the full rounds, corner_audit.py's band rule 0.20 from the same tree, with the flow's arguments (the chain band,
    guards 0.90 / 1.10, CA_CELL_BAND=m36, BD_RAM_GUARD_PS=400). This is the CPU A/B.
- **Timing.** `/usr/bin/time` records each run's user+sys, ca_fast's forks included.

**The subset, fixed in PREDICT.txt before any run:**
- 10 countloop rounds:
  - cyc4_sel_s1_r1, cyc4_sel_s1_r2, cyc4_sel_s5_r1, cyc4_sel2_s1_r4;
  - cyc_base_ip_r1, cyc_base_s2_r3, cyc_base_s3_r1;
  - cyc_cw8_s2_r1, cyc_cw8_s3_r2, cyc_cw8_s5_r1.
- test_memory_10 s2 r1 (`runs/m5/tm_p`, called tm_r1 here).
- horner x8 s2 r1 (`runs/m5b/hn_pA`, called hn_r1 here).
- gather and mul have no local route, and building one costs a full lane each, so they were not run.

**Where I departed from the brief, and why.**
- One Python corner of one countloop round costs about 13-14 min of CPU. Under the helper's 2-core cap, 10 rounds x 2
  corners plus 10 band runs would not fit in the day.
- So these rounds are fully sized at both corners, then merged:
  - cyc4_sel_s1_r1 and cyc_base_ip_r1 (countloop);
  - tm_r1, with band 0.20.
- horner and cyc4_sel_s1_r2 are sized at SLOW only.
- cyc_cw8_s2_r1 and seven more full rounds were queued, then stopped when their routes were deleted.
- Every round gets the base run at both corners. That is what the per-row C++ check needs. For the base-only rounds it
  comes from `--no-size`.

**CPU (user+sys, one job at a time).**

| round | tree | SLOW corner | FAST corner | band 0.20 | corner / band | C++ (compat), SLOW / FAST | Python / C++ |
|---|---|---|---|---|---|---|---|
| cyc4_sel_s1_r1 | v1 | 821 s (826 s wall, 3.3 GB) | 776 s | 415 s (420 s wall, 2.0 GB) | 1.98x / 1.87x | 30.4 / 28.2 s (0.65 GB) | 27x / 28x |
| cyc4_sel_s1_r1 | v2 | 1071 s (1125 s wall) | 1025 s | (415 s, v1 tree: the band rule is the same code) | 2.58x / 2.47x | 39 / 37 s | 27x / 28x |
| tm_r1 | v2 | 255 s | 299 s | 49 s | 5.2x / 6.1x | 4.6 / 4.4 s (C/Ch/S uncredited) | 55x / 68x |
| cyc_base_ip_r1 | v2 | 969 s | 900 s | 448 s | 2.16x / 2.01x | 36.7 / 31.9 s | 26x / 28x |
| cyc4_sel_s1_r2 (SLOW only) | v2 | 696 s | | | | 34.4 s | 20x |
| hn_r1 (SLOW only) | v2 | 3333 s (3656 s wall, 8.0 GB peak) | | not run (route deleted) | | 217 s (2.2 GB) | 15x |
| base run only: cyc4_sel_s1_r2 | v1 | 81 s | 73 s | | | 1.1 s base run (2.5 s with reading) | |

Against P1:
- countloop came in at 1.9-2.6x, inside the predicted 1.8-3.5x. The 2.5x of v2 on cyc4 ran under a desktop load of
  8-10, and cyc_base_ip under v2 is 2.0-2.2x.
- tm came in at 5-6x.
- The C++ corner sizing is 20-28x faster than the Python on countloop and 15x on horner. Its per-run cost is at most
  1.5x the C++ band rule's.

## 2. The C++ design

The new code is `xilinx/rulec/rulec_signoff.{h,cc}`, hooked into rulec_ctx.h, rulec_skew.cc, rulec_arb.cc,
rulec_engine.cc and rulec_size_cli.cc.

**One engine, two weightings.**
- A corner of the sign-off is a `WeightConfig`:
  - EARLY points at the MIN twin of the run's (scaled) MAX weights;
  - LATE points at the MAX weights.
- Nothing else in the rules changes. Every must-be-later leg (a shortest walk, or a direct read marked EARLY) is timed at
  MIN. Every must-be-earlier leg is timed at MAX.
- The band rule is the same engine with EARLY = LATE.
- `Options::so` (a `const SoTwin *`) switches the sign-off on. When it is null, nothing changes from npnr-m6.

**SoTwin** is built once per corner, from the graph of the corner's MAX SDF and a graph of its MIN SDF.
- `write_corner` / `ram_tco` are ported from SO:59 and SO:91.
- `sd`: (WMIN, WMAX) per (s, d) pin pair, taken from the raw parses (before false-arc pruning), as the min over
  parallel arcs.
- `wmin_of(a, w)` is install_twin's wmin (SO:116):
  - an unscaled arc takes the MIN SDF's value;
  - a scaled or zeroed line takes w * MIN / MAX: `int(round())` plus the Python's "w == m" quirk in compat, exact in the
    flow build.
- GMAX CSR, for the bridge test's reachability. Bridge tests are memoized across runs and threads: on cyc4 at SLOW, 8341
  tests, 7910 of them from the memo.
- T_CO: the largest RAMB18 CLK->DO IOPATH at the corner MAX.
- Rule J at MIN and MAX: rulec's rule_j, run once on each corner SDF, with (A0 late, grant early, shared) captured
  through `Ctx::jcap`.
- In-net split credits: read from signoff_netsplit.py's JSON (`--netsplit`).
- v2 `--dip`: the previous round's join dips.

**Records** (`SoRec`, the Python's tuples). Each is attached to its Row as a `shared_ptr`, so INCR's replays carry it.
- **Rule E.**
  - The record is taken at the worst launch's divergence: `path_to` of both measured walks and their common
    (level, node) prefix.
  - It holds credit, tmin, x / nr / ns, bridge_credit, net_ok and the row's tc.
- **check(), for rules A and B.** Ctx::check collects every (start, late pin) pair.
  - The post-hoc pair's two walks are replayed with predecessors (`so_pwalk`, then `so_chain`). These are the shortest
    walk on the early arcs at MIN and the longest walk at MAX.
  - v2 (formal A117): every other pair with (a) below m* + bridge* + CAP is replayed too, with the walks cached per
    start, and kept in the record (`cont`, `npairs`).
  - A replay that fails gives the Python's empty record.
  - INCR: the replays read whole cones, so each replayed start's table keys go into the read set.

**b_value and b_apply** (`so_b_value`, `so_pair_min`, `so_apply`). In Engine::one, after run_tighten, every margin row
becomes (b) - dip; `so_a`, `so_cred` and `so_how` are kept.
- E: the bridge credit plus the in-net split, credited only when tc equals the prefix's tmin.
- A and B: the matching check() records, from this run and from the base run (SS:63), identical records counted once.
  Exactly one match gives pair_min; any other count gives credit 0.
- J: (grant early at MIN − A0 late at MAX) + (shared at MAX − shared at MIN). It is −1 when it is unresolved at either
  corner.
- C / Ch / Chold / S: the part 2 hook. Until then, vb = va and credit 0; the how field says why.

**The driver.**
`rulec_size --signoff slow|fast --xray XRAY.sdf [--netsplit F] [--so-dump DIR] [--dip F] [--base-only]`
- It writes `signoff_min.sdf`, `signoff_max.sdf` and `signoff.txt`.
- It sets guards 1 / 1, a_frac 0, a_min 0, RAM guard 0 and T_CO.
- Then it runs the usual sizing on the (b) margins. `--merge` is unchanged.

**One deliberate difference from the Python (flow build only).**
- Rule F's fall through the side tap is a must-be-earlier term: t_flush must be an upper bound, and
  fall = min(candidates) is upper-bounded only by MAX inputs.
- research a3cb05fa07 (A113) reads the tap through `arc_later` (MIN under the sign-off). It uses that for the ripple
  subtraction (right) and also for the fall candidate (optimistic).
- The compat build reproduces the Python. The flow build keeps LATE for the candidate.
- The cost: on cyc4_sel_s1_r1 the flow build's F margins are 24-276 ps tighter at SLOW and 9-115 ps at FAST, on all 25
  F rows. The sizes were unchanged.
- This is worth research's look.

## 3. Check results

**v2, cyc4_sel_s1_r1 SLOW, base run (compat build vs the v2 Python).**
- E 93/93, A 30/30, J 10/10 and every other row 338/338 are equal in (b).
- 3 A rows replay other pairs, and on 2 of them another pair binds:
  - ucontrol_merge2: 351 -> 292;
  - ucontrol_merge6: 550 -> 437.
  The C++ gives the same value and the same "binds:" text.
- **Negative control.** The v1 C++ (post-hoc credit only) differs from the v2 Python on exactly those 2 rows.

**v2, cyc4_sel_s1_r1, every audit run of the sizing** (`scratch/m5c/full_cmp.sh`; output in
`runs/m5c/cx/v2full/cyc4_sel_s1_r1.txt`).

| build | corner | runs | base + sensitivity runs (217) | verify runs | sizes.vh | negative_sized.tsv |
|---|---|---|---|---|---|---|
| npnr-m5c, compat | SLOW | 245 / 245 matched | every row of every family equal in (b) | 28 of 28 differ (scale_line_exact, M5b) | identical | the Ix gate row missing (M5b) |
| npnr-m5c + npnr-m5b (trial merge), compat | SLOW | 245 / 245 | all equal | **all equal** | identical | **identical** |
| npnr-m5c, flow | SLOW | 245 / 245 | E, A equal; J +0.25..0.5 ps on 651 rows; F tighter by 24-276 ps on 5420 rows | see below | identical | the Ix gate row missing |
| npnr-m5c, compat | FAST | 246 / 246 | all equal | 29 of 29 differ (scale_line_exact) | identical | identical (no Ix row at FAST) |
| npnr-m5c + npnr-m5b, compat | FAST | 246 / 246 | all equal | **all equal** | identical | identical |
| npnr-m5c, flow | FAST | 246 / 246 | E, A equal; J +0.25..0.6 ps on 434 rows; F tighter by 9-115 ps on 5420 rows | see below | identical | identical |
| merged corners (`rulec_size --merge` vs merge_rules.py) | | | | | identical for every build (282 defines, same winning corner) | identical with M5b; without M5b, the Ix row is missing |

- **The join dip gate** (v2's `--dip-gate`, run by research's Python on its own base runs): 10 A'j rows, all with dip 0
  and none failed closed, so no row is added.
- **The `--dip` carry**, checked separately: a dip file with two A'j keys and one unknown key, given to the Python
  (`--no-size`) and to the C++ (`--base-only`) on cyc4_sel_s1_r2 SLOW. Every row is equal, and the two A'j rows read
  (b) − dip with the same how text (`runs/m5c/cx/diptest/`).
- **Threads.** `--threads 2` and `--threads 1` (compat, SLOW, with the canonical CPython orders) give byte-identical
  dumps of all 246 runs and identical sizes.vh. CPU is 31 s at 2 threads against 36 s at 1, and wall time is 20 s.
- **INCR vs FULL with v2** (`--mode check --check-every 4`, SLOW): 83 runs compared, every row byte-identical, for both
  npnr-m5c and the merge.
- **The flow build in the verify runs.**
  - The flow build scales verify-run lines exactly (w * f) and twins them exactly (w * MIN / MAX, with no "w == m" test).
  - Its rows differ from the Python by up to +3.9 ps (C++ looser) and by up to −132 ps (C++ tighter).
  - It is all rounding. The merged build with only `--py-round`, keeping the canonical (flow) orders, equals the Python
    in every run at FAST, 246 / 246. So nothing in the orders matters.
  - The likely source of the large tighter values is the Python's "w == m: already twinned" test on scaled arcs, which
    keeps MIN = m. Not isolated further.
- **The C++ band rule on the same round** (`rulec_size --band 0.20`, compat) still gives the Python band rule's
  sizes.vh, for both npnr-m5c and the merge. The sign-off code leaves the band rule alone.

**v2, more countloop rounds sized in full** (`full_cmp.sh`; `scratch/m5c/summ_full.py runs/m5c/cx/v2full/*.txt` gives
one line per round, corner and build).
- **cyc_base_ip_r1**, 242 runs at SLOW and 239 at FAST.
  - **Compat build:** every base and sensitivity run equal, at both corners. Only the verify runs differ (25 and 22 runs,
    from scale_line_exact). sizes.vh is identical, and so is the merge (282 defines). negative_sized lacks the Ix row
    at SLOW.
  - **The merge:** every run equal, at both corners. sizes.vh, negative_sized and the merge are identical.
  - **Flow build:**
    - at SLOW, one link moves a step: ulink_n44__0 uack 1 -> 2 and sdelay 2 -> 1;
    - at FAST, sizes.vh is identical;
    - so the merge differs by that one link.
  - **The dip gate:** 0 rows.
- **hn_r1 (horner x8) SLOW**, 267 runs, with 131,165 checked rows in all:
  - E 24,831, A 8,010, J 2,670 and other 96,654.
  - **Compat build:** every row of the base run and the 232 sensitivity runs is equal. Only the 34 verify runs differ
    (scale_line_exact). sizes.vh is identical. negative_sized lacks the Ix row.
  - **The merge:** every row of every run equal; sizes.vh and negative_sized identical.
  - **Flow build:** sizes.vh is identical. Its rows differ in the way described above: J under 1 ps, F tighter, and
    verify-run rounding.
- **cyc4_sel_s1_r2 SLOW**, 224 runs:
  - **Compat build:** the base and all 216 sensitivity runs are equal. The 7 verify runs differ (scale_line_exact).
    sizes.vh is identical.
  - **The merge:** every run equal; sizes.vh and negative_sized identical.
  - **Flow build:** sizes.vh is identical.
  - This round's FAST corner and the other 7 rounds were stopped, because their routes had been deleted (see the top of
    this file).

**v2, the base run of every round at both corners** (`scratch/m5c/check_bases.sh`; output in
`runs/m5c/cx/v2b/summary.txt`).
- 11 rounds (the 10 countloop rounds and horner x8) x 2 corners = 22 base runs.
- Compat build: every row equal in (a) and (b). That is E 2046 / 2046, A 660 / 660, J 220 / 220 and every other row
  7450 / 7450. B: none, since these rounds have no RAM (for B, see tm_r1 below).
- Flow build:
  - E and A are equal;
  - J differs by at most 1 ps (fractions);
  - F is tighter on 25 rows per run (the side tap);
  - everything else is equal.
- Not exercised by any reference row:
  - **E's in-net branch.** No E row in any of these base runs has an in-net credit. A / B rows have one in 4-8 rows per
    run, through the same lookup.
  - **J's unresolved branch.** Every J row resolved at both corners.

**v2, tm_r1 (test_memory_10: two RAMs, so B, C, Ch and S rows exist), every run of the sizing.** The SLOW sizing makes
66 runs and the FAST sizing 67.
- **E, A, B and J.** In the base run and the 63 sensitivity runs at each corner, every row is equal in (b):
  - E 1408, A 640, B 128 and J 512 at SLOW, and the same counts at FAST;
  - this holds for npnr-m5c and for the merge.
- **T_CO** is 2454 ps in both, read from the RAMB18 CLK->DO arcs at SLOW MAX.
- **The differences are exactly the part 2 rules.**
  - **npnr-m5c alone:**
    - C's (a) differs (C++ looser by 179-1335 ps), because it reads the RAM clock from the early table; M5b's A113 port
      fixes that;
    - it makes no Ch or S rows (M5b adds them).
  - **With M5b:** C, Ch and S rows exist on both sides, and every one of them differs. The C++ is tighter by
    1557-2438 ps at SLOW and 403-998 ps at FAST, because it gives them no credit (the part 2 hook). The Python credits
    C through the X-relative form (A114 F1): C umem0.uco goes from −666 to +1682 via "X-relative from
    ...gplain.ubuf/O6", and Ch and S take C's credit.
  - So the C++ lists the two C rows as short. It pads the RAM lines more than the Python does (uco 11 -> 15 and 9 -> 13,
    usetup 7 -> 8; usetup1 8 -> 5) and makes extra verify runs. The sizes differ only on the RAM lines and on umux0
    (one link).
- `scratch/m5c/rule_diff.py` breaks a comparison down by rule.

**v1, cyc4_sel_s1_r1, every audit run of the sizing (compat build vs the v1 Python).**

| corner | runs | base + sensitivity runs (217) | verify runs (a factor not 0 or 1) | sizes.vh / proposal |
|---|---|---|---|---|
| SLOW | 245 / 245 matched | every row equal in (b): E 20181, A 6510, J 2170, other 73346 | 28 of 28 differ (every family) | identical (163 lines, 560 -> 471 links) |
| FAST | 246 / 246 | every row equal | 29 of 29 differ | identical (170 lines, 560 -> 464) |
| merged | | | | identical (282 defines, same winning corner) |

**Why the verify runs differ: research's residual-carrying `scale_line_exact`.** It landed in corner_audit on
2026-12-23 and re-times the verify runs. M5b has ported it. Two checks show this:
1. **The Python with the old scaling** (`SO_OLD_SCALE=1` in so_dump.py) against the same C++: all 245 runs are equal in
   every family, verify runs included, and the sizes are identical.
2. **The C++ with M5b merged in** (`npnr-m5cx`, a throwaway trial merge in `runs/m5c/npnrx`; 5 conflicted files, all
   unions) against the v1 Python at SLOW: all 245 runs are equal in every family, and sizes.vh and negative_sized.tsv
   are identical.
   - That includes the one negative_sized row the m5c-only build misses: `Ix ... unfixable`, a GATE row of
     corner_audit's verdict_rows (rule_i_cross, M5b).

**INCR vs FULL under the sign-off** (`--mode check --check-every 5`): 73 runs compared, and every row is byte-identical
including so_a / so_how.

**The flow build vs the v1 Python** (cyc4_sel_s1_r1, base + sensitivity runs):
- E and A are equal.
- J: 651 rows at SLOW and 434 at FAST are 0.25-0.6 ps higher. The flow keeps the fraction where the Python truncates.
- F: 5420 rows tighter (above).
- The sizes are identical at both corners.

**Negative control (v1).** The compat build without `--netsplit` differs on 8 of 30 A rows at base, because their in-net
credit is missing.

## 4. What part 2 needs from M5b, and what it must add

**Step 0: merge npnr-m5b into npnr-m5c.** The trial merge is `npnr-m5cx` in `runs/m5c/npnrx`.
- Five files conflict, and every conflict is a union of both sides:
  - family.cmake and the Makefile: the source lists, plus rulec_verdict.cc and the test targets;
  - `.gitignore`;
  - rulec.h: the Row's so_* fields beside `caps`, and M5b's new `Gap` struct;
  - rulec_ctx.h: `jcap` beside M5b's `e_*` members.
- The merge builds clean with no warnings.
- With M5b in, cyc4_sel_s1_r1 SLOW under the v1 rule matches the Python in every run and every family, and sizes.vh and
  negative_sized.tsv are byte-identical. That covers scale_line_exact (the verify runs) and the verdict's Ix gate row.

**Already right in M5b for the sign-off** (read, not run on a RAM design yet):
- rule_bc reads the RAM clock from `T.late` (A113: MAX under the sign-off).
- `hold_delta` walks `T.W[EARLY]`, which is MIN under the sign-off, as A115 Q3 wants.
- R1 item 3 (a115_raw: delta on the raw arcs) is M5b's next delta, not part 2's.

**Part 2 must add** (the hook is `so_b_value`'s C / Ch / Chold / S branch):
1. **c_pair** (SO:410-454), called per start in rule_bc's C loop. It produces the per-base records
   `(s, d, bridge credit, bridges, arcs, X-relative delta or None, n, why, X, fall, tail, clk)`:
   - the replay, using `so_pwalk` / `so_chain` / `SoTwin::bridge_credit`, all in part 1; the bridge credit only applies
     when n > 1, where check()'s needs n >= 1;
   - **dominates()**, which is new: X lies on every path from s to both pins in the all-arc graph, no storage node
     expanded. It goes beside `SoTwin::reach`, with the same memo;
   - the X-relative value: `shortest_MIN(X -> tail) - longest_MAX(X -> clk) - d`, taken at the LAST dominating node of
     the shared prefix, with no storage node on either leg.
   - INCR: c_pair reads whole cones, so it needs the table keys in the read set, as check() does now.
2. **b_value for C and Ch** (SO:631-658):
   - per start, d + (the X-relative delta, else the bridge credit);
   - the best start re-taken, choosing by (value, start name);
   - credit = best − min d;
   - Ch takes the credit only when its text says "(best + delta ".
3. **Rule S**: station_row.station_credit. Each part takes its line's rule C credit, and (b) is the worst part. M5b's
   `Ctx::rule_s` must keep the parts (`tc_k["parts"]`) on the Row.
4. **A'j under the twin** (corner_audit `DIP_CAPTURE = True` when signoff_audit installs the twin):
   - `credit_paths_ok` (A115 Q2): the sibling credit is granted only if its path conditions hold on every path of the
     credit walk's derivation;
   - `walk_derive`: the per-(launch, capture) derivation records (`aj_dip`).
   M5b ported neither ("sign-off twin only"). On cyc4 every A'j row matched anyway. On another route one may not.
5. **The join dip (sosize v2, Q-SOS1b).**
   - The base run's `jd/<corner>/twin/result.json` needs aj_dip, from item 4, and `jd/<corner>.tsv`, which is easy.
   - Then the gate: signoff_joindip.py, either run as research's Python, as the race step was before M6, or ported. Its
     recursion is chord_first_fin / chord_join_cross over the derivation.
   - In rulec_round the gate goes right after `merge_rules(CA + "/rule", dirs)` and before
     `count_neg(CA + "/rule/negative_sized.tsv")` (rulec_round.cc:1014-1015). That is where size_step.sh runs it.
   - What the gate does:
     - it appends the A'j rows short by their dip, with fix "line" (or "unfixable" when the row fails closed) and the
       corner column "joindip";
     - it appends `J!\t-1\t...\tunfixable` if joindip does not run;
     - it writes `$ST/dip.tsv` for the next round.
   - The next round's corners read it as `rulec_size --dip`, which part 1 has already (SoTwin::dip, subtracted in
     so_apply).
   - research measured dip 0 on every route so far.
6. **The in-process round under the sign-off.** rulec_round builds its corner SDFs with `corner_sdf_text` (the band
   rule). For the sign-off it needs these, per corner:
   - `so_write_corner` on M1's in-process four-value xray text;
   - an SoTwin and the rule J captures;
   - the in-net split. Today that is signoff_netsplit.py's JSON. In-process it needs xray_rc_core's per-sink element
     lists, from the RC tree of each candidate net, which are the base run's E / check() triples.
7. **Direct reads to audit for sides**, as the Python reads them under the twin:
   - rule I's close (tighten:2317, ctx.h ~1040: `en_late` is read too);
   - aprime.cc:88 `latch_enables(c, EARLY)`;
   - price.cc:191 / 211, which affect text only;
   - rules K and L, which have no C++ yet (M5b refuses bd_link_dc).
8. **Rule F's side tap.** The flow build reads the fall candidate at LATE, while research reads it at MIN (section 2).
   Ask research whether the candidate's MIN is intended.
9. **Set order.** check()'s worst start: CPython set order in the Python, by name in C++. With v2's pair minimum, (b)
   no longer depends on the tie, but `cont`'s order and the binding pair's text do.
10. **The rulec corpus** must be re-recorded with the corner rule, as research says.
11. **What v2 adds that is already done in part 1:** the pair minimum and `--dip`. Neither needs M5b.

## 5. The predictions (PREDICT.txt), scored

- **P1 (CPU, corner / band): right for countloop and tm.**
  - countloop: 1.98x / 1.87x under v1, 2.58x / 2.47x under v2 (the v2 runs ran under a heavier desktop load); predicted
    1.8x-3.5x.
  - tm: 5.2x / 6.1x; predicted 3x-7x.
  - horner: not measured. Its band run failed when the route was deleted. The SLOW corner alone is 3333 s, against
    245 s for its base run and 217 s for the C++ SLOW sizing.
- **P2 (gating rows below 0 in the base run): wrong.**
  - Predicted 0-6 at FAST and 0-4 at SLOW on the r1 rounds.
  - Measured on countloop: 9-40 rows with (b) < 0 in the base run, out of about 400 gating rows. For example,
    cyc4_sel_s1_r1 has 30 at FAST and 29 at SLOW; the later rounds have fewer (11-12 on cyc4_sel_s1_r2).
  - tm has 1 at FAST and 2 at SLOW; horner has 31 / 29.
  - The input sizes are the band rule's. Under the corner rule with no guard, many rows start short, and the sizer then
    fixes them.
- **P3 (C++ E / A / B ≥ 95 % equal, J equal where resolved): right.** It came in at 100 % on every base run, every
  sensitivity run and every verify run with M5b.
- **P4 (flow vs compat: under 1 ps on ≥ 90 % of differing rows): wrong as stated.**
  - In the base + sensitivity runs, the differing rows are J (all under 1 ps) and F (5420 rows, 9-276 ps). The F rows
    are the deliberate side-tap change.
  - Without F, it is 100 %. With F, it is 11 %.

## 6. On disk

**Code**
- `runs/m5c/npnr`: the worktree, on branch `npnr-m5c` (local, never pushed) from npnr-m6 f59f67fc. Its commits:
  - 5118fdfa: part 1 (v1);
  - 2d7ebf0c: the F note;
  - 42e96116: sosize v2;
  - ea836074: the comment naming v2.
- `runs/m5c/npnrx`: the trial merge, branch `npnr-m5cx` = npnr-m5c + npnr-m5b. It is for the checks only, and part 2
  starts from it or redoes it.
- `repo/npnr/patches/m5c/npnr-async-timing.patch`: `git diff e79c6b16 npnr-m5c` at ea836074, 23880 lines, sha256
  e062d6e7ef7c42d052e2f253973bbbf38d2808e8d4f6f499774e34a0f8a14eb8. It is untracked, and its scrub grep is empty.

**Toolchains** (built by `scratch/m5c/build_so.sh`, build/dev's cmake line, -j1):
- `tc/so`: the flow build, in build/so. Its nextpnr-xilinx sha256 is
  6765547418a513a190aff1023840731d37d7b064bac7aed7a59d3b794a6dd2f9.
- `tc/soc`: the compat build (`-DRULEC_PY_COMPAT=ON`), in build/soc. Its sha256 is
  d6fd211d02594673bfde2afa16f29a32af562dc2227fe8f042881b8231b8c4fc.
- Both were rebuilt from ea836074 at 17:12 UTC; both report `0.9.2-168-gea836074`.
- The checks in section 3 ran on 42e96116 builds (tc/so 738a4f13..., tc/soc afcbd8d7..., and the standalone
  `rulec_size`). ea836074 changes only a comment.
- `TC=... cells/verify/toolchain.sh` gives rc 0 and 10 ok on both (`runs/m5c/toolchain_{so,soc}.txt`).

**References**
- `runs/m5c/research2`: the v2 tree, a detached worktree of asyncfpga3 at a3cb05fa07 + sosize.patch +
  sosize_v2.patch, uncommitted. The patches are in `runs/m5c/*.patch`.
- The v1 tree, `runs/m5c/research`, was removed at 17:12. It can be rebuilt as a3cb05fa07 + `runs/m5c/sosize.patch`.
- `runs/m5c/ref2/<ID>`: v2 outputs per round:
  - `route/pnr`: the input sizes.vh. The routed.json links dangle, and the xray SDFs were deleted (md5s in
    `ref2/inputs.md5`);
  - `rule_{slow,fast}` or `base_{slow,fast}`: signoff_size's outputs;
  - `dump*_{slow,fast}`: every run's rows, as JSON;
  - `rule/`: merged, plus the dip gate;
  - `band_0.20/`, `time.txt`, `joindip.txt`.
- `runs/m5c/ref/<ID>`: the v1 outputs, plus `dumpo_slow` (the SO_OLD_SCALE check).

**The C++ side**
- `runs/m5c/cx/`:
  - `v2full/<ID>.txt` and `v2full/<ID>/{npnr,npnrx,npnrF}_{slow,fast}`: the C++ sizings and their dumps;
  - `v2b/`: the base checks, and `summary.txt`;
  - `cyc4_sel_s1_r1/`: the v1 checks;
  - `band/`, `diptest/`.

**Scripts** (`scratch/m5c/`)
- Reference drivers: `ref.sh`, `ref2.sh`, `ref3.sh`, `ref4.sh`, `oldscale.sh`, `so_dump.py`.
- Checks: `check_bases.sh`, `full_cmp.sh`, `cmp_b.py`, `cmp_runs.py`, `rule_diff.py`.
- Build and patch: `build_so.sh`, `mkpatch.sh`.
- `PREDICT.txt`.

**Storage.**
- At 17:12 UTC I deleted every signoff_{min,max}.sdf, soak.sdf and soak_xray.sdf under `runs/m5c/{cx,ref,ref2}` and
  the v1 tree: 5.8 GB down to 1.2 GB.
- What is left:
  - the reference rows, `ref2` (163 MB) and `ref` (44 MB);
  - the C++ dumps, `cx` (273 MB);
  - `research2` (345 MB);
  - the two nextpnr worktrees (147 and 165 MB).
- No route is kept, because none survives (see the top of this file).

**Retention.** `runs/m5c/` is bulk and rebuildable: the research trees from their patches, the outputs by the scripts.
Delete it the day part 2 lands or is dropped, after `git worktree remove --force` of `runs/m5c/{npnr,npnrx,research,
research2}`. Keep `scratch/m5c/` (scripts and these notes).
