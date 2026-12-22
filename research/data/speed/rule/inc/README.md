# rule_inc: the rule incremental across sizer rounds (owner 2026-12-21 21:20 / 2026-12-22 01:20 UTC, "the rule out of Python and incremental across sizer rounds")

A helper of the research agent (NAME=rule_inc) made this, 2026-12-22 03:07-04:35 UTC, on top of rulefast7 v3
(research/data/speed/rule/README.md). Nothing in the tree was changed and nothing was adopted. Trees: OLD = HEAD
a2c78c3d83 + rulefast7_v3.patch (rule code identical at 7df5a771a7), NEW = OLD + rule_inc.patch. No route was built: the
inputs are the sizer rounds the rule helper kept in /tmp/bot/speed/rule/rounds/ (horner s2 x8 r1-r5, usqrt s1 x2 r1-r4,
fibcall r1 / r3; their xray.sdf / routed.json / sizes.vh as size_step.sh hands them to corner_audit), so no nextpnr ran
here; those rounds were routed with npnr_a18 8eb763d9512916cd. No memory kernel was measured (no kept rounds; see the end).

## 1. Measured first: what of round k+1 is a pure function of inputs that did not change since round k

Tool: inc_meas.py + inc_meas_hooks.patch (kept inc_meas.py is the version with the twalk breakdown that made
meas/*_twalk_breakdown.txt; the other meas/ files come from it without that block) -- a measurement build of v3, env-gated: CA_INC_MEAS=DIR, CA_INC_PREV=DIR of the
previous round; stops after the base run with CA_INC_BASEONLY=1). For every memo entry the base run makes it records
the exclusive CPU of computing it, a canonical key (graphs and back maps named by ROLE, their first appearance in the
run; sets by content) and its read set (memo_weight / call: the pins it noted plus every pin of the walks it read per
pin; a level walk: every pin of its levels). C = the pins whose entry (arc list with weights, or back-map entry) differs
in any role between the two rounds' graphs. An entry of round k+1 is REUSABLE if its key was made in round k and its read
set holds no pin of C (walks: C of the roles in their key only). Topology functions have no read set (counted apart).
FORK proxy: per sensitivity line L, the base entries a fork recomputes (read set meets L's changed pins), and of those
the ones reusable across rounds. Outputs: meas/<kernel>_rN_031.txt (band 0.31; rN compared with r(N-1)).

| route, rounds | base run CPU | memo excl CPU (twalk / ED / topo) | base run reusable, EXACT | if the parse order were canonical | fork recompute reusable (canonical order) |
|---|---|---|---|---|---|
| usqrt s1 x2, r1 -> r2 | 12.1 s | 8.1 | 1.4 % | 1.4 % | 0.0 % |
| usqrt, r2 -> r3 | 11.7 s | 7.9 | 1.7 % | 6.8 % | 0.0 % (7.2 %) |
| usqrt, r3 -> r4 | 13.5 s | 9.4 (2.3 / 0.8 / 4.0) | 16.7 % | 18.8 % | 0.0 % (1.2 %) |
| horner s2 x8, r1 -> r2 | 182 s | 166 (85 / 19 / 42) | 1.2 % | 1.2 % | 0.0 % |
| horner, r2 -> r3 | 195 s | 177 (90 / 21 / 49) | 2.2 % | 2.4 % | 0.0 % |
| horner, r3 -> r4 | 182 s | 164 (85 / 18 / 45) | 0.4 % | 0.7 % | 0.0 % |
| horner, r4 -> r5 (the last, clean round) | 171 s | 153 (79 / 18 / 43) | **45.9 %** (all of twalk: 20585 of 20602) | 47.6 % | 0.0 % (1.1 %) |

So exactly one thing repeats in a way an exact cache can take: in a round where the sizer moved almost nothing (horner
r4 -> r5: 38 source pins), the base run's tighten.walk tables, about half the base run. In every other round, and in
every fork of every round, it is ~0.

**Why so little, although r2 -> r3 keeps >= 99.4 % of the arcs:** the work that costs is the work that reads most of
the design. On horner r2 -> r3, 18792 of 20602 tighten.walk tables read no changed pin, but they are the cheap ones
(4.2 of 89.5 s); the 1760 that do cost 85.3 s (48 ms each). earliest_disturbance (rule H's Dijkstra over every state
node), skew's level walks and the per-site composites read nearly the whole graph, so a change at 0.2-0.5 % of the pins
reaches every one of them. Each fork recomputes exactly the entries that read its line, which are the large ones, so
no fork's work is reusable (0 of 232 lines on horner, 0 of 47 on usqrt). The repeat the rule helper saw (58-99.5 % of
per-line sensitivities identical) is repeat of VALUES (a change that does not move the margin), not of READS: an exact
cache keyed by what a unit reads cannot see it. Seeing it needs early cutoff (recompute what read a changed pin, then
reuse what reads only unchanged VALUES of it, as ca_fast's _fine_ok does for forks), and the recompute of the big walks
is itself the cost.
Where horner's walk CPU sits (meas/horner_r3_031_twalk_breakdown.txt, r2 -> r3): 288 CONFINED LONGEST walks (one
operator cell each, mean 2830 pins) cost 65.0 of 89.5 s, 226 ms each, while the 288 shortest walks over the same tables
cost 8.1 s (28 ms each): tighten.walk's label-correcting loop re-expands pins many times when longest=True. All 288 read
a pin the sizer changed (the lines sit inside those cells). That loop, not reuse, is where the base run's time is (for
rule_c: an exact longest walk could take its values from one pass in topological order and the table's insertion order
from the BFS order of first reaches -- a hypothesis, not checked here).

**A second obstacle: the corner SDF's pin order changes every round.** usqrt r3 -> r4: 13078 descents in the order of
33297 common source pins (keep/order_diag.py); only 5 source pins' arc lists differ, but the incoming-arc lists (binc)
differ in ORDER at 3431 of 43k pins (as multisets at 36). skew.walk's AND / stop maximum keeps the first of equal
arrivals in binc order (skew.py walk: `if best_v is None or v > best_v[0]`), so that order is an input: an exact cache
of level walks must treat it as a change. Canonicalizing the parse order would make outputs move on ties, so it is a
separate change with its own bar, not part of this one (and the table's last-but-one column shows it buys little).

**Decision taken here:** the one unit whose reuse is exact and checkable per pin is tighten.walk's table; it was built
(below). Key = (graph role, stop set content, start, longest, confine); validity = the read set (every pin of the table)
has the same arc lists as last round. The cache lives per task (one CA_INC_DIR per task under the auto run's own output
directory, one file per kind of run: tag = the rule's command line without the route directory and --out). Nothing is
shared across tasks.

## 2. What was built: rule_inc.patch (corner_audit.py + ca_fast.py, on rulefast7 v3; sha256 2f9029e1d6799d3e)

CA_INC_DIR=DIR (opt-in; unset: every path as before). In the base run, each tighten.walk call that misses ca_fast's memo
first looks for the same walk (graph role, stop set content, start, longest, confine) in the previous round's file, and
takes it only if EVERY pin of the table has the same arc list (destinations, weights, order; 64-bit hash of the tuple)
in this run's graph as in the previous round's graph of that role. Why that is exact: tighten.walk reads edges.get(p)
only for pins it expands, all of which are in the table, and a pin enters the table only through an arc of a pin
already in it; it reads stop membership of table pins (the stop set is in the key by content) and pin names. The
carried table is entered in the memo exactly as a computed one (same key, same read set, same object to every caller).
At the end of the base run (the first fork) the file is rewritten atomically with every base-run table and the graphs'
per-pin hashes, so storage is O(1) in rounds. Header: PYTHONHASHSEED, Python version and the bytes of tighten.py,
ca_fast.py and cells/verify/_walkc.c: any difference ignores the file. CA_INC_SELFCHECK=1 recomputes every carried table
and stops on any difference (contents or order). Statistics go to DIR/twalk_<tag>.stats.txt, never to stdout. Exactness
rests on a 64-bit hash per pin (a collision would carry a stale table: ~1e-19 per changed pin).

Combining with rule_c's rulefast8 (tighten.walk in C inside tighten.walk): rule_inc wraps T.walk around whatever
tighten.walk is, so the two compose; _walkc.c is already in the header. Not run together here.
On auto_size.sh: rule() would pass CA_INC_DIR=$O/rule_inc (one per task); not patched here.

## 3. The bar (ruleval.sh's comparison: every file the rule writes + stdout, paths normalized), OLD = HEAD + v3 (v3tree, checked identical to HEAD + rulefast7_v3.patch), NEW = + rule_inc, one CA_INC_DIR per sizer run, each round on its own inputs

Rows: rows/*.tsv (kernel, round, band, verdict, CPU old / new in s, then wall, then the file's statistics).

| sizer run (kind) | rounds, band | verdict | tables carried / refused per round |
|---|---|---|---|
| usqrt s1 (x2) | r1-r4, 0.31 | SAME x4 (9 files + stdout) | cold; 4780 / 922; 5199 / 537; 5709 / 29 |
| usqrt s1 (x2) | r1-r4, 0.20 | SAME x4 | the same counts |
| usqrt s1, knife-edge rule (ke_rule.sh: 0.2305, no guard, CA_TRIM=1) | r1-r4 | SAME x4 (10 files + stdout) | the same counts |
| horner s2 (x8) | r5 0.31, full rule, warm from r4's file | SAME (9 files + stdout) | 20585 / 17 |
| horner s2 (x8) | r3 -> r4 0.31, base run, CA_INC_SELFCHECK=1 | no difference (every carried table recomputed and compared, contents and order) | 18507 / 2079 |
| fibcall (validation kernel; the rule helper's rounds) | r1 -> r3, 0.31 and 0.20 (two rounds apart) | SAME x2 (9 files + stdout) | 8530 / 1240 (266 not in the file) |
| usqrt r4 + sdf_perturb (stand-in for a round) | 0.31, warm from r4's file | SAME at 500 / 37 (5122 / 622) and at 50 / 300 (4242 / 1502) | |

Negative controls (the bar: they must come out DIFFERENT):
- nc1 = rule_inc + negctl_nc1.patch (no per-pin check at all), nc2 = + negctl_nc2.patch (the check leaves weights out:
  "one arc changed while its key ignores it"), each run on the same chain with its own file:
  - usqrt 0.31 real rounds: nc1 r2 DIFFERENT (lines.tsv, negative_sized.tsv, report.txt, sizes.vh, tighten.log,
    verify.txt, stdout), r3 DIFFERENT (the same 7); nc2 r2 DIFFERENT (report.txt, tighten.log, verify.txt: 4953 carried
    where 4780 are right). rows/negctl_usqrt_031.tsv.
  - the perturbed route: at 500 / 37 BOTH controls came out SAME (622 stale tables carried, no output moved): that
    perturbation is too small to show anything, so the farm check uses 50 / 300, where nc1 and nc2 come out DIFFERENT
    (lines.tsv, report.txt, tighten.log, verify.txt, stdout) and rule_inc SAME. rows/ptest/.
- The header (code bytes) is checked too: a file written by the nc2 tree was ignored by the rule_inc tree ("file other
  code") and the run was cold.

## 4. CPU before / after, and the share of a task

CPU = user + sys of the whole rule process tree (forks included), s; node load 70-90, so a few % is noise.

| run | OLD (v3) | NEW (rule_inc) | change |
|---|---|---|---|
| usqrt 0.31 r1 (cold: writes the file) / r2 / r3 / r4 | 43.7 / 33.9 / 34.2 / 33.3 | 44.7 / 35.1 / 33.9 / 31.9 | +2 / +3 / -1 / -4 % |
| usqrt 0.20 r1 / r2 / r3 / r4 | 39.3 / 33.9 / 32.9 / 32.8 | 42.7 / 34.2 / 34.7 / 33.3 | +9 / +1 / +5 / +2 % |
| usqrt ke r1 / r2 / r3 / r4 | 79.3 / 87.5 / 108.2 / 108.1 | 78.0 / 85.3 / 105.5 / 106.5 | -2 / -2 / -2 / -2 % |
| horner x8 0.31 r5, full rule | 616.8 (wall 980) | 537.8 (wall 890) | **-12.8 %** CPU, -9 % wall |
| horner r5 base run only (cold vs warm, same code) | 183.3 (wall 222) | 99.3 (wall 109) | -84 s, all of it serial |
| horner r2 -> r3 / r3 -> r4 base run (measured reusable) | | | -2.2 % / -0.4 % of the base run (~ -1 % / 0 % of the rule) |
| fibcall r3 (file from r1), full rule, 0.31 / 0.20 | 91.1 / 86.6 | 86.9 / 87.9 | -4.6 / +1.6 % |

Cost of the file: 12.6 MB (usqrt), 54 MB (horner) per kind of run; written once per base run, read once.

**Share of a task.** On a sizer run like horner's (5 rounds, 2 bands), only the last round gains (~80 s of CPU per band,
all on the serial base run); the other rounds gain 0-2 % of their base run. That is ~2-3 % of the run's rule CPU
(~160 s of 5 rounds x 2 bands x ~620 s, if band 0.20 gains as 0.31 does: not run), and with the rule at 47-67 % of a
trip / u8b task's CPU (research/data/speed/unseen/), ~1-2 % of a task's CPU and about as much of its wall. On small kernels (usqrt) it is inside the noise either way. The in-place
sizer (size_step.sh) is NOT measured: if its consecutive calls move as little as horner's last round, each would gain up to
~half its base run; that is the one measurement that could change this verdict.

**Verdict.** The exact incremental reuse the brief asked for exists only for tighten.walk's tables in rounds where the
sizer moved almost nothing; it is built, exact on every check run here, and worth ~1-2 % of a task. The large repeat the
profile saw is repeat of values, not of reads, and the work it would skip is the big walks that read the changed pins. I
would not land rule_inc for speed unless the in-place sizer shows otherwise; the levers that touch the same cost on every
round are the longest-walk loop (288 confined longest walks = 65 of horner's ~180 s base run, 8x their shortest twins)
and rule_c's C walks.

## 5. Farm check prepared (NOT filed)

ruleval_inc.sh (research/cluster/requests/) + rvinc_task.sh + sdf_perturb.py (research/data/speed/rule/inc/), over the
175 v30 routes of rv3_routes.txt: per route COLD (ruleval_any.sh, CA_INC_DIR exported: OLD ignores it), WARM (NEW again
on the same inputs: every table carried) and STALE (the route's SDF with every 50th nonzero INTERCONNECT +300 ps, OLD cold
vs NEW reading the unperturbed route's file: the walks over a moved arc must be refused), each at 0.20 and 0.31, plus the
knife-edge rule cold and warm: 8 comparisons a route, all must be SAME. Plus a negative-control column (NEW +
negctl_nc2.patch on the perturbed route at 0.31, its own file): expected DIFFERENT on most routes (at 500 / 37 it was
SAME on usqrt, which is why the perturbation is 50 / 300). Time / mem have no history: set them from
ruleval_v3's status.txt before filing; file it only after ruleval_v3 passes (rule_inc sits on v3).

## What this does not show
- No memory kernel: no sizer run with its rounds' inputs was kept (/tmp had only horner, usqrt, fibcall; the ffm
  helper's if_loop_3 run keeps xray.sdf for its last round only). The farm check covers memory kernels cold / warm /
  perturbed, not real consecutive rounds.
- Not the in-place sizer (inplace/size_step.sh, 18 corner_audit calls on a u8b task): its consecutive calls may move
  even less than auto_size's rounds, and then most calls would be "late rounds" (up to ~46 % of each base run). That
  is the one place this could matter; measure it there first (meas_chain.sh on two consecutive size_step.sh inputs).
- Horner band 0.20 was not run (0.31 only); usqrt and fibcall both bands where listed.
- One route per kernel, on a node at load 70-90: CPU differences of a few % on usqrt are inside the noise.
- Not combined with rule_c's rulefast8 (C walks): with those, the carried CPU shrinks by whatever they save on the
  same walks.
- The farm check (rvinc_task.sh) has NOT run, not even locally: test one task before filing.
- Value-level reuse (early cutoff) was estimated, not built: the measured output repeat (58-99.5 % of per-line
  sensitivities identical, research/data/speed/rule/repeat/) is its upper bound, and the walks it would still have to
  recompute are the cost.

