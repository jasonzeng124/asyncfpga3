# s11ab: open work 11(a), the synthesis A/B as a farm request (np_s11a), with a desktop smoke run

Helper of afpga-npnr, 2026-12-24 20:00 to 03:30 UTC. Spec: research/data/synth11/{HANDOFF.md, PREDICTION.md} on
origin/claude/research (9859dca1bb5; the same files are in the pins' tree). Nothing here is committed or filed: the
caller copies `np_s11a.sh` to `npnr/cluster/requests/np_s11a.sh` and files it after (a) the s11t patches are in
`npnr/data/s11t/` (done, caller 20:3x), (b) `lane2_synth_json.patch` and `runt_busy_flop.patch` (this folder, two
more abc9 judge fixes the smoke found) are committed as `npnr/data/s11ab/*.patch`, with `collect_s11.py` beside them, and (c) m14 is on the farm and its sha /
literal are written into the request's `NPW` / `NPLIT` lines (placeholders now: the request refuses to run with them).

## Files
| file | what |
|---|---|
| `np_s11a.sh` | THE REQUEST, self-contained (header + body + the 192-row pack inline). Scrub grep clean. `np_s11a.head.sh` = its editable head (the file = head + `pack_s11a.tsv` + 3 closing lines) |
| `runt_busy_flop.patch` | NEW, needed by A1: cells/gls/ps/gen_runt_mon.py (the runt monitor on every suite draw) finds bench_busy by its flop where abc9 drops the net name (md5 6710c9af7e3b6c39f904b49526647647). For the repo: `npnr/data/s11ab/runt_busy_flop.patch` |
| `lane2_synth_json.patch` | NEW, needed by A1: lane2.sh copies the route's synth JSON beside the routed JSON, where kwin_start.patch's flop search looks (md5 34b7d378027abdb5d896fb9c91e844cc). For the repo: `npnr/data/s11ab/lane2_synth_json.patch` |
| `PREDICT.txt` | research's prediction and decision rule copied, what the request changes against it (forms, control, annotation gate), npnr's own expectation per arm |
| `collect_s11.py` | the judge for the results: kernel-only table per arm, every gate re-derived fail-closed, the decision rule. For the repo: `npnr/data/s11ab/collect_s11.py` (the request header names that path) |
| `pin_s11.sh` | `pin_s11.sh S11T_DIR NPV NPW`: prints the PINS.txt line (`rule_code=X flow_code=Y`) and the `s11_head` the farm rows will carry, for a set of s11t patches; and which m13-hashed files the patches move |
| `mk_pack.py`, `pack_s11a.tsv`, `farm_hist.py`, `farm_hist.tsv`, `tasks_rows.tsv` | the packing: m13 farm walls of the sample's routes (v34c1 / v34c2) -> LPT tasks |
| `smoke.sh`, `smoke_pack.tsv` | the desktop smoke: the request's body as a farm task runs it, one row per run, under the lane lock |
| `ytext_check.sh`, `ytext_check.txt` | the yosys `-p` text build_bench.sh renders, pins vs pins + synth_arm.patch, per BD_SYNTH_ARM |
| `smoke_rows.tsv`, `smoke_judge.txt`, `smoke_lines.txt` | the final-tree smoke rows through collect_s11.py; every smoke run's full result line |

## 1. How the request runs (`np_s11a.sh`)
`#CLUSTER array=1-13 cores=16 mem=64G time=600`. Each task, in its checkout of claude/npnr:
0. Refuses at once (every row FLOW-FAILED, nothing built) while `NPW` / `NPLIT` are the placeholders (tested), or when
   `$SHARED/npnr/tc/m14`'s nextpnr is not of sha `NPW` or lacks the literal `NPLIT`.
1. Copies its inputs off this branch: `npnr/data/s11t/{sdf_unescape_all,kwin_start}.patch` (S11T_APPLY) and
   `npnr/data/s11ab/{lane2_synth_json,runt_busy_flop}.patch` (NPA, md5-checked), all required: missing = every row FLOW-FAILED at once, nothing
   built (checked on the desktop); the optional `npnr/data/s11ab/PINS.txt`, and its rows from the inline pack. Any other `npnr/data/s11t/*.patch` is listed in
   task_s11.txt and NOT applied (a `synth_arm.patch` there must be research's bytes, else FLOW-FAILED); the other helper's
   folder also holds `npnr_twins_m14.patch` (a nextpnr patch) and a copy of synth_arm.patch, so this matters.
2. Checks out research's v34.1c pins `7c175acc381` (code ea5c9fd7c4c + pins; fetched if the checkout lacks it) and runs
   research's own `v34_check` there: rule_code f21ecea3e632, flow_code c8694ee0c33b, fingerprints.
3. Applies `research/data/synth11/synth_arm.patch` from that tree (md5 217d839b...), then the s11t patches, then
   the two NPA patches, with `git apply --index`; edits v34_build.sh's `v34_tc` to take `$SHARED/npnr/tc/$NPV` and
   `NPW` instead of m13 and its sha (two seds, checked; part of the commit and the flow code); computes the patched tree's codes (research's rule_code.sh and v34_flow_code), checks them
   against PINS.txt if present, writes them into `research/data/v34/v34_code.sh` (in neither path list), and commits
   locally with a fixed author / date / message: every task makes the SAME commit (desktop: `pin_s11.sh` and the
   depth smoke task both gave 833310972e3a for the no-s11t tree; e2af1fd3f4f8 for all patches with m13; with m14 it changes again, see 5). `v34_check` must pass again on the patched tree. Lanes
   (lane2.sh) check out HEAD, so they build the patched build_bench.sh.
4. Runs its rows, P=8 at a time, longest first: each row = research's `v34_build.sh` UNCHANGED (TASK=1 ROWS=<line>),
   in its own worktree of the local commit, with its own RUNS / OUT / TMPDIR / process session, `BD_SYNTH_ARM` set
   (abc9 / depth) or unset (base), `GATE_ANNOTATE=1` (the annotation gate PREDICTION gate 5 asks; the v34 body does not
   set it), `COMPILE_SLOTS=3`, and `SHARED=$SHARED/npnr/s11/s11a/<head>/<arm>` with npnr/tc/m14 linked in, so
   v34_build's sizer state ($SHARED/v34state/<rule code>/<row>) is per arm (the three arms of a row share a row number
   and, with no RULE_PATHS change, research's rule code).
5. Adds the s11 fields to the row's ONE result line (before ` || suite:`) and copies a trimmed set of its files to
   `$OUT/<arm>_r<row>/` (~60-170 KB a row), scrubbed (no farm path, user or node name). A finished row is also kept in
   `$SHARED/npnr/s11/s11a/<head>/done/`, so a rerun of a killed task restores it instead of rebuilding it; an
   unfinished row resumes from v34_build's own sizer state.
6. Limits: a row is stopped (its whole session) at 3x its estimate (at least 60 min, at most the task's time left -
   10 min) -> `status=TIMEOUT`, state kept for a resume part; a row whose 1.5x estimate no longer fits is not started
   -> `status=NOT-STARTED`. A resume part = the same file under a new name with `array=` the tasks that have such rows.
   The campaign's last request deletes `$SHARED/npnr/s11/s11a` once the results are on claude/cluster.

Per row, the s11 fields: `s11_arm s11_head s11_patches s11t s11_rev34 s11_armlog s11_synth s11_luts annot_smax
annot_meas s11_rss_mb s11_threads s11_tl_s` (header of np_s11a.sh). `collect_s11.py` re-derives CLEAN from the line
fail-closed (collect_v34.py's 13 checks + s11_arm, s11t=applied, the arm's text in yosys and in every build log,
annotation DONE/0 at both kernel-window runs, bits EQUIVALENT, both controls ok; one tree and one pair of codes for all
rows), builds the kernel-only table per arm and applies PREDICTION.md's decision rule. Tested on synthetic rows made
from real m13 farm lines (gates, not-judged, duplicate guard, ADOPT / REJECT paths) and on the smoke rows below.

## 2. Packing and cost
- Sample: PREDICTION.md's 16 kernels at one form each = the v34 refresh's pick where it differs from the table's
  (varshift u4, xorshift u8, fold64 u4, horner u8, countloop u8: the refresh has no x4 form; crcu8 u4: refresh pick
  NONE, the table's form kept) and the table's elsewhere; seeds 1-4; x 3 arms = 192 rows (tasks_v34.txt line numbers).
- Estimates: the m13 farm wall of the same (kernel, form, seed) (v34c1 / v34c2, 60 rows, `farm_hist.tsv`); crcu8 s2-4
  and collatz64 s4 have none (kernel mean). Every arm gets the base estimate.
- Tasks: the three arms of a (kernel, seed) stay together (one node; a lost task loses whole triplets), at most one u8
  triplet a task (memory), 5 triplets = 15 rows a task (task 1: 12), dealt to the task with the least predicted makespan
  (`mk_pack.py`). Predicted makespan 2.0-3.0 h a task (sum 30.7 h), longest row horner u8 s2 3.04 h.
- Cores: the v34 body's real threads are 2.05 (mean CPU / wall over the 60 m13 rows at cores=2, phase_prof with
  unseen children; median 1.82); 8 rows x 2 = cores 16. The desktop smoke row used 1.43 threads (crcu8, pinned to 2 CPUs
  on a desktop at load 8-10).
- Memory: mem=64G for 8 rows. The smoke row's peak (sum of RSS over its session, which counts shared pages more than
  once) was 2.9-4.1 GB on crcu8 u4 (s11_rss_mb), the largest single process 1.79 GB (time.txt). v34 itself gave a row 16G (x8: 32G alone); its PREDICTION bounded maxrss at 8 GB (x2 / p8 / u4) and
  20 GB (xorshift u8). Hence the one-u8-triplet cap. Not measured here: a u8 row's peak (horner u8 takes ~3 h).
