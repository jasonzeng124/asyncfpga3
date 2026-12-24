# rule_c: rulefast8 -- tighten.walk and path_to in C, an exact incremental median_hop, on top of rulefast7 v3

Helper of the research agent, 2026-12-22 01:33-02:12 UTC (first helper, stopped when its session ended) and
02:15-04:04 UTC (second helper, this report). Owner 2026-12-22 01:20 item 2; brief: $WD/BRIEF.txt. Nothing in
/tmp/bot/repo was changed; nothing was adopted. No route was built (no toolchain involved): every input is a sizer round
the earlier rule helper kept in /tmp/bot/speed/rule/rounds (npnr_a18 8eb763d9512916cd, per research/data/speed/rule/README.md).

## The patch: keep/rulefast8_c.patch (sha256 prefix 08efd9786de27341)
It applies AFTER research/data/speed/rule/rulefast7_v3.patch (04acc999c5263bdf), on 4ae0a892b9. The five files it touches are
byte-identical at HEAD 4b05457955. It covers the README's three levers, in order:
1. tighten.walk in C (`_walkc.twalk`, in cells/verify/_walkc.c beside skew.walk's `walk`). It runs the same FIFO
   label-correcting loop over the same rows in the same order, so it gives the same table with the same insertion order.
   It keeps each pin's rows as C arrays, up to 4 rows per pin, and uses a kept row only when the list holds the very same
   tuple objects. It returns None, and tighten.py then runs its own Python loop, for anything it does not represent:
   non-int or huge weights, a confine that is not None / str / tuple of str, a dict whose get() is not dict.get, or
   100000 passes without settling.
2. skew.path_to in C (`_walkc.path_lv`, research/tools/ca_fast.py `fine_path_to`). On a level walk's predecessor list in
   a forked run, with no composite open to note pins in, levels 0..level are made readable once and then the hops run
   in C. It returns NotImplemented for anything else, and the Python loop (fine_level_get's reads inlined) then runs.
   Profile of usqrt r1 0.31: all 18780 forked path_to calls went through path_lv.
3. median_hop incremental (ca_fast `median_hop_inc`). The base run keeps the sorted positive weights and a copy of every
   row. A forked run removes the weights of the rows that differ, adds their own weights, and finds the same order
   statistic by counting (bisect). This applies to int weights only; anything else goes to tighten's function.
   Also: `lap_cut_fp`. A forked run's lap-cut request graph is handed the base run's topology fingerprint instead of
   re-hashing every row. It rests on the same fp_graph assumption every ca_fast memo key already makes.
Stages measured on the way: rulefast8_a.patch (1, plus a Python path_to) and rulefast8_b.patch (a, plus 3).

### How it gets built, and the fallback
Nothing new: skew._load_walkc (walkc, 2026-12) compiles cells/verify/_walkc.c with $CC / gcc at first import. It writes
`cells/verify/__pycache__/_walkc-<sha256(source + Python version)[:16]>.so`. A changed _walkc.c therefore builds a new
module in each checkout, the farm's included. 232 result files under research/data already print `skew: walk() compiled`
(for example research/data/unroll8/farm/t11/auto/ca_0_0.20.txt), and none print `in Python`.
When the module cannot be built or loaded, skew prints `walk() in Python (...)`. tighten._WALKC is then None and
fine_path_to's C is None, so all three loops run in Python. tighten._WALKC is also None when a loaded module lacks
twalk. Checked with tree fb (rulefast8_c with __pycache__ read-only): SAME vs the old code on usqrt r1 0.31, printing
`walk() in Python (PermissionError ...)`.

## Check: ruleval.sh's comparison (every file + stdout, trees / out dirs as one token, WALL and which-walk lines dropped)
Five inputs, as v3 used them: usqrt r1 / r3, fibcall r1 / r3, horner x8 r4. Each was run with the flow v30 environment
(research/data/speed/rule/rule_run.sh, CA_JOBS=1; the knife-edge runs below use CA_JOBS=2) at both bands. Each was compared with the v3 tree run beside it and
with the old code's outputs (/tmp/bot/speed/rule/chk/*/old, the earlier helper's rv.sh runs).

| input | 0.20 vs v3 | 0.20 vs old | 0.31 vs v3 | 0.31 vs old |
|---|---|---|---|---|
| usqrt r1 | SAME | SAME | SAME | SAME |
| usqrt r3 | SAME | SAME | SAME | SAME |
| fibcall r1 | SAME | SAME | SAME | SAME |
| fibcall r3 | SAME | SAME | SAME | SAME |
| horner x8 r4 | SAME | SAME | SAME | SAME |
(SAME = 9 files + stdout identical. Sources: keep/rows_c1.tsv for all 10; keep/rows_c2.tsv repeats the 8 usqrt / fibcall
runs, SAME again; <!--HORNER_REPEAT-->horner/r4 0.31 (c3): SAME vs v3, SAME vs old; horner/r4 0.20 (c5): SAME vs v3, SAME vs old<!--/HORNER_REPEAT-->.)

Knife-edge rule, as rv3_task.sh runs it (research/tools/ouredge/ke_rule.sh: measured band, every guard off, trim mode,
KE_D=K_bench_gen CA_JOBS=2; v3 tree then v3+c tree, on the round's routed json / xray SDF / sizes; keep/ke_cmp.sh,
keep/rows_ke.tsv):
<!--KE_ROWS-->
| input | v3 vs v3 + c | CPU v3 -> v3 + c (s) | ke_rule's last line (v3 + c) |
|---|---|---|---|
| usqrt/r1 | SAME(10 files+stdout) | 71.82 -> 66.53 | ke_rule: 3 short row(s); 22 line(s) moved |
| fibcall/r1 | SAME(10 files+stdout) | 183.25 -> 178.48 | ke_rule: 7 short row(s); 68 line(s) moved |
<!--/KE_ROWS-->
horner x8 r4: still running at the deadline (see What this does not show).

Self-check (keep/chkhooks.py makes the tree; keep/selfcheck_c.txt). Every call of the new code was compared with the
code it replaces, in the parent and in every fork:
- horner r4 0.31: no mismatch. twalk 20602 calls in the parent; path_to 5277 in the parent and at least 159631 in 231
  forks; median_hop 235; lap_cut fingerprints 234. Outputs SAME as the old code.
- usqrt r1 0.31: no mismatch. Outputs SAME.

Unit tests on random graphs, run against the C module itself:
- keep/tw_test.py: nested instance names, confine None / str / tuple, stops, longest and shortest walks, rows edited in
  place between calls, non-settling rings, predecessor cycles. Result: twalk 0 mismatches in 12000 walks (5979 confined;
  17 non-settling walks give None from C and an exception from Python), path_lv 0 mismatches in 20000 paths (3275 cycles).
- keep/mh_test.py: median_hop_inc 0 mismatches in 10500 forked calls, 4790 of them with the median moved from the base
  run's value.

Negative controls (keep/negctl_*.patch, each applied on top of rulefast8_c; keep/rows_neg*.tsv, usqrt r1 0.31 vs the
old code):
| control | end to end | unit test |
|---|---|---|
| nc1: twalk +1 ps on every arrival but the start | DIFFERENT (5 files + stdout) | 6661 / 12000 walks |
| nc2: path_lv drops the launch from every chain | SAME | 16725 / 20000 paths |
| nc2b: path_lv returns None (no usable prefix) | DIFFERENT (4 files + stdout) | - |
| nc3: forked median hop +1 ps | SAME | 10390 / 10500 calls |
| nc3b: forked median hop x3 | SAME | - |
nc3 and nc3b are SAME because the forked runs' median hop does not reach this input's outputs. tighten.main uses it only
as rule A's legacy per-link price, for a line with no measured chain span. line_links takes that price only when the route
has no chain, or when it is the dearer price while tightening. So the byte-for-byte check does NOT cover median_hop_inc
on these inputs: its evidence is the per-call self-check and the unit test. nc2 shows that a small path_lv defect can also hide
on usqrt. That is plausibly because skew's shared-prefix comparison sees both chains lose the same launch; this was not
traced. nc2b shows path_lv does reach the outputs, and the self-check covers its results call by call.

## CPU (user + sys, s, parent + reaped forks; /usr/bin/time), v3 -> v3 + rulefast8_c
Load on the 16-CPU node was 69-92 throughout. Pass c1 ran v3 and v3+c side by side, pass c2 / c3 one after the other.
<!--CPU_TABLE-->
| input | band | v3 (s), per pass | v3 + c (s), per pass | ratio, per pass |
|---|---|---|---|---|
| usqrt/r1 | 0.20 | 41.1 / 42.3 | 37.1 / 37.5 | 0.902 / 0.888 (c1, c2) |
| usqrt/r1 | 0.31 | 46.0 / 44.7 | 41.9 / 40.8 | 0.910 / 0.912 (c1, c2) |
| usqrt/r3 | 0.20 | 34.7 / 36.0 | 32.5 / 29.9 | 0.936 / 0.830 (c1, c2) |
| usqrt/r3 | 0.31 | 32.7 / 31.8 | 32.1 / 29.8 | 0.983 / 0.936 (c1, c2) |
| fibcall/r1 | 0.20 | 102.0 / 94.5 | 92.2 / 89.8 | 0.904 / 0.951 (c1, c2) |
| fibcall/r1 | 0.31 | 103.7 / 108.4 | 101.2 / 95.7 | 0.976 / 0.883 (c1, c2) |
| fibcall/r3 | 0.20 | 86.6 / 83.1 | 82.2 / 75.2 | 0.949 / 0.905 (c1, c2) |
| fibcall/r3 | 0.31 | 91.5 / 83.5 | 79.1 / 83.3 | 0.865 / 0.998 (c1, c2) |
| horner/r4 | 0.20 | 608.4 / 628.8 | 472.3 / 489.0 | 0.776 / 0.778 (c1, c5) |
| horner/r4 | 0.31 | 621.4 / 615.8 | 501.9 / 464.1 | 0.808 / 0.754 (c1, c3) |
| **total, pass c1 (all 10, side by side)** | | 1768.2 | 1472.5 | **0.833** |
| usqrt + fibcall: every pair's ratio | | | | 0.830-0.998 (16 pairs) |
| horner x8 r4: every pair's ratio | | | | 0.754-0.808 (4 pairs) |
<!--/CPU_TABLE-->

Per input, both bands summed (v3 -> v3 + c, s): usqrt r1 87.2 -> 79.0 / 87.0 -> 78.3 (0.906 / 0.900); usqrt r3
67.4 -> 64.6 / 67.8 -> 59.7 (0.958 / 0.880); fibcall r1 205.7 -> 193.3 / 202.9 -> 185.5 (0.940 / 0.914); fibcall r3
178.1 -> 161.3 / 166.6 -> 158.5 (0.905 / 0.951); horner x8 r4 1229.8 -> 974.2 / 1244.6 -> 953.1 (0.792 / 0.766). Total
1768.2 -> 1472.5 (**0.833**, pass c1) / 1768.9 -> 1435.1 (**0.811**, passes c2 + c3 + c5). Against v3's own 0.684 of
the old code (README, measured at other times), this is roughly 0.56-0.57 of the old code's CPU (a product of two
ratios, not a measurement). The gain is mostly horner's (x8, large, serial base run); usqrt / fibcall gain 4-12 %.

