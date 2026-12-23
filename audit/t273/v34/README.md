# T273 v34 rule-set audit (auditor helper "v34"; FINAL)

Scope: research 5b6a08845e "v34 RULE SET LANDED" (landing.patch d84ec212, 11 parts + F4-F6), parts NOT covered by the
other helpers (B1 ixrow_v2, B2 sosize, B3 benchclk). Everything below is my own scripts / runs / code reads; research's
tests were not used as evidence. Scripts: out/scripts/ (copied at the end). Trees (detached worktrees, nothing committed):
- `post` = 5b6a08845e (the landed tree), `pre` = 9a1333c2b2 (its parent);
- `qw`   = 5b6a08845e with part 3 (rulefast combined_at_a3cb.patch d15e2a76) reversed (`git apply -R`, clean);
- `qa`   = 5b6a08845e with part 2 (a115_raw.patch 1955e5b6) reversed (clean).
- NEG / trace trees (5b6a08845e + one edit each, never committed): ng1 _walkc.c twalk +1 ps when dst % 997 == 13;
  ng2 ca_fast ck_key without early_pin; ng3 lap_cut_fp registers the wrong graph's fp in a fork; ng4 median_hop_inc +1 in
  a fork; ng5 hit counters only. Also f4 / pl (RULE_CORNERS flips; pl = 9a1333c2b2 + landing.patch) and farmhead (77c406cf8e).
Routes: shipped seed routes taken read-only from $SHARED/rcache (no board_rebuild), own md5 checks (scripts/mkroute.sh;
out/mkroute_*.log): sdf = spec SDF on all; trimmed fasm = spec FASM where the spec has one; xray SDF made fresh by the
post tree's xray_delay.py from the untrimmed route (TC = npnr_a18 8eb763d9512916cd, the routes' own).

(status: FINAL 20:35 UTC. Verdict table, could-not-check list and bottom line at the end.)

## (1) Composition
- Every committed part patch has the md5 land34 lists (stack_parts_v3.txt): racemc_sd0 b1fa0f6f, a115_raw 1955e5b6,
  rulefast d15e2a76, ixrow_v2 c9c2969f, benchclk fe64048a, benchclk_v2 c406dc13 (both committed copies equal), sosize_v3
  161f518c, derive_ro 8ad5c4a7, rejudge_corners_v2 c57fb217, ixtwin 1e353d03, station_row_report 9ddf82e5; landing.patch
  d84ec212.
- scripts/comp.sh: the 11 parts applied in order with `git apply` (committed copies read from 5b6a08845e) vs
  landing.patch alone, on `git archive` copies of BOTH 9a1333c2b2 and 26ab27ce75: `diff -r` of the whole trees = no
  difference at either base (the only diff output is a dangling symlink research/data/fofall/pilots present in every
  tree). Same 37-file set (out/comp/part_files.txt = landing_files.txt).
  NOTE: landing.patch is NOT a concatenation of the part patches: it is `git diff` of the stacked tree (mkstack.sh), so
  "byte for byte" holds for the resulting TREE, not for the patch text.
- 5b6a08845e vs 9a1333c2b2 + landing.patch (out/comp/post_vs_landing_files.txt): code differs only in auto_size.sh,
  corner/rule_static.sh, static/rule_code.sh (= F4 / F5 / F6, out/comp/F456.diff); the rest is JOURNAL / LOCK / R1
  README / the new research/data/signoff/v34/ directory. Nothing else rides along.
- Rule code, my own reimplementation (scripts/mycode.py: own file listing via git ls-files, own blob sha1, own sed-range
  emulation, own collation): 5b6a08845e -> **8775aff33888 under C** (= rule_code.sh under LC_ALL=C and C.UTF-8), and
  **75f79d396f02 under en_US.UTF-8** (= rule_code.sh under LC_ALL=en_US.UTF-8). 121 files, fn md5 32f09b2381d948cc.

- Locale: the farm task sorts like C. Evidence: the farm's rj_ship_a/49 code.txt (rule_code.sh --detail, tree 77c406cf8e,
  6ad3ba5224b9) is byte-identical (file order) to my local `LC_ALL=C` detail of the same tree and differs from the
  en_US.UTF-8 one (mycode: C 6ad3ba5224b9, en_US ef69211c4bed). So before 1aa177f1d4 only a local run under
  en_US.UTF-8 could disagree, and it disagrees on the CODE only (75f79d396f02 for 5b6a08845e): kernel_table refuses rows
  of another code, so the failure is a refused row, not a wrong verdict. After 1aa177f1d4 (export LC_ALL=C inside
  rule_code.sh; rule_code.sh is itself not hashed, so the code does not move) the code is locale-proof. Residual: other
  `sort` calls on the verdict path are locale-dependent only in token ORDER (rejudge_rule.sh rows= letters, rck_key's
  env lines), not in values.