- Cost at the m13 farm walls: 192 rows, 197 row-h, ~400 core-h of CPU (x 2.05); reserved (16 cores x each task's
  makespan) ~490 core-h, ~590 with 20 % for 8 rows sharing a node. 13 tasks x 16 cores = 208 cores (<= 300, 13 tasks):
  one round, ~3-4 h of wall once submitted. Worst case (every task at its 600-min limit): 2080 core-h; the per-row limits
  make that unreachable short of a hang in every row. PREDICTION.md's own estimate was 650-1150 core-h for 128 tasks at
  a21-era walls.
- The toolchain is m14 (the caller, 20:3x: m13 + the C++ un-escape + its REV at ea5c9fd7c4c + both s11t patches;
  due 05:00 UTC as `$SHARED/npnr/tc/m14`). On m13 the committed sdf_unescape_all.patch moves three files the
  in-process round hashes (tighten.py, corner_sdf.py, arb_fork.py: `pin_s11.sh` and the abc9t smoke row show it), so
  every round would fall back to research's Python step: the a21-era rows (Python step, v34.1b) took 1.55x the m13
  rows' wall on the same 30 (kernel, seed)s, i.e. ~300 row-h, ~620 core-h CPU, ~760-900 reserved. m14 keeps the
  in-process round, so the m13-based numbers above hold if m14 runs as fast as m13.