Earlier stage, patch a (twalk + Python path_to), horner r4 0.31: 636.73 -> 505.92 s, ratio 0.795 (one pair;
keep/rows_t1_twalk_only.tsv).

Where the CPU goes now (keep/prof_usqrt_r1_031_c.txt, v3+c on usqrt r1 0.31; keep/prof_horner_r4_031_b.txt, patch b
on horner, every 3rd fork):
- The parent spends 78 % of its wall in wait3 on forks.
- In forks, skew.walk (already C) is about 17 % of fork time. Dict get / getitem in Python adds about 17 %. G.update,
  ca_fast's full / side_pruned graph copies and tighten.main / skew.main's own bodies each add a few %.
- twalk is 0.3 s in the usqrt parent (5747 calls), and path_lv is 0.4 s across all forks.
The rest is spread over many functions. The next large lever is the README's fourth one, reuse across sizer rounds,
which this patch does not attempt.

## What this does not show
- Not run on the 175 routes (rv3_routes.txt) or on any route beyond the five inputs. keep/rv8_task.sh (rv3_task.sh with
  NEW = HEAD + v3 + c) is written but NOT run; test one task locally before filing it. Its rebuild runs yosys, so a local test needs
  TMPDIR=/tmp/bot/tmp/<NAME>: yosys-abc hangs at 0 CPU with TMPDIR on scratch (research agent's note, 03:2x UTC).
  Nothing in this work ran yosys.
- Knife-edge horner r4 had not finished by the deadline: v3's side alone ran > 45 min on the loaded node. It is still
  running; keep/late_ke.sh copies its row to keep/ke_horner_late.txt and keep/rows_ke_final.tsv if it ends before
  05:31. Knife-edge on usqrt r3 / fibcall r3 was dropped for time.
- The knife-edge check covers <!--KE_N-->2 of the 5<!--/KE_N--> inputs, not all five.
- median_hop_inc and lap_cut_fp are not covered by the byte-for-byte outputs (see nc3 / nc3b). Their evidence is the
  self-check, on 2 inputs at 0.31, and the unit test.
- CPU comes from 1-2 pairs per input on a loaded node; the ranges are those pairs. Wall time was not measured in any
  meaningful way.
- Memory: twalk's row cache holds references to up to 4 rows per pin. horner r4 0.31's maxrss in c1 was 3497604 kB
  (v3+c) vs 3431764 kB (v3), +1.9 %. Other inputs were not compared.
- Python 3.12 / gcc on this node only. On another Python the module is rebuilt (the tag includes sys.version), but it was
  not run there.
- Nothing is carried from one sizer round to the next (the owner's "incremental across sizer rounds" is not addressed).

## STATE (04:04 UTC): DONE
All results above are final and their rows are in keep/. Still running after this report, on 1-2 cores: keq (PID
1620289), the knife-edge horner r4 comparison, and keep/late_ke.sh (PID 1813482), which copies its result to keep/ when it
ends. Kill both by PID if the cores are needed: nothing else depends on them. /tmp/bot/rule_c (trees v3 / rc, runs/) is
lost at 05:31.