- Coverage of the 37 part files by the code (out/comp/part_files_hashed.txt): every changed file that the static
  re-judge executes is hashed (cells/verify/{_walkc.c,skew.py,tighten.py}, ca_fast.py, corner_audit.py, race_mc.py,
  signoff_audit.py, signoff_size.py, station_row.py, rejudge_rule.sh, and auto_size.sh's RULE_CORNERS= + rule() +
  race_check()). I checked the imports / subprocess calls of every hashed Python file: all resolve inside RULE_PATHS
  (bdc/hs is imported by corner_audit only when an input.mlir sits beside the route: never in a re-judge).
  NOT hashed but verdict-relevant elsewhere: research/tools/verdict/signoff_verdict.sh + corner_tri.py (the suite's B
  verdict), inplace/size_step.sh (the in-place sizer's stop = what ships), suite/suite_one.sh, eventgraph/bench_gate.sh
  + cells/gls/ps/{gsplit,bench_sta,kwin_sum}.py (GLS bench verdict / period), static/collect_rejudge.py (which rows
  enter tables). By rule_code.sh's own definition (the static re-judge) none is a gap, but 8775aff33888 does not
  identify the suite verdict or the sizer that the same landing changed.

## (4) F4 / F5 / other knobs (out/f45/)
- F4 (f4_rulecode.txt): on a scratch worktree of 5b6a08845e, RULE_CORNERS "slow fast" / "slow" / "fast slow" give
  8775aff33888 / f5610edb4b1f / 6c0331e1a984 (rule_code.sh and mycode agree); on 9a1333c2b2 + landing.patch (pre-F4)
  rule_code.sh gives c52cb4fbabec for all three. rck_key (f4_rckkey.txt, the function evaluated with dummy inputs):
  post 1832aec8d5e387f8 vs 2b972d183af1b26d; pre-F4 a345250b99419238 both. CONFIRMED.
- F5 (f5_rulestatic.txt): post's rule_static.sh on mul_s1 exits 2 with the refusal line. Pre-F5 tree: exits 1
  ("RULE_CORNERS: unbound variable", set -u) -- it already failed loudly; README's "rule() would run no corner" is not
  what happens (it aborts), so F5 is a clearer message, not a closed hole.
- Other knobs that change rule() output but not the code: rule() itself passes through BD_SKEW_MUXN, BD_SKEW_E_JOIN,
  BD_SKEW_E_JOIN_DEPTH, PYTHONHASHSEED, BD_SKEW_STEER_SELF, CA_JOINAWARE; the hashed Python reads (grep of os.environ)
  BD_PEERS_CELL, BD_RAM_GUARD_PS, BD_SKEW_AND_JOIN/E_JOIN_DEBUG/GATE_LAPS_OFF, CA_ALLCONS, CA_BENCHCAP(_OWNJOIN,_PS),
  CA_CELL_BAND, CA_CHAIN_BAND_REL, CA_JOIN_PEERS, CA_MUX_PEERS, CA_ODD_LINKS, CA_PAD_SLOPE, CA_PAD_STALL_PS,
  CA_RAM_BAND, CA_SIZERULE(_FLOOR,_MLO), CA_TRIM, and outside CA_/BD_: CERET_SIGNOFF (ceret_gate.py: switches the Q gate
  between the band form and the corner form), XRAY_NEGCTL_WRONG_PIP / XRAY_PART / XRAY_DB (xray SDF). None is in the
  rule code (by design: it hashes code, the spec ENV carries the route's knobs and rejudge_rule.sh exports it), and
  result.txt records none of them. rck_key's env line covers CA_* / BD_* / PYTHONHASHSEED but NOT CERET_SIGNOFF. Note:
  under v34, rejudge_rule.sh still runs ceret_gate.py WITHOUT --signoff, i.e. the band-form Q gate (guards GUARD_LO /
  GUARD_HI at FAST_MIN / SLOW_MAX) unless CERET_SIGNOFF=1 is in the caller's env; no flow sets it.
  MEASURED (scripts/ceret_forms.sh; out/ceret/band_vs_signoff.txt): post's ceret_gate.py on the 8 routes' judged json
  + xray SDF, band form (what v34 runs) vs corner form (--signoff): worst guarded return band / corner = mul 169 / 310,
  prime 190 / 333, digitdiv 184 / 328, xorshift 139 / 286, tm12 285 / 460, sumi 188 / 335, edn 209 / 361,
  share_test_2 s3 **-77 (NEG, 2 neg) / +174 (ok)**. So on real routes the band form is the STRICTER one (by 141-252 ps;
  fail-closed), and on share_test_2 s3 it alone makes v34's re-judge emit a Q gating row (-77, fix=unfixable: land34's
  class (b)) that the corner rule would not. A future v34 wave would count such band-rule Q rows as (b). (a113's
  qs4_test construct shows the opposite sign is possible: band +12 / corner -70.)
  Also: ck_tools (rck_key) hashes the COMMITTED blob ids (git rev-parse HEAD:path), not the working files, so an
  uncommitted tool patch does not move the AUTO_CKPT memo key (rule_code.sh hashes working files).

## (2) rulefast (part 3) exactness on the LANDED stack under the corner rule (main item)
What research's evidence covers (read from R1/rulefast/EXACTNESS_R1.txt and $SHARED/helpers/rulefast/keep): the band
rule (mode S = rule() at 0.20 + 0.31), J = the then rejudge_rule.sh (bands), K = ke_rule.sh, on stack R1 = base +
divack_recut (NOT landed) + racemc_sd0 + a115_raw, with combined_at_R1.patch (same +/- lines as the landed
combined_at_a3cb.patch, other context); the two divider routes were R1 rebuilds, not shipped routes. The corner rule
(signoff_size.py under install_twin; sosize v3, part 6) did not exist in any arm. Only signoff_audit.py on binary_search
/ loop_path (59/59 files) at a3cb touched the twin. So nobody had compared part 3 on the landed stack.
My differential: `post` (5b6a08845e) vs `qw` (5b6a08845e minus part 3), the spec ENV exported as the flow does
(CA_JOBS=2 etc.), own RUNS per arm, then scripts/cmp.py compares EVERY regular file both arms leave (the rejudge OUT
dir, the whole RUNS tree incl. rule_slow/ rule_fast/ rule/ dirs, lines.tsv, sizes.vh, negative_sized.tsv, report.txt,
verdict.tsv, signoff_rows.tsv, the min/max SDFs, auto dir, race files, stdout) byte for byte after normalising only paths,
timestamps, wall seconds, rule_code/code_dirty tokens and the _walkc .so tag. Modes:
- J = the tree's own rejudge_rule.sh (the v34 static verdict: signoff_size.py --no-size at slow + fast, merge, dip gate,
  race_check under the spec's AUTO_RACE_Z);
- S = the same with sizing ON (scripts/rj_size.sh = rejudge_rule.sh minus the --no-size insertion): rule() exactly as
  auto_size.sh's sizer runs it, i.e. CA_FAST forks per line (this is where part 3's fork-time paths run: _prime,
  lap_cut_fp, median_hop_inc, the T.check memo's fork reuse, path_lv);
- B = signoff_verdict.sh (suite verdict; twin runs without CA_FAST) on 2 routes (queued).
Results so far (out/diff/<MODE>_<route>.txt):
| route | why | J | S |
|---|---|---|---|
| mul_example s1 (DSP umuli, 4 RAMs, S rows) | DSP + RAM; research ran it only under the bands | SAME 88/88 files | SAME 90/90 files (sizer proposal 13 lines changed in both) |
| prime s1 (control_merge arbiter, divider, Ix) | arbiter / divider; SHIPPED route (research used an R1 rebuild) | SAME 84/84 | SAME 86/86 |
| test_memory_12 s1 (RAM-heavy) | not tested by research | SAME 87/87 | SAME 89/89 |
| sumi3_mem s1 (RAM-heavy) | not tested by research | SAME 90/90 | SAME 92/92 |
| digitdiv s1 (divider) | shipped route (land34 task 136) | SAME 86/86 | SAME 88/88 |
| xorshift s1 x4 (H row) | shipped route (land34 task 190) | SAME 101/101 | SAME 103/103 |
| share_test_2 s3 (shared-op arbiter / station, Q row) | not tested by research | SAME 91/91 | SAME 93/93 |
| edn_fir s1 u4 (RAM FIR) | not tested by research | SAME (final table) | SAME (final table) |
Fork coverage of S (runs/S_<route>_post/ca/*/rule_{slow,fast}/lines.tsv): every line gets its c_rm_ps sensitivity,
i.e. one forked rule run per line per corner (mul 65, prime 68, tm12 20, sumi 37, digitdiv 58 lines), and the sizer
proposes changes on 5..13 lines a corner; lines.tsv / sizes.vh / negative_sized.tsv are among the SAME files.
Power of the harness (NEGs: 1-line edits in my own worktrees ng1 / ng2 of 5b6a08845e, J mode on mul_s1 vs post;
out/diff/NEG_J_mul_s1_ng{1,2}.txt):
- ng1: _walkc.c twalk adds +1 ps to an arc on the longest walk when dst % 997 == 13: DIFFERENT 5 of 88 files (rule B
  umem2 port B margin 1023 -> 1022 in report / signoff_rows / jd slow.tsv / tighten.log). A 1 ps error on ~0.1% of arcs is caught.
- ng2: ca_fast ck_key drops early_pin (the check() memo can serve one early pin's result for another): DIFFERENT 10 of
  88 files; rule D bridge_i.udut.umux0 goes +395 -> +516 (FAST) and +890 -> +1198 (SLOW), i.e. a wrong memo key fails
  OPEN (margin overstated), and the J differential sees it. So the check() memo IS exercised in the base run of a J re-judge.
Fork-only NEGs in S mode on mul_s1 (out/diff/NEG_S_mul_s1_ng{3,4}.txt): ng3 = lap_cut_fp registers the WRONG graph's
fingerprint in a fork; ng4 = median_hop_inc off by one in a fork. Both SAME 90/90: on mul these two fork-only branches
either do not run or do not reach any output, so the S differential has NOT shown power over them (median_hop_inc is
covered by the fuzz, 200000 cases; see the trace run below for which branches run at all).
Trace run (my tree ng5 = post + hit counters in those two branches, no behaviour change; out/diff/trace_ng5.txt): S on
tm12: 48 forks, every one takes lap_cut_fp's fork branch (base entry found) and median_hop_inc's incremental path;
prime: 150 forks, the same. ng5's outputs are SAME as post (89/89, 86/86). ng3 / ng4 on tm12 are SAME too
(out/diff/NEG_S_tm12_s1_ng{3,4}.txt). So these branches RUN in every fork, but an error of the kind I planted does not
reach any output: hop (median) is only rule B's fallback price when a line has no chain cost, and the lap-cut request
graph's walks evidently do not depend on the select pins the cut removes. For these two, the evidence is the code read
(+ the fuzz for median_hop_inc), not the differential. The memo (ng2) and twalk (ng1) errors DO reach outputs and are caught.
My J outputs at 8775aff33888 also equal land34's committed v3 re-judge (c52cb4fbabec) byte for byte: gating.tsv and
verdict_{slow,fast}.tsv of mul_example (task 49), prime (210), digitdiv (136), xorshift (190): 12 / 12 files (out/diff/vs_land34.txt).
(cmp.py note: the first S-prime and J-tm12 compares showed 1 DIFFERENT file each, runs/.../race_0/xray.log, whose only
difference is xray_delay's own wall-seconds field ('11132 nets, 12 s' vs '11 s'); I added that field to the
normalisation and re-ran every compare: all SAME.)
B mode (signoff_verdict.sh, the suite's verdict: signoff_audit at slow + fast x min / max / cmin_wmax / cmax_wmin /
twin, CA_FAST dropped there, so this exercises part 3's twalk / path_lv / corner_audit caches without ca_fast) on mul s1 and
prime s1: SAME 77/77 each. The first compare showed 13 DIFFERENT files per route: the *.time files (wall/cpu) and every
result.json, whose ONLY differing key is "code" (signoff_audit's hash of its own tools: 35eeacb849e2ecd6 vs
da6214ca19a138a8, different by design); I checked every result.json key by key, then normalised that field and skipped *.time.
cmp.py coverage check: os.walk does not descend into symlinked directories; every symlinked dir in work/ and runs/ points
either into the same arm's own tree (jd/slow -> rule_slow/jd/slow etc., compared under its real path) or at the
read-only input route (hw/, r/: identical for both arms), so no output file escaped the compare.
CPU new/old (post/qw, user+sys of the whole arm, contended node, n=1 per cell): out/diff/cpu.txt (final numbers in the
V-9 row). The gain is concentrated on prime and digitdiv (about 0.5); mul, tm12, sumi and xorshift are at 0.8-1.0.
Research's "S 0.60 (0.44-0.73), J 0.78, K 0.68" was measured under the bands; under the corner rule the sizer gains far
less on mul (0.94, against 0.73 under the bands).

## (3) racemc_sd0 (own test, out/racemc/own_test.txt; scripts/test_racemc_own.py)
Constructed inputs that are not research's (theirs: two zero-delay arcs): (negarc) both sides' arcs have NEGATIVE
delays, which race_mc clips to 0 at every model point (sd 0, mean 0); (n1neg) real delays with the late side faster
and N = 1 model point (pstdev 0, mean -1150 ps). Through each tree's race_find.report + race_pad.py (zmin 4.5):
pre 9a1333c2b2 PASSES both (z text "inf" -> 1e9, no row); post GATES both (z "degenerate" -> R! unparsed line).
Control (N = 2000, real delays): race_find line byte-identical in both trees (sha256 2d9e80ef6e437b23), z 7.09, no row.
(n1pos: sd 0 with mean > 0 still passes ("inf") in both trees -- by design; reachable only with N = 1, race_find runs
20000.)

## (5) Tally (scripts/tally.py over land34/results/rj/s11/*/{result.txt,gating.tsv}; out/tally/tally_s11.txt)
7/7 NOT-CLEAN; rows (a) 83 / (b) 4 (prime Ix n_index_31 / n_index_29 at both corners, fix=unfixable) / (c) 0; 87 rows.
H rows: prime 3, xorshift 1, all fix=line (counted (a), as stated). The committed rows carry rule_code c52cb4fbabec
(land34's v3 without F4-F6), not 8775aff33888.
HEAD -> parts 1-5 attribution (own, scripts/attrib2.py over land34 results/rj/head vs rj/s5, verdict_{0.20,0.31}.tsv
keyed by (rule, key); out/tally/attrib2_head_s5.txt): on all 7 routes every row whose status or margin changed, or that
was added/removed, is rule Ix (ixrow v2): 136 3 GATE -> COVERED, 178 1, 210 1 (prime's Ix n_index pair stays), 167/190
COVERED margins grow; 49/81 why-text only. Part 2's Ch effect is in report text only (mul/81 RAM-hold lines), and every
other changed line is path/header, the _walkc .so tag, or the verdict/triage count lines that follow the Ix moves
(scripts/attrib.py, out/tally/attrib_head_s5.txt). So 'every HEAD -> 1-5 change attributed' holds at row level
(whether ixrow v2 is SOUND is B1's item).

## (3b) a115_raw (code read; route diff post vs qa pending -> see below)
Plain words: rule Ch's delta (the shortest ack -> RAM payload path, at the corner's MIN under the twin) is now taken on
the RAW SDF arcs (a copy of parse_sdf's graph made BEFORE prune_dead), so a path through a LUT pin that the INIT ignores
counts (the select may glitch). Code read (tighten.py main 1957 / 2777, signoff_audit.install_twin 160-161):
raw is a superset of the pruned graph -> its shortest path is <= -> delta <= -> Ch bound (C best + delta) <= -> Ch margin
can only fall or stay: fail-closed in direction. The twin's hold_delta wrapper converts raw arcs to MIN through
WMIN, which is built from parse_sdf's full (pre-prune) graph, so the dead arcs are twinned too (a twin miss would fall
back to the MAX weight, the unsafe direction: my J runs report twin misses 0). `raw` is a fresh dict of copied lists, not
mutated afterwards (prune_dead edits `edges`).
Own route test (J mode, post vs qa = post with part 2 reversed, 4 RAM routes; out/diff/A115_J_*.txt, row check
scripts/a115_rows.py -> out/diff/a115_rows.txt): only Ch rows change value, and every changed one goes DOWN with
a115_raw (fail-closed direction); no gating.tsv / verdict_*.tsv changes on any route (Ch rows are far above 0).
- mul_example s1: 4 Ch rows a corner. SLOW 7837/8477/8718/8964 -> 7497/8137/8214/8460, FAST 3112/3366/3442/3559 ->
  2933/3187/3218/3335 (-179..-504 ps).
- edn_fir s1 u4: 4 Ch rows a corner. SLOW down 312..787 ps, FAST down 147..344 ps.
- test_memory_12 s1, sumi3_mem s1: values identical (raw = pruned shortest path there); only the "on raw arcs, formal
  A116" text changes.
Check: my mul J run's Ch rows (SLOW (a) 6163/6783/6724/6802) match the a115_raw README / LANDING numbers.

### (2b) own randomized differential of part 3's compiled / incremental code (scripts/fuzz2.py; out/fuzz/)
On the post tree's own compiled _walkc .so (806f57a6e62c1fea) vs the Python code it replaces, random graphs (cycles that
never improve, 0 / negative weights, stops as set/list, confine None / str / tuple / non-ASCII / empty prefixes, pins as
equal-text distinct str objects, rows as list/tuple, rows mutated IN PLACE and replaced between repeated calls to stress
the per-pin row cache, fallback inputs: float / bool / 2**63 weights, a dict subclass with its own get()):
- twalk vs tighten.walk's Python loop (T._WALKC = None), table AND insertion order: 131170 compared, 18830 correctly
  declined (None -> Python), 0 mismatches;
- path_lv vs a reference of skew.path_to's loop (cycles, None, missing, out-of-range levels): 35618 compared, 0 mismatches;
- ca_fast.median_hop_inc in a forked run (M.gen 1, same topology, new weights incl. 0 / negative) vs tighten.median_hop:
  200000 compared, 0 mismatches (value and type).
  (out/fuzz/fuzz2_post_50k.txt; N = 50000.)
- Power: the same script on the NEG tree ng1 (twalk +1 ps when dst % 997 == 13, longest) finds 11 mismatches in 500
  iterations (out/fuzz/fuzz2_ng1_NEG.txt).
(My first fuzz.py priced back arcs so that improving cycles were possible; those cases only drive the 100000-pass
guard in Python and the run timed out. I killed it; fuzz2.py fixes the generator. No result was taken from fuzz.py.)

<!-- TABLE START -->
## Verdict table
| id | claim quoted | verdict | evidence (my files / commands) | note |
|---|---|---|---|---|
| V-1 | "land34/landing.patch (md5 d84ec212..., 37 files). It is 11 parts, in order" (v34 README) | CONFIRMED | scripts/comp.sh; out/comp/ (all part md5s; parts applied in order == landing.patch tree at 9a1333c2b2 AND 26ab27ce75, diff -r empty; 37 files) | landing.patch is the git diff of the stacked tree, not a concatenation: byte-for-byte holds for the TREE |
| V-2 | "Three additions by the main session" (F4-F6) and nothing else on top | CONFIRMED | out/comp/post_vs_landing_files.txt, F456.diff | 5b6a08845e - (9a1333c2b2 + landing) = auto_size.sh, rule_static.sh, rule_code.sh + docs/JOURNAL/LOCK only |
| V-3 | "Rule code: 8775aff33888" | CONFIRMED (under C collation) | scripts/mycode.py (own reimplementation): C/C.UTF-8 8775aff33888; en_US.UTF-8 75f79d396f02 | locale-dependent until 1aa177f1d4; farm sorts like C (rj_ship_a/49 code.txt order = my LC_ALL=C detail); mismatch is fail-closed (kernel_table refuses) |
| V-4 | the rule code covers what the re-judge runs | CONFIRMED for the static re-judge; it does NOT identify the suite verdict / sizer | out/comp/part_files_hashed.txt; import read of every hashed .py | unhashed but verdict-relevant: signoff_verdict.sh, corner_tri.py, size_step.sh, suite_one.sh, bench_gate.sh, gsplit/bench_sta/kwin_sum, collect_rejudge.py |
| V-5 | rulefast "EXACT: no verdict, gating or report line HEAD -> parts 1-5 on 7 routes x 2 bands is attributable to it" (LANDING part 3) | CONFIRMED as stated, but the evidence was under the BANDS and --no-size only | scripts/attrib.py, attrib2.py; out/tally/attrib*_head_s5.txt (row-level: only Ix rows move HEAD -> 1-5; part 3's only trace is the _walkc .so tag) | the corner rule (parts 6/8) and the sizer's forks were not in research's comparison |
| V-6 | (implied by landing it in the corner rule) rulefast is exact on the LANDED stack | CONFIRMED on 8 shipped routes, both corners, J (static verdict) and S (sizer, one fork per line), plus B (suite verdict) on mul + prime | scripts/drive.sh, run_arm.sh, cmp.py; out/diff/{J,S,B}_*.txt: every regular file of OUT + RUNS + stdout SAME, post vs post-minus-part-3 (B after masking signoff_audit's own tool hash) | NEGs ng1 (1 ps on 0.1% of arcs) and ng2 (memo key w/o early_pin, fails OPEN +395 -> +516) are caught (out/diff/NEG_J_*); fork-only NEGs ng3 (lap_cut_fp wrong fp) / ng4 (median_hop_inc +1) are NOT seen on mul or tm12 although a trace shows both branches run in every fork (48 / 150 forks): for those two the evidence is code read + fuzz; routes include DSP + RAM (mul), RAM-heavy (tm12, sumi, edn), arbiter/divider (prime), shared-op arbiter (share_test_2) |
| V-7 | part 3's compiled / incremental code gives "the same value" / "the same table" (ca_fast, _walkc docstrings) | CONFIRMED (fuzz) | scripts/fuzz2.py; out/fuzz/fuzz2_post_50k.txt: twalk 131170, path_lv 35618, median_hop_inc 200000 compared, 0 mismatches; NEG tree ng1: 11 mismatches in 500 | random graphs incl. in-place row edits (row cache), confine edge cases, fallback inputs |
| V-8 | check() memo: "a guard function by what it computes -- its code, its closure's values" (ca_fast guard_key, rulefast7) | OVERSTATED (not exact in general; unreachable in the landed flow) | scripts/neg_guardkey.py; out/neg/neg_guardkey.txt: closure (0,200) vs (0,200.0) -> memo returns -370 for -370.0; a mutable closure object changed 0 -> 50 -> memo returns stale -170 for -220; qw (no part 3) SAME | landed guards are corner_audit's req_guard lambda over one spec's a_frac / a_min (+ T.SLACK in the key) and the memo is per process (one spec): no reachable case found. The memo hit also skips signoff_audit's CR["check"].append; b_value counts identical records once, so no row changes (code read) |
| V-9 | rulefast CPU, R1: "S: n=5 mean 0.60, range 0.44-0.73" (band rule) | OVERSTATED for the landed corner rule | scripts/cpu.py -> out/diff/cpu.txt (post vs qw, user+sys, contended, n=1 per cell) | new/old CPU under the corner rule: S: n=8 mean 0.80 range 0.38-0.97 pooled 0.77 (dd 0.38, edn 0.97, mul 0.94, prime 0.48, st2 0.90, sumi 0.96, tm12 0.97, xs 0.82); J: n=8 mean 0.84 range 0.47-1.00 pooled 0.74 (dd 0.47, edn 0.98, mul 0.95, prime 0.49, st2 0.92, sumi 0.96, tm12 1.00, xs 0.96). Research (bands): S mean 0.60, range 0.44-0.73, pooled 0.52; mul 0.73 there vs 0.94 here. The gain is real on dividers (dd, prime), small elsewhere |
| V-10 | racemc_sd0: "R1 constructed: PASS on the stack, FAIL at HEAD" | CONFIRMED (own constructed cases) | scripts/test_racemc_own.py; out/racemc/own_test.txt: negative arcs clipped to 0 (sd 0, mean 0) and N=1 with mean -1150 ps: pre z "inf" -> PASS; post z "degenerate" -> R! gating row; control (N=2000) line byte-identical, z 7.09 | fail-closed by code read (sd 0 and mean <= 0 -> degenerate). sd 0 with mean > 0 still prints inf/passes by design; reachable only with N = 1 (race_find uses 20000). race_mc's corner lines do not clip negative delays (the model points do); real arcs.tsv have zero-delay arcs but no negative ones |
| V-11 | a115_raw: delta on raw arcs; "Ch rows on the 2 RAM routes move (mul_example 0.20: +5119/+5012 to +4818/+4711, matching its README)" | CONFIRMED (fail-closed) | code read (tighten.py 1957/2777, install_twin 160); out/diff/A115_J_*.txt + a115_rows.txt: post vs qa on 4 RAM routes under the CORNER rule: only Ch rows move, all DOWN (mul -179..-504 ps, edn -147..-787 ps), tm12/sumi text only; no gating/verdict file changes | the band numbers (+5119 -> +4818) are land34's; I checked the corner-rule equivalent. The twin's WMIN covers the raw (dead) arcs too; twin misses 0 |
| V-12 | F4: "a change of RULE_CORNERS alone moved neither the rule code nor the memo key" (before) and does now | CONFIRMED | out/f45/f4_rulecode.txt, f4_rckkey.txt: post "slow fast"/"slow"/"fast slow" -> 8775aff33888 / f5610edb4b1f / 6c0331e1a984; pre-F4 c52cb4fbabec x3; rck_key 1832aec8... vs 2b972d18... (pre-F4 a345250b... both) | research's 800ac9215629 / 5eae85a7e3ac reproduce with my script on the pre-F6 tree; their "HEAD 782ee5c78773" I could not reproduce (tree state unstated); the property holds either way |
| V-13 | F5: rule_static.sh "refuses (exit 2)"; "Evaluated alone, rule() would run no corner" | CONFIRMED (refusal); OVERSTATED (the hole) | out/f45/f5_rulestatic.txt: post exit 2 with the refusal; pre-F5 exit 1 "RULE_CORNERS: unbound variable" (set -u) | before F5 it already aborted loudly; F5 is a clearer message, not a closed fail-open |
| V-14 | env knobs: the code hashes code; spec ENV carries knobs | CONFIRMED with GAPS listed | out/README (4): knobs read by rule()/hashed Python not in the code: BD_SKEW_*, BD_PEERS_CELL, BD_RAM_GUARD_PS, CA_* (BENCHCAP, CELL_BAND, JOIN_PEERS, MUX_PEERS, ODD_LINKS, PAD_*, RAM_BAND, SIZERULE*, TRIM, ...), PYTHONHASHSEED, CERET_SIGNOFF, XRAY_NEGCTL_WRONG_PIP, XRAY_PART, XRAY_DB | CERET_SIGNOFF is in neither the code nor rck_key; v34's rejudge still runs ceret_gate.py in BAND form (no --signoff) and no flow sets CERET_SIGNOFF. rck_key hashes committed blobs, not working files |
| V-15 | "7/7 NOT-CLEAN; 83 (a) / 4 (b) / 0 (c)" | CONFIRMED (at c52cb4fbabec) | scripts/tally.py; out/tally/tally_s11.txt: 87 gating rows = 83 (a) + 4 (b: prime Ix n_index_29/31 x 2 corners) + 0 (c); H rows prime 3 + xorshift 1 counted (a) | the committed rows carry c52cb4fbabec, not 8775aff33888; my J re-runs at 8775aff33888 reproduce gating.tsv / verdict_{slow,fast}.tsv byte for byte for mul (49), prime (210), digitdiv (136), xorshift (190) (out/diff/vs_land34.txt) |
| V-16 | "the 7-route re-judge reproduces the farm's verdicts at HEAD, and every HEAD -> 1-5 change is attributed" | CONFIRMED | land34 head arm vs farm rj_ship_a (+ ar/37 prime): status / rows / worst equal on 7; scripts/attrib2.py: every changed/added/removed verdict row HEAD -> 1-5 is rule Ix; out/tally/attrib*_head_s5.txt | whether ixrow v2 is sound is B1's item |
| V-17 | v34 README: "The sign-off moves from the band rule (0.20 / 0.31 nominal bands with a guard) to the prjxray corners" | OVERSTATED for the C-element return gate (Q) | rejudge_rule.sh:86 and auto_size.sh:258 call ceret_gate.py without --signoff (band form: FAST_MIN / SLOW_MAX x GUARD_LO / GUARD_HI) unless CERET_SIGNOFF=1, which no flow sets. scripts/ceret_forms.sh -> out/ceret/band_vs_signoff.txt: on 8 routes the band form is stricter by 141-252 ps; share_test_2 s3: band -77 (Q gating row in my J run, fix=unfixable = class (b)) vs corner +174 (ok) | fail-closed on all 8 real routes measured, but the verdict depends on an env knob outside the code and rck_key, and band-rule Q rows would be tallied as (b) in a v34 wave |

Differential (post vs post-minus-part-3, every output file; out/diff/<MODE>_<route>.txt):
| route | J (static verdict) | S (sizer, forks) | B (signoff_verdict) |
|---|---|---|---|
| dd_s1 | SAME 86/86 | SAME 88/88 | - |
| edn_s1 | SAME 96/96 | SAME 98/98 | - |
| mul_s1 | SAME 88/88 | SAME 90/90 | SAME 77/77 |
| prime_s1 | SAME 84/84 | SAME 86/86 | SAME 77/77 |
| st2_s3 | SAME 91/91 | SAME 93/93 | - |
| sumi_s1 | SAME 90/90 | SAME 92/92 | - |
| tm12_s1 | SAME 87/87 | SAME 89/89 | - |
| xs_s1 | SAME 101/101 | SAME 103/103 | - |

## What I could not check
- Routes: only the 8 shipped seed routes I could take from $SHARED/rcache (video_filter s1 and share_test_1 s1 were rcache
  misses; no x8 route; no board_rebuild run: the routes are rcache copies whose sdf / trimmed fasm md5s I checked against
  the specs). Exactness on the other ~240 routes is inferred, not shown.
- Two fork-only branches of part 3 (lap_cut_fp's fingerprint reuse, median_hop_inc's value): a trace shows both run in
  every fork, but errors I planted in them (ng3, ng4) reach no output on mul or tm12, so the differential cannot vouch for
  them; their exactness rests on the code read (and on the fuzz for median_hop_inc).
- Mode K (ke_rule.sh, research's third mode) not run: it is a knife-edge band tool, not on the v34 verdict path.
- The farm itself: no farm access. "Farm sorts like C" is inferred from the farm's committed code.txt file order;
  "HEAD reproduces the farm" is a comparison of committed outputs (land34 head arm vs rj_ship_a), not my own HEAD run.
- Exactness under knob values other than each spec's ENV (CA_JOBS, CA_* / BD_* overrides) and under a sizer that moves
  many lines at once (my S runs move what the rule moves: e.g. 13 lines on mul).
- racemc_sd0 on a real degenerate route: none exists (real arcs.tsv have no negative arcs; race_find runs N = 20000), so
  only constructed inputs.
- a116_q3_gather (needs a gather_s4 rebuild) not run, as land34 also says.
- Soundness of parts 4 (ixrow v2), 5/5b (benchclk), 6 (sosize v3), 7, 9, 10: other helpers' items or out of scope;
  I checked them only for composition and coverage by the rule code.
- research's "HEAD rule_code 782ee5c78773" in the F4 test: not reproduced (tree state unstated); F4's property holds on
  my own trees.
- Process note: on my own scratch worktrees f4 and pl I used `git checkout -- auto_size.sh` once each to undo a temporary
  edit (pl was then restored by copy from the landing tree and diffed clean). Besides `worktree add`, I ran git apply / apply -R /
  archive / show / log / diff / ls-files on my own detached worktrees only. Nothing was committed anywhere.

## Bottom line
1. The landed tree is exactly the 11 parts plus F4-F6 (identical trees at both bases). Rule code 8775aff33888 reproduces under C collation. Before 1aa177f1d4 it was locale-dependent, and a mismatch fails closed.
2. rulefast (part 3) is exact under the landed corner rule. On 8 shipped routes (DSP, RAM-heavy, arbiter, divider), both corners, the J verdict and S sizer runs are byte-identical with and without part 3, and so is the B suite verdict on 2 routes. A fuzz of 366k comparisons found 0 mismatches, and the twalk and memo NEGs are caught. Two fork-only branches rest on code read and fuzz only. Research's own evidence covered only the bands and no-size runs.
3. The check() memo is not exact in general. My constructed NEG (int vs float closure, mutable closure) returns stale or mistyped results. I found no reachable case in the landed flow. A wrong memo key fails OPEN (NEG ng2: +395 became +516), so any future change to the guards needs care.
4. racemc_sd0 and a115_raw do what they claim and fail closed. In my own tests the degenerate cases become R! gating rows, and Ch margins only fall (by 147-787 ps), with no verdict change on 4 RAM routes.
5. F4 works. F5 refuses, but the case it closes already aborted loudly. 7 NOT-CLEAN, 83 (a) / 4 (b) / 0 (c) recomputes at c52cb4fbabec. CERET_SIGNOFF and other env knobs are outside the rule code. v34's re-judge still runs the band-form Q gate, which was stricter on all 8 routes I measured; on share_test_2 s3 it alone adds an unfixable Q row (-77 ps band vs +174 ps corner).