## 3. The desktop smoke (crcu8 u4 seed 1, tasks_v34.txt row 76, `smoke.sh`)
The request's own body, run as a farm task runs it (one row a run, P=1), with `TC=tc/m13` (byte-identical to the farm's
m13, 9bddef0ae9102339; the request's `S11_NPV=m13` smoke override), CPUs 6-7, nice 10, under the lane lock. Each row
then removed its lane worktrees and RUNS (prune by the request itself); OUT is ~170-230 KB a row.

| run | tree | status / clean | kwin smax / meas (ps) | k_lut / dline | sizer | draws, bits, ctl | wall s |
|---|---|---|---|---|---|---|---|
| base | pins + synth_arm (f2d5ee0cc80f) | PASS CLEAN | 576218 / 305639 | 384 / 73 | rulec:3/3 | 2/2, EQUIV, ok | 790 |
| depth | pins + synth_arm (833310972e3a) | PASS CLEAN | 641459 / 333957 | 391 / 80 | rulec:4/4 | 2/2, EQUIV, ok | 770 |
| abc9t | + both s11t patches (9d01975f3552) | FAIL NOT-CLEAN: kwin no-monitor | NA / NA | 385 / 75 | rulec:0/3 | 0/2, EQUIV, - | 603 |
| abc9f | + lane2_synth_json (c3c0ae036d77) | FAIL NOT-CLEAN: suite draws | 626195 / 321345 ok | 385 / 75 | rulec:0/3 | 0/2 ("none"), EQUIV, - | 517 |
| basef | c3c0ae036d77 | PASS CLEAN | 576218 / 305639 | 384 / 73 | rulec:0/3 | 2/2, EQUIV, ok | 677 |
| depthf | c3c0ae036d77 | PASS CLEAN | 641459 / 333957 | 391 / 80 | rulec:0/4 | 2/2, EQUIV, ok | 737 |
| **abc9g** | + runt_busy_flop (e2af1fd3f4f8: THE REQUEST'S TREE on m13) | **PASS CLEAN** | 626195 / 321345 | 385 / 75 | rulec:0/3 | 2/2, EQUIV, ok | 587 |
| **baseg** | e2af1fd3f4f8 | **PASS CLEAN** | 576218 / 305639 | 384 / 73 | rulec:0/3 | 2/2, EQUIV, ok | 687 |
| **depthg** | e2af1fd3f4f8 | **PASS CLEAN** | 641459 / 333957 | 391 / 80 | rulec:0/4 | 2/2, EQUIV, ok | 727 |

(wall = time.txt, the whole task; wall_s in the row is v34_build's. abc9t and abc9f ran to the end; the judge failed
them. Not shown: a base / depth / abc9 run without the s11t patches stopped on purpose
when the s11t patches arrived, and the refusal run.) `smoke_judge.txt` = collect_s11.py over abc9g / baseg / depthg:
all three CLEAN with every gate, the table and "nothing judged" (one seed). `smoke_lines.txt` = every run's line.
What the rows show:
- **Every column and gate is on every row** (the full lines are in `smoke_rows.tsv` / the OUT folders): status, clean,
  why, rj, so_slow / so_fast, classes, kwin_smax / kwin_meas with status and verdict, area with k_lut and k_dline_lut,
  sdf, fasm, rule_code / flow_code / dirty flags, nextpnr, sizer, wall_s, the s11 fields (s11_arm, s11_head,
  s11_patches, s11t, s11_rev34, s11_armlog, s11_synth, s11_luts, annot_smax / annot_meas, s11_rss_mb, s11_threads,
  s11_tl_s) and the suite's bits / draws / kwin / ctl_fail / ctl_flip. `collect_s11.py` re-derives each row's gates.
- **Base reproduces the farm.** The base row equals the farm's m13 row of the same route (v34c1_s task 10) in every v34
  field (sdf f75cdb54, fasm c480ca9f, kwin 576218 / 305639, area, so_slow / so_fast); only flow_code differs (the knob).
  The s11t and npnr patches change nothing on base or depth (basef / depthf = base / depth: same sdf, kwin, area).
- **BD_SYNTH_ARM unset gives the same yosys text** (`ytext_check.txt`: pins vs pins + synth_arm.patch, IDENTICAL, 481
  bytes); s11_armlog=0/3 on base, 3/3 on the arms; s11_synth = the arm's own text in the judged lane's yosys log.
- **The sizer runs in-process on m13 at the no-s11t tree** (`sizer=rulec:3/3`, pnr.log "sizer: in-process rounds";
  depth 4/4). On every tree with sdf_unescape_all.patch m13 refuses each round ("research/tools/corner_sdf.py differs
  from research 203d...") and falls back to research's Python step (rulec:0/N): expected, and the reason for m14. The
  request's `s11_rev34=` names the three moved files on every row.
- **Two more abc9 judge bugs** (the same class as HANDOFF 3.2, found by this smoke, fixed here, both in the request):
  1. abc9t: kwin_start.patch's flop search needs the synth JSON beside the routed JSON; the v34 lanes copy only the
     routed JSON into HW, so the monitor fell back to the `$0\req_core` D net and found no start: kwin no-monitor.
     `lane2_synth_json.patch` copies it (abc9f: kwin ok at both corners, base / depth unchanged).
  2. abc9f: every suite vertex draw died silently: bench_gate.sh (set -e) -> build_ps.sh -> gen_runt_mon.py "no placed
     driver for bridge_i.bench_busy": abc9 reintegrates flop outputs under `$abc9_ops` names, so the net is gone (also
     from the synth JSON); the next-state LUT keeps yosys' name `...bridge_i.$0\bench_busy[0:0]`. `runt_busy_flop.patch`
     takes the one SLICE_FFX that LUT drives (and the named net where it exists, as before). Re-run of one draw by hand
     on the kept abc9 route: PASS 12/12, runts on 126 nets (as base / depth), 48 KWIN lines; then abc9g: CLEAN.
  Neither touches a file m13 / m14's in-process round hashes (lane2.sh, gen_runt_mon.py), so m14 is not affected.
- **One seed of one kernel is not a result**, but for the record (crcu8 u4 s1, vs base): abc9 kwin_smax r 1.087, meas
  1.051, k_lut 1.003, suite GLS kernel window 1.085; depth r 1.113 / 1.093, k_lut 1.018, GLS 1.112. abc9's bench (the
  test equipment, synthesized with the same arm) misses 12 ns at slow-max by 214 ps, so its bench clock is 14 ns there
  (bench_p_smax=14000): the kernel window does not include the bench.
