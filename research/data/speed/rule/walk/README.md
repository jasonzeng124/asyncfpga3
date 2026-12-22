# rule_walk: tighten.walk's longest walks without re-expansions (on top of rulefast7 v3 + rulefast8_c)

A helper of the research agent made this, 2026-12-22 05:12-08:19 UTC (brief: $SHARED/helpers/rule_walk/BRIEF.txt; owner's
speed item, PROGRAM 2026-12-21 21:20 / 22:37). Nothing in the shared tree was changed, nothing was committed or filed.
No route was built for the checks below (inputs: the kept sizer rounds in /tmp/bot/speed/rule/rounds, routed with
npnr_a18 8eb763d9512916cd per ../README.md); the local farm task rebuilt one route with npnr_a18 8eb763d9512916cd,
toolchain.sh passing.

## The brief's premise, measured: after rulefast8_c the longest walks are cheap
rule_inc's side finding ("the longest walks cost 8x their shortest twins, 226 vs 28 ms per walk"; horner x8: 288 confined
longest walks cost 65 of 89.5 s) was measured on v3, where tighten.walk was Python. rulefast8_c moved it to C.
A profile build (tools/instr.py: per-call counters and thread CPU inside _walkc's walk / twalk; prof/) on v3 + c:

| horner x8 r4, band 0.31 (441-455 s CPU) | calls | expansions / reached pin | thread CPU |
|---|---|---|---|
| tighten.walk (twalk), longest, confined, parent | 6781 | **8.0** | 1.64 s |
| tighten.walk, all calls | ~21 000 | 1.1-8.0 | ~2.9 s |
| skew.walk (C), all calls (forks + parent) | 3313 | longest levels 5.3-7.3, shortest 1.1 | ~92 s |
|   of which the relaxation loop | | | 16 s (longest levels 13.7 s) |
|   of which building each level's tab / pred dicts | | | **62 s** |

So the re-expansion the brief names is real (8 expansions a pin, 136 at most), happens in the same place (the FIFO
label-correcting loop: a pin is expanded again each time a longer path reaches it, and on reconvergent logic longer paths
arrive in later passes), and costs ~1.6 s a horner round now, not 65 s. usqrt r1 0.31: all twalk 0.5 s, the longest ones
0.09 s. Where the walks' CPU is now: skew.walk's per-level Python dicts in the forks (888 ns a pin vs 239 in the
parent; a fork's first walk 2187 ns a pin with ~2200 minor faults; prof/dict_fault_thp_experiments.txt).

## The patch: rule_walk.patch (sha256 prefix a6da174ac5990357; cells/verify/_walkc.c only; applies after rulefast8_c.patch)
For a LONGEST twalk, twalk_dag() runs first; the old loop runs, from scratch, whenever it returns 0.
- The table's key order is the order pins are first reached. A pin first reached in pass k is first expanded in pass
  k + 1, at the place it was first reached, and a second expansion of a pin reaches no new pin. So that order is
  breadth-first order from the start over the same arcs (inside `confine`, never leaving a stop; the start always left).
- Its values: the loop ends only at its fixpoint, where each pin holds the max over its reached inputs of input + arc.
  On an acyclic graph that is the longest path length: one value, whatever the order of relaxation (no tie-break exists
  in a longest twalk's values; its order is the only order-dependent output).
- So: one breadth-first pass reads each expanded pin's row once (the same row cache) and counts each reached pin's incoming
  arcs; then Kahn's topological order relaxes each arc once.
- An arc back into the start (a walk from a storage output round its own feedback) is not an edge of the order: the loop
  expands the start once at 0 and, when the start is a stop, only records the largest arrival back at it (the start's
  entry becomes max(0, those)); when the start is not a stop and such an arrival is > 0 the loop would expand it again:
  -> the loop. Any other cycle, or more than 100000 reached pins: -> the loop. On an acyclic graph of at most 100000
  pins the loop settles within its 100000 passes and its sums stay inside VMAX, so it would not have returned None.
- Rows, confine's test and the stop test are read for the same pins as the loop reads them, so an input C cannot
  represent gives None (tighten.py's Python loop) here as there. Shortest walks (1.1 expansions a pin) keep the loop.
tighten.py is not touched; its comment at line 633 ("the same loop over the same rows in the same order") would now read
"the same table in the same order"; left for whoever lands it (tighten.py is a memo key).

### Tried and dropped (measured)
- **skew.walk's longest levels the same way** (dropped/level_dag_DROPPED.patch). skew.walk also keeps a PREDECESSOR per
  pin: the relaxation that first gave it its final arrival. With two inputs giving the same arrival (a tie) the loop
  keeps whichever it expanded first at its final value, which depends on the whole order of work (including expansions
  at non-final values); no static rule reproduces it. The exact version therefore makes a level only when every pin has
  ONE tight input (and the level is acyclic), and hands the level to the loop otherwise. Self-check on horner r4 0.31:
  0 mismatches, but 3622 levels (36.7 M pins) have ties and fall back (new path wasted 2.7 s; their loop 13.0 s) and the
  4899 levels it makes are the cheap ones (new 0.62 s vs loop 0.29 s). Net loss; usqrt r1 likewise. 98 % of skew.walk's
  longest-level loop time is in levels with ties; no exact shortcut for them was found.
- Presized output dicts (_PyDict_NewPresized): forks' dict build 60.6 -> 58.8 s, CPU within noise. Interned (immortal)
  pin names + immortal cached pred tuples (no copy-on-write from INCREF in forks): 60.6 -> 55.3 s, faults 1.71 -> 1.64 M,
  CPU within noise. Not pursued.
- Transparent huge pages off (prctl PR_SET_THP_DISABLE; the node has THP=always): OLD horner r4 0.31 369.8 + 116.4 s vs
  351.7 + 89.1 / 357.7 + 97.1 s with THP on. Worse.

## Check
OLD = HEAD 17e4f2fe68 + rulefast7_v3.patch + rulefast8_c.patch (_walkc-929caf8fb0a7233a), NEW = OLD + rule_walk.patch
(_walkc-5861dd0666bb24e5; every NEW run printed it). The rule files the patches touch are unchanged up to 0dcc51bdaa.

**1. The rule, byte for byte** (tools/cmpab.sh: rule_run.sh = flow v30's environment, CA_JOBS=1; every file the rule
writes + stdout, out dirs / trees as one token, WALL and which-walk lines dropped, as ruleval.sh does), on the kept
sizer rounds (/tmp/bot/speed/rule/rounds), rows/bar1_pass1_sequential.tsv and rows/bar2_pass2_side_by_side.tsv:

| input | 0.20 | 0.31 |
|---|---|---|
| horner s2 x8 r1, r2, r3, r4, r5 | SAME x5 | SAME x5 |
| usqrt s1 x2 r1, r2, r3, r4 | SAME x4 | SAME x4 |
| fibcall r1, r3 | SAME x2 | SAME x2 |
22 / 22 SAME (9 files + stdout) in pass 1; 16 / 16 SAME in pass 2. maxrss OLD vs NEW within +-0.6 %.

**2. The knife-edge rule** (tools/ke_cmp.sh = rulefast8's: research/tools/ouredge/ke_rule.sh, measured band, every
guard off, trim mode, KE_D=K_bench_gen CA_JOBS=2, OLD then NEW on the round's routed json / xray SDF / sizes; rule/ +
ca.txt + stdout): 8 / 8 SAME (10 files + stdout): usqrt/r1, usqrt/r2, usqrt/r3, usqrt/r4, fibcall/r1, fibcall/r3, horner/r5, horner/r4; CPU OLD -> NEW (s): usqrt/r1 60.68 -> 61.08, usqrt/r2 67.22 -> 66.03, usqrt/r3 85.4 -> 89.56, usqrt/r4 84.8 -> 82.94, fibcall/r1 180.7 -> 170.76, fibcall/r3 167.56 -> 173.56, horner/r5 1371.61 -> 1321.27, horner/r4 1331.28 -> 1307.8 (rows/rows_ke.tsv).

**3. The farm task, run locally as the farm runs it** (rvw_task.sh, TASK=5 = branchloop s1 p8, pred8v29 spec, npnr_a18
8eb763d9512916cd, toolchain.sh passed; fresh worktree at 0dcc51bdaa, build/frontend from cloud/fixtures; JOBS=4):
`status=SAME branchloop 1 SAME SAME 97 96 compiled:2 route=rebuilt(trimmed_fasm_779e6a70._not_00000000) SAME 167 158`
(0.20 SAME, 0.31 SAME, ke SAME; rule wall 97 -> 96 s, ke 167 -> 158 s; task 1023 s wall, 1834 s CPU; rows/local_task5/).
The rebuilt route is the one rv8's local check got (trimmed fasm 779e6a70; the spec carries the 00000000 placeholder).

**4. Self-check, call by call** (tools/mk_chk.py: a build where every longest twalk the new path makes is made again by
the old loop, which gives the outputs, and the two tables are compared pin by pin -- order, key, arrival;
rows/twalk_selfcheck_summary.txt): horner r4 0.31, r5 0.31, r2 0.20, usqrt r1 0.31, r3 0.20, fibcall r1 0.31:
**41 116 longest twalks, 0 differing pins**. Every one of them took the new path (none fell back: no cycle besides arcs
back into a stop start, 25 524 of those -- why=4 -- recorded as the loop records them).

**5. Unit tests** (tools/rw_test.py; random graphs made to hurt a longest walk: layered reconvergent logic with 2-11
distinct weights, nested instances, confine None / str / tuple, stops incl. the start, duplicate arcs, tuple rows, a dict
subclass, rows edited in place, zero / negative cycles, arcs back into the start, 3-pin positive rings; new twalk vs
rulefast8_c's twalk vs tighten.walk's Python loop, items in order): seeds 11, 12, 13 + 11 on an earlier generator:
**4 x 16 000 walks, 0 bad** (10 529-10 603 longest walks a run through the new path, 210-263 cyclic ones through the
loop; rows/unit_twalk_*.txt). Seed 12 on an earlier generator was OOM-killed: a non-settling ring with reconvergent arcs makes
the loop's frontier grow without bound before its 100000-pass guard -- rulefast8_c's twalk raised MemoryError on the same
graph (under ulimit), so that is the old loop's behaviour, not the patch's; the generator now uses 3-pin rings.

**6. Negative controls** (tools/mk_nc.py on top of rule_walk; unit test 400 graphs / end to end usqrt r1 0.31,
rows/nc_rows.tsv; unit-test counts in rows/unit_twalk_1_* and _3_*):
| control | unit test | end to end |
|---|---|---|
| nc1: +1 ps on every arrival the new path makes (start aside) | 1183 / 3200 walks | DIFFERENT (5 files + stdout) |
| nc2: table in topological (Kahn) order, not breadth-first | 473 / 3200 | SAME |
| nc2b: table in reversed breadth-first order | 1142 / 3200 | SAME |
A `>` / `>=` flip is not a control here: it cannot change a longest value, and twalk keeps no predecessor. nc2 / nc2b
are SAME end to end, plausibly because tighten's callers look a longest table up by pin (the call sites read look like
tab.get(p) / p in tab / tab[p]); not traced further. The order is covered by the unit tests and the call-by-call
self-check, not by the outputs.

## CPU
| input | band | pass 1 (sequential) OLD -> NEW s | ratio | pass 2 (side by side) OLD -> NEW s | ratio |
|---|---|---|---|---|---|
| fibcall/r1 | 0.20 | 90.8 -> 86.5 | 0.952 | 86.8 -> 85.0 | 0.979 |
| fibcall/r1 | 0.31 | 91.5 -> 86.7 | 0.948 | 95.1 -> 94.0 | 0.989 |
| fibcall/r3 | 0.20 | 79.0 -> 72.7 | 0.920 | 73.0 -> 74.2 | 1.017 |
| fibcall/r3 | 0.31 | 75.1 -> 75.9 | 1.011 | 72.5 -> 74.8 | 1.031 |
| horner/r1 | 0.20 | 594.7 -> 647.2 | 1.088 | - | - |
| horner/r1 | 0.31 | 795.9 -> 753.8 | 0.947 | - | - |
| horner/r2 | 0.20 | 462.4 -> 469.8 | 1.016 | - | - |
| horner/r2 | 0.31 | 503.1 -> 464.1 | 0.922 | - | - |
| horner/r3 | 0.20 | 454.6 -> 455.5 | 1.002 | - | - |
| horner/r3 | 0.31 | 478.6 -> 465.5 | 0.973 | - | - |
| horner/r4 | 0.20 | 482.5 -> 438.8 | 0.909 | 461.9 -> 464.1 | 1.005 |
| horner/r4 | 0.31 | 446.9 -> 448.4 | 1.003 | 445.7 -> 442.0 | 0.992 |
| horner/r5 | 0.20 | 453.4 -> 439.8 | 0.970 | 447.3 -> 446.5 | 0.998 |
| horner/r5 | 0.31 | 431.1 -> 440.6 | 1.022 | 427.7 -> 430.2 | 1.006 |
| usqrt/r1 | 0.20 | 37.5 -> 34.6 | 0.922 | 34.3 -> 34.5 | 1.004 |
| usqrt/r1 | 0.31 | 39.7 -> 37.3 | 0.939 | 36.7 -> 36.9 | 1.007 |
| usqrt/r2 | 0.20 | 31.3 -> 30.7 | 0.980 | 27.7 -> 28.4 | 1.023 |
| usqrt/r2 | 0.31 | 29.4 -> 29.8 | 1.012 | 28.6 -> 28.2 | 0.987 |
| usqrt/r3 | 0.20 | 32.0 -> 28.4 | 0.888 | 27.6 -> 27.1 | 0.983 |
| usqrt/r3 | 0.31 | 29.4 -> 28.3 | 0.962 | 29.1 -> 28.0 | 0.963 |
| usqrt/r4 | 0.20 | 31.4 -> 29.0 | 0.924 | 29.1 -> 30.0 | 1.031 |
| usqrt/r4 | 0.31 | 30.5 -> 29.1 | 0.954 | 27.1 -> 28.6 | 1.056 |
| **horner** | sum | 5103 -> 5023 (10) | 0.984 | 1783 -> 1783 (4) | 1.000 |
| **usqrt** | sum | 261 -> 247 (8) | 0.946 | 240 -> 242 (8) | 1.007 |
| **fibcall** | sum | 336 -> 322 (4) | 0.956 | 328 -> 328 (4) | 1.002 |
| **all** | sum | 5701 -> 5592 (22) | 0.981 | 2350 -> 2353 (16) | 1.001 |
(user + sys of the whole rule, parent + forks; /usr/bin/time; CA_JOBS=1; load 36-70 on the 16-CPU node. Pass 2 ran the
two side by side, so both saw the same load.)
Expected from the per-call measurement (rows/twalk_selfcheck_summary.txt, thread CPU of both codes on the same calls in one
process): horner x8 -0.86 to -0.88 s a round (twalk 1.31-1.55 s -> 0.46-0.67 s, 2.3-2.9x), usqrt -4 / -14 ms, fibcall
+41 ms. Against a horner round's ~440-800 s that is 0.1-0.2 %: inside the scatter above, which is what the rows show.

## What this does not show
- The gain is small: ~0.9 s of CPU in a horner x8 round (twalk runs in the parent's serial base run, so about as much
  wall), nothing measurable on usqrt, +41 ms on fibcall (whose longest walks re-expand little; there the two passes cost
  more than the loop). That is ~0.2 % of an x8 rule round and far below the run-to-run CPU scatter of whole rule runs
  (pass 1, sequential: ratios 0.89-1.09; pass 2, side by side: 0.96-1.06, all 16 pairs 1.001); the end-to-end CPU rows cannot confirm it. The per-call thread CPU in the
  self-check build (both codes on the same calls in the same process) is the measurement.
- Not run on the 175 routes (rv3_routes.txt) or on any route beyond the 11 kept rounds and the local task: the request
  (ruleval_walk) is prepared, not filed. Knife-edge on 8 of the 11 rounds (horner r1-r3 not run).
- The fallback paths (a cycle among reached pins other than arcs back into the start; a non-stop start with an arrival
  back > 0; > 100000 reached pins) were never taken on the kept inputs: their evidence is the unit tests only (210-263
  cyclic longest walks per 16 000).
- The table ORDER does not reach the rule's outputs on usqrt r1 0.31 (nc2 / nc2b SAME): order correctness rests on the
  unit tests and the self-check (6 inputs), not on the byte-for-byte rows.
- skew.walk's longest levels still re-expand (5-7 expansions a pin, ~13 s a horner x8 round, 98 % of it in levels with
  ties): no exact shortcut was found for the predecessor tie-break; the tie-free version is a net loss (dropped/).
- The walks' largest remaining cost -- skew.walk building its per-level Python dicts in the forks, ~62 s of a horner x8
  round, 3.7x the parent's cost per pin, the first walk in a fork 9x -- is not addressed; presizing and immortal names
  did not move it beyond noise (prof/dict_fault_thp_experiments.txt). The forks' sys time (89-97 s of ~450 s on horner)
  is page faults; THP off made it worse.
- Seed 12's first unit-test run (earlier generator) was OOM-killed by the job's cgroup (46.6 GB, 06:09 UTC) before the
  cause was found (above); nothing else of this work was affected.
- Python 3.12 / gcc on this node only (the module is rebuilt per Python version; not run on another).
