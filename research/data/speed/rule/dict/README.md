# rule_dict: skew.walk in the forked runs -- the profile, and an exact speed-up of its graph sync (on top of rulefast7 v3 + rulefast8_c)

A helper of the research agent made this, 2026-12-22 09:12-13:41 UTC. Nothing in the shared tree was changed, nothing
was committed there or filed. OLD = HEAD 2106402e04 + rulefast7_v3.patch (04acc999c5263bdf) + rulefast8_c.patch
(08efd9786de27341), committed locally in that order (both applied cleanly); _walkc-929caf8fb0a7233a. NEW = OLD +
rule_dict.patch (sha256 prefix 5aeb0defb96a47c4; _walkc-806f57a6e62c1fea, printed by every NEW run). Inputs: the kept
sizer rounds in /tmp/bot/speed/rule/rounds (horner s2 x8 r1-r5, usqrt s1 x2 r1-r4, fibcall r1 / r3; routed with
npnr_a18 8eb763d9512916cd per ../README.md). No route was built for the profile or the bar; the local farm task rebuilt
one (toolchain line below).

## 1. The profile: where skew.walk's time goes (horner x8 r4, band 0.31, OLD)
Instrumented build (tools/instr2.py + instr4.py: thread CPU, user / sys and minor faults per part of each _walkc.walk
call; per-fork rusage from wait3; the parent's GC time from gc.callbacks; profiling only, outputs unchanged), two runs
(prof/horner_r4_031_prof2.txt, _prof3.txt):

| part of skew.walk (C), forked runs, 2782 calls | thread CPU s | minor faults |
|---|---|---|
| graph sync, rows_for (each fork's new graph dicts vs the kept rows) | **52.5 / 51.6** | 1.53 M |
| the rest of the sync: arguments, stops_sync, binc_sync | 6.7 / 6.9 (binc_sync alone: 5.47 in prof9) | 0.21 M |
| relaxation loop | 14.2 / 14.4 | 76 k |
| per-level dicts: PyLong / tab / pred | 1.0 + 9.6 + 8.1 = **18.7** / 20.7 | 1.39 M |
| crossing seeds; resumed level's read | 1.8; 0.6 | |
| whole calls | 94.4 / 96.2 | 3.25 M |
| (parent, 531 calls: whole calls) | 4.4 / 5.7 | |

(whole rule run 464 / 481 s CPU; forks 362 / 370 s, 123 k minor faults a fork.)
- **rule_walk's "62 s building per-level dicts in the forks" was mis-attributed.** Its timer for that part (instr.py's
  rw_ta) was not initialised on a resumed walk's first level, and in practice counted from the call's start: it also
  took in the graph sync of every resumed walk. Split exactly: dict build 18.7 s + resumed walks' rows_for 40.7 s +
  their binc sync ~2 s = its 60.6 s. The dict build is 286 ns a pin in the forks vs 189 in the parent.
- **GC is not it.** The forks run with gc disabled (ca_fast.Pool: gc.freeze() before forking, gc.disable() in the
  fork). The parent's GC: 18 485 collections, 8.7-9.7 s thread CPU, 0 objects collected (usqrt r1: 5 240, 1.8 s, 0).
  That is 2 % of horner's rule and 4 % of usqrt's, in the parent, outside the walk: a lead (gc.freeze() after the
  base run's parse, or a higher threshold), not touched here.
- **Sharing identical levels is not worth it** (tools/instr3.py, prof/*prof2*): of the levels a fork makes again, 1.2-24 %
  equal the base run's level item for item (4.2 % of the pins of resumed skew.walk walks).
- A cProfile of OLD (prof/cprofile_horner_r4_031_v3c.txt): _walkc.walk is the largest single item of the forks (22.6 %
  of the profiled fork time); the parent spends 28 s in fork() itself (3.4 GB parent).

### Why rows_for cost 52 s
skew.walk's C loop keeps each graph it walks as arrays (one Rows per dict) and, for a dict seen anew, starts from the
kept graph that matches it best and checks every row: the same list object -> kept; else the same arcs -> kept; else
re-read. A forked run's walked graphs are new dicts (ca_fast copies the base run's and replaces the changed pins'
rows), so each fork scans ~4.7 graphs x 62 k rows (458 k arcs). Two things made that scan slow:
1. **Rows re-read only for str identity** (prof/usqrt_r1_031_prof4u.txt "reread why"; prof/str_objects_horner_r4.txt):
   row_same compared an arc's pin with `d != names[dst]` -- the object _walkc's names[] kept first. tighten.parse_sdf
   makes one str per arc (63 870 of horner's 80 068 pins have more than one object; a pin's key object is never one of
   its arc objects), so 13-29 k rows of 62 k were re-read from scratch per scan although their arcs were the same
   (usqrt: 6-15 k of 33.5 k per scan with the same text; 120-130 rows a scan really differ: the scaled lines).
2. **No row found by identity**: the parent's kept graphs were the base run's own (tighten's false-arc cut rebuilds
   every row; skew.main's side-pruned graph is made afresh each call), while a fork copies its graphs from ca_fast's
   cached base graphs -- the parse cache (install.raw), routed_graph, side_pruned and their lap cut
   (prof/graph_provenance_usqrt_r1_031.txt: 98-99 % of a fork graph's rows are the very lists of one of those). The
   kept rows were never those lists, so every row was compared arc by arc (~0.7 us a row: 4-5 cache misses an arc).

## 2. The patch: rule_dict.patch (cells/verify/_walkc.c + research/tools/ca_fast.py; applies after rulefast8_c.patch)
Speed, not semantics: what a walk reads is unchanged -- every kept row is still made to equal its dict's row (the
same pins, weights, feedback flags, in order) before the loop runs; only how the sync finds that out changes.
1. **row_same compares a pin by text** when it is not the very object names[] kept (same_pin: exact str, same length,
   same storage kind, same code points -- what str == compares). node_id() keys pins by text (`ids` is a dict), so
   re-reading the arc would give that pin the same id, and (src, d) in feed exactly when (src, names[dst]) is.
2. **pick_base prefers identity**: a kept graph scores 1025 per sampled row that is the dict's own list object, 1 per
   row with the same arcs (was: 1 either way), so the base a fork starts from is the one whose rows it can skip.
3. **_walkc.prime(D)** keeps dict D's rows now (rows_for, as a walk on D would), with the latest kept graph's feed /
   fsrc; **ca_fast._prime()**, called by Pool.run in the parent before it forks, primes the parse cache's graphs,
   routed_graph's, side_pruned's and, for each lap cut the base run made (_DER "lap_cut": its side-pruned graph's
   fingerprint and cut pins), that side-pruned graph less those pins, made once and kept (_PRIMED), as
   skew.lap_cut_edges makes it. A fork's sync then finds ~99 % of its rows by identity. A feed that differs is found
   by the sync's own feed check (equality; a full read if not equal), as before.
4. **Two binc caches per caller** (NSB 2 -> 4: slots s and s + 2 serve the callers' slot s): a call takes the one
   already synced to its binc dict (identity), else the least recently used. A fork's skew.walk alternated between
   skew.main's binc and rule A''s, and each switch re-scanned every storage node's input list (binc_sync 5.47 s of
   horner's forks with steps 1-3). Each cache is synced exactly as the one cache was.
Profile with steps 1-3 (prof/horner_r4_031_prof9.txt, same instrumentation): the forks' rows_for 52.5 -> 3.9 s,
skew.walk in the forks 94.4 -> 46.0 s, binc_sync 5.47 s. With step 4 too (prof/horner_r4_031_prof10.txt): binc_sync 5.47 -> 4.22 s, but
stops_sync 0.01 -> 0.32 s (each cache keeps its own stops: 175 of 2782 calls read them again), the sync in all (SY)
9.97 -> 8.64 s: **step 4 is worth ~1 s a horner round (~0.2 % of the rule)**; rows_for 3.51 s, skew.walk in the forks
42.5 s (one run each; the parts step 4 does not touch moved by up to 0.9 s between the two runs).
usqrt r1: rows_for 1.57 -> 0.36 s (prof/usqrt_r1_031_prof2u.txt, _prof8u.txt). The four steps are made by
tools/mk_rowsame.py (1), mk_prime.py (2, 3) and mk_binc.py (4) from rulefast8_c's tree; they reproduce the patched
files byte for byte.

### Tried / looked at, not done (measured)
- Building the per-level dicts presized, immortal names / pred tuples: rule_walk measured 1.8 and 5.3 s of its
  (mis-attributed) 60.6 s; the dict build is 18.7 s a horner round in all -- not pursued.
- Interning pin names in tighten.parse_sdf would make step 1 unnecessary but touches the parser every audit uses;
  step 1 does the same inside _walkc.
- A fork-local clone of a parent's kept graph still takes a reference to each of its 124 k objects (copy-on-write
  faults: 1.0 s of horner's forks); left as is.

## 3. The bar: OLD vs NEW, byte for byte (rows/bar_rows.tsv)
tools/cmpab2.sh with SBS=1 (tools/queue.sh, tools/bar_order.txt): the rule as flow v30 runs it (tools/rule_run.sh:
the in-place step's environment, CA_JOBS=1), OLD and NEW started together on the same kept round, under the same load;
every file the rule writes + its stdout compared, out dirs / trees replaced by one token, the WALL line and skew's
"walk() compiled" line dropped (ruleval.sh's normalizer). 11 kept rounds x 2 bands:

| round | band | verdict | OLD CPU s | NEW CPU s | NEW/OLD |
|---|---|---|---|---|---|
| usqrt/r1 | 0.31 | SAME(9 files+stdout) | 40.4 | 37.4 | 0.927 |
| usqrt/r1 | 0.20 | SAME(9 files+stdout) | 34.1 | 32.7 | 0.959 |
| usqrt/r2 | 0.31 | SAME(9 files+stdout) | 31.4 | 30.0 | 0.955 |
| usqrt/r2 | 0.20 | SAME(9 files+stdout) | 29.4 | 28.8 | 0.982 |
| usqrt/r3 | 0.31 | SAME(9 files+stdout) | 28.6 | 28.4 | 0.994 |
| usqrt/r3 | 0.20 | SAME(9 files+stdout) | 28.0 | 29.1 | 1.037 |
| usqrt/r4 | 0.31 | SAME(9 files+stdout) | 29.3 | 28.2 | 0.961 |
| usqrt/r4 | 0.20 | SAME(9 files+stdout) | 30.1 | 28.3 | 0.942 |
| fibcall/r1 | 0.31 | SAME(9 files+stdout) | 97.1 | 92.0 | 0.947 |
| fibcall/r1 | 0.20 | SAME(9 files+stdout) | 90.0 | 84.3 | 0.937 |
| fibcall/r3 | 0.31 | SAME(9 files+stdout) | 80.0 | 75.1 | 0.939 |
| fibcall/r3 | 0.20 | SAME(9 files+stdout) | 78.0 | 74.3 | 0.953 |
| horner/r4 | 0.31 | SAME(9 files+stdout) | 438.4 | 404.4 | 0.922 |
| horner/r4 | 0.20 | SAME(9 files+stdout) | 447.1 | 404.7 | 0.905 |
| horner/r5 | 0.31 | SAME(9 files+stdout) | 439.7 | 393.6 | 0.895 |
| horner/r5 | 0.20 | SAME(9 files+stdout) | 443.7 | 448.5 | 1.011 |
| horner/r1 | 0.31 | SAME(9 files+stdout) | 735.1 | 682.6 | 0.929 |
| horner/r1 | 0.20 | SAME(9 files+stdout) | 607.9 | 569.3 | 0.937 |
| horner/r2 | 0.31 | SAME(9 files+stdout) | 472.1 | 434.9 | 0.921 |
| horner/r2 | 0.20 | SAME(9 files+stdout) | 501.6 | 429.9 | 0.857 |
| horner/r3 | 0.31 | SAME(9 files+stdout) | 451.3 | 423.4 | 0.938 |
| horner/r3 | 0.20 | SAME(9 files+stdout) | 439.4 | 408.4 | 0.929 |

All 22 SAME. Every OLD run printed _walkc-929caf8fb0a7233a, every NEW run _walkc-806f57a6e62c1fea (the builds
intended). Per-arm wall / user / sys: rows/bar_times.txt.

### Whole-rule CPU, OLD vs NEW, side-by-side pairs (the same rows; user + sys of the whole rule run)
| kernel | pairs | OLD CPU s (sum) | NEW CPU s (sum) | ratio of sums | ratio min - max | mean of ratios |
|---|---|---|---|---|---|---|
| usqrt | 8 | 251.2 | 242.9 | 0.967 | 0.927 - 1.037 | 0.970 |
| fibcall | 4 | 345.1 | 325.6 | 0.944 | 0.937 - 0.953 | 0.944 |
| horner | 10 | 4976.2 | 4599.8 | 0.924 | 0.857 - 1.011 | 0.924 |
| all | 22 | 5572.5 | 5168.4 | 0.927 | 0.857 - 1.037 | 0.944 |

- **Gain: NEW takes 0.924 of OLD's CPU on horner x8 (ratio of the 10 pairs' sums; pairs 0.857-1.011), 0.944 on
  fibcall (0.937-0.953) and 0.967 on usqrt (0.927-1.037); 0.927 over all 22 pairs, i.e. ~7.6 % off a horner x8 round
  (~37 s of ~500 s). That is below the ~10 % the brief set for an exact gain** (horner x8, the target, comes closest):
  by the brief, the profile (section 1) is the result. The patch is delivered checked, for the research agent to
  weigh: it removes what it set out to remove (rows_for 52.5 -> 3.9 s a horner round), but the rule's CPU is mostly
  elsewhere (see section 7).
- The node ran at load 27-100 on the job's 16 CPUs (10-17, 20-25 on NUMA node 0; 40, 41 on node 1; the arms were not
  pinned). A pair shares that load, so the ratio of sums is fair, but single pairs scatter: horner r2 0.20 0.857,
  r5 0.20 1.011 (its NEW arm: user 344.8 vs 352.6 s, sys 103.7 vs 91.1 s). Run again side by side with OLD pinned
  to CPU 10 and NEW to CPU 11, both on node 0 (rows/repeat_horner_r5_0.20.tsv): SAME, 417.8 -> 382.5 s, 0.916. The
  1.011 was scatter; the bar's row is kept in the table as measured.

## 4. Knife-edge rule (rows/rows_ke.tsv)
tools/kechain.sh -> tools/ke_cmp.sh: research/tools/ouredge/ke_rule.sh (measured band, every guard off, trim mode;
KE_D=K_bench_gen) on each round's routed.json / xray.sdf / sizes.vh, OLD then NEW (sequential, so its CPU columns are not
pairs), every file under rule/ + ca.txt + stdout, rv3_task.sh's normalizer. CA_JOBS=1 here (rv3_task.sh uses 2; the
outputs do not depend on it -- the farm task in section 6 runs it at 2).

| round | knife-edge rule, OLD vs NEW | OLD CPU s | NEW CPU s | ke_rule's last line (NEW) |
|---|---|---|---|---|
| usqrt/r1 | SAME(10 files+stdout) | 60.1 | 63.1 | ke_rule: 3 short row(s); 22 line(s) moved |
| usqrt/r2 | SAME(10 files+stdout) | 69.5 | 68.7 | ke_rule: 0 short row(s); 8 line(s) moved |
| usqrt/r3 | SAME(10 files+stdout) | 82.6 | 82.2 | ke_rule: 0 short row(s); 7 line(s) moved |
| usqrt/r4 | SAME(10 files+stdout) | 83.6 | 81.2 | ke_rule: 0 short row(s); 7 line(s) moved |
| fibcall/r1 | SAME(10 files+stdout) | 168.0 | 160.8 | ke_rule: 7 short row(s); 68 line(s) moved |
| fibcall/r3 | SAME(10 files+stdout) | 162.7 | 156.2 | ke_rule: 0 short row(s); 11 line(s) moved |
| horner/r5 | SAME(10 files+stdout) | 1334.6 | 1333.1 | ke_rule: 0 short row(s); 21 line(s) moved |
| horner/r4 | SAME(10 files+stdout) | 1333.1 | 1301.2 | ke_rule: 0 short row(s); 21 line(s) moved |

8/8 SAME. The CPU columns are OLD then NEW one after the other (not pairs). On horner they are nearly equal (r5
1334.6 vs 1333.1 s, r4 1333.1 vs 1301.2 s): little or no gain in that mode; why was not looked at. horner r4 ran
last, with CA_JOBS=3 (ke_rule hardly uses them: 1246 s wall for 1333 s CPU).

## 5. Self-check and negative controls (rows/selfcheck_*.txt, rows/nc_rows.tsv)
The self-check build (tools/mk_selfcheck.py on a copy of NEW): RDC_CHECK=prefix makes _walkc compare, after every
graph sync that scanned, EVERY row of the dict against a fresh read (key / list identity, kid, count, dst / w / feedback
flag, in order: "SC" lines), and after every binc sync every storage node's kept input arcs against a fresh read of
binc.get(stop) ("BC" lines). Its rule outputs equal OLD's.

| run (band 0.31) | graph rows checked | bad | binc stop rows checked | bad | outputs vs OLD |
|---|---|---|---|---|---|
| usqrt r1 | 8 752 436 (125 459 accepted by text) | 0 | 1 289 960 (1 084 syncs) | 0 | SAME (9 files + stdout) |
| horner x8 r4 | 69 307 009 (1 115 scans; 232 167 accepted by text) | 0 | 14 047 120 (3 313 syncs) | 0 | SAME (9 files + stdout) |

horner r4: 1 656 of its 3 313 binc syncs took a second cache (slots 2 / 3), so step 4's cache is exercised.

Negative controls (tools/mk_selfcheck.py RDC_NC=1/2, tools/mk_selfcheck_nc34.py RDC_NC=3/4; usqrt r1 0.31, compared
with the bar's OLD run by tools/nccmp.sh):

| control | defect | self-check | end to end |
|---|---|---|---|
| nc1 | +1 ps on the first kept arc of every graph row the sync accepted by TEXT (step 1's new path) | 3 927 139 bad graph rows | DIFFERENT: lines.tsv, negative_sized.tsv, report.txt, verify.txt, stdout |
| nc2 | those rows' kept arcs in reverse order (the order the walk relaxes them in: a tie-break flip) | 58 745 bad graph rows | SAME |
| nc3 | +1 ps on the first arc of every stop row read into a SECOND binc cache (step 4's new cache) | 749 700 bad binc rows | DIFFERENT: lines.tsv, negative_sized.tsv, report.txt, verify.txt, stdout |
| nc4 | those rows in reverse arc order (tie-break flip) | 749 700 bad binc rows | SAME |

Each defect is caught by the self-check; the +1 ps ones also change the outputs. The tie-break flips do NOT change
usqrt's outputs: the end-to-end bar alone would not catch an order bug there; the self-check (order compared arc by arc)
does, and it reports 0 on both kept inputs above.

## 6. The farm task, run locally (rows/local_task5/)
keep/rvd_task.sh (-> research/data/speed/rule/dict/rvd_task.sh: rv8_task.sh's body with the third patch, its sha256
checked) run as the farm runs it: fresh worktree at d734a8a95e with rule_dict.patch and rvd_task.sh copied in, TASK=5
(rv3_routes.txt line 5: research/data/pred8v29/specs/branchloop_s1.spec, npnr_a18), JOBS=2, under taskset (CPU 15
during the rebuild, CPUs 13-15 from 12:36 UTC); 2283 s wall, 1646 s CPU. toolchain.sh passed; task.txt names nextpnr
8eb763d9512916cd. Result (rows/local_task5/result.txt):

    status=SAME branchloop 1 SAME SAME 137 124 compiled:2 route=rebuilt(trimmed_fasm_779e6a70._not_00000000) SAME 209 277

the rule at 0.20 and at 0.31 SAME (every file + stdout), the knife-edge rule SAME; the route was rebuilt (trimmed fasm
779e6a70, as in rule_walk's task 5). Its times are wall seconds of runs that shared 1-3 pinned CPUs: not a speed result.

## 7. What this does not show
- It does not show the 175 routes: that is the request (keep/ruleval_dict_NOT_FILED.sh), prepared, NOT filed.
- Exactness rests on the bar (11 rounds x 2 bands, 8 knife-edge rounds, 1 farm route), the self-check on two inputs
  (usqrt r1, horner x8 r4 at 0.31: every row of every synced graph and binc) and the negative controls (usqrt r1). No
  proof covers a list or set mutated in place after a sync kept it (same object, other contents): the one cache relied
  on that too (the same identity tests; the dict watchers see only the dicts). Step 4 lengthens how long a cache is
  kept (two per caller), so it rests on it a little more: grep finds no in-place change of `stops` in cells/verify or
  research/tools, and binc's lists are appended only while a binc is built (skew._incoming, corner_audit's,
  ca_fast.incoming), before any walk gets it; each cache keeps its own stops (stops_sync is per slot).
- Speed: CPU pairs at load 27-100 on a shared node; no idle-machine numbers; the per-part numbers are from an
  instrumented build (its own overhead). Step 4's own gain is ~1 s a horner round
  (prof9 vs prof10, one run each): it could be dropped with little loss, which would also drop the longer cache
  lifetime above; that would need the bar again.
- Not touched: the dict build (18.7 s a horner round), the relaxation loop (14-15 s), the parent's GC (8.7-9.7 s, 0
  objects collected), fork() and copy-on-write (28 s in fork(); 120 k minor faults a fork, ~28 M a horner round).