- **The refusals work**: with `npnr/data/s11t/kwin_start.patch` missing every row is FLOW-FAILED at once and nothing is
  built; with the NPW / NPLIT placeholders, the same ("the toolchain is not set"); an extra `npnr/data/s11t/*.patch`
  (npnr_twins_m14.patch, synth_arm.patch) is listed in skipped.txt and not applied, and a synth_arm.patch there that is
  not research's bytes refuses the task.
- **The done cache works**: a second abc9 run at the same tree restored the finished row in 12 s, building nothing.
- **Desktop vs farm speed**: base 758 s (wall_s) here vs 620 s on the farm (1.22x, desktop load 8-10 then); threads
  1.43-1.55 (pinned to 2 CPUs); summed session RSS 2.9-4.1 GB, the largest process 1.79 GB.

## 4. Predictions
`PREDICT.txt`: research's numbers and decision rule (PREDICTION.md, stamped 2026-12-23T20:03:01Z + addendum 20:14:11Z),
what this request changes against PREDICTION's plan (the v34 refresh's forms where they differ, a base arm in the same
request as the control, the annotation gate on), and npnr's own expectation, written before any arm row existed:
- A1 (abc9): geomean r 0.98 (0.95-1.01); bit-manipulation kernels 0.96, varshift u4 0.97; kernel LUTs 0.91; a 30 %
  chance of a new NOT-CLEAN class on horner / digitdiv / RAM kernels; ADOPT 25 % / INCONCLUSIVE 45 % / REJECT 30 %.
- A2 (depth): geomean r 1.02 (0.99-1.06); kernel LUTs 1.07; REJECT 75 %.
(The crcu8 smoke rows above came after; PREDICT.txt is unchanged.)

## 5. Open, for the caller
1. **Commit** `lane2_synth_json.patch`, `runt_busy_flop.patch` and `collect_s11.py` to `npnr/data/s11ab/` (the request
   refuses without the two patches; their md5s are in its NPA line). The s11t patches are already in `npnr/data/s11t/`.
2. **m14**: when built, set `NPW` (sha256 of its nextpnr-xilinx, first 16 hex) and `NPLIT` (a literal m14 has and m13
   lacks) in np_s11a.sh's toolchain lines, then run `scratch/s11ab/pin_s11.sh repo/npnr/data/s11t m14 <NPW>` and commit
   its first line as `npnr/data/s11ab/PINS.txt` (optional; the request then refuses a tree whose codes differ). The
   flow code depends on NPW (v34_build.sh's v34_tc is edited to name m14 and its sha), so the codes and s11_head on the
   farm will differ from the m13 smoke's (with m13: rule_code a95eb1adeb50, flow_code 0a8cce8c6bea, head e2af1fd3f4f8).
   Not smoked with m14 here (it did not exist before the deadline): a one-row local run with `S11_NPV=m14 S11_NPW=...
   S11_NPLIT=...` on `smoke.sh` would check it and that the sizer is back in-process (rulec:N/N).
3. **Memory**: one u8 triplet a task is a guess from v34's x8 budget (32G) and PREDICTION's 20 GB bound; no u8 row was
   measured here (horner u8 takes ~3 h on the farm). s11_rss_mb on the farm rows will tell.
4. **State cleanup**: the campaign's last request (or a resume part's last) deletes `$SHARED/npnr/s11/s11a`.
5. **Not in this request**: the Dynamatic-side abc9 (PREDICTION's second half), and a P3 start-test at the filing
   commit (the request is self-checking: v34_check before and after the patches, the m14 sha / literal, the codes).
6. **collect_s11.py** takes `--nextpnr <m14 sha16>` (else it requires one nextpnr value on every row).
