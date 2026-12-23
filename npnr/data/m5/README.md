# M5: the sizing round in-process in nextpnr's sizer

Branch `npnr-m5` (local, in `runs/m5/npnr`; never pushed): `76ddd9b2` merges `npnr-rulec` (M2-M4, `xilinx/rulec/`) into
`npnr-rcsz` (M1/M1b, the in-process xray pass), `b9b49184` adds the round, `f5d7eda6` fixes a comment.  Patch:
`repo/npnr/patches/m5/npnr-async-timing.patch` (`git diff e79c6b16 npnr-m5` at f5d7eda6).  Toolchains, made by
`build_m5.sh m5|m5c` (build dirs `build/m5`, `build/m5c`; build/dev's cmake line), from the tree committed as b9b49184
(their version string reads g76ddd9b2, where cmake was configured; f5d7eda6 changes a comment only):
- `tc/m5`, the flow build: nextpnr sha256 `844657a2f1dda43ab341af4502203548b86a4012cc0058954100db9253c670db`;
- `tc/m5c`, the harness build (`-DRULEC_PY_COMPAT=ON`): `99a451848e4268b1ae9ff4bada8f905a3e2c948859e7118af98189e94493478d`;
- `TC=tc/m5 cells/verify/toolchain.sh` and `TC=tc/m5c ...`: every patch fingerprint ok, rc 0.

In short: the harness build gives the Python step's routes and round files on countloop, horner x8 and
test_memory_10 (one gap: tied-row order in lines.tsv on test_memory_10, rulec's); the flow build differs from the Python
in 2 rounds of 14 (one line by one element each, at values within 6 ps of a boundary, no status changed); the round
is 2.3-10x faster than the step at equal load (the rule ~10x in CPU, 5-11x in wall at 2 cores), the races now its
largest stage; failures fall back to
the step and give the baseline route; the negative control is caught where it was planted.

## Design

`NEXTPNR_SIZER_INPROC=1` (opt-in) replaces, in each round of the in-place sizer (`xilinx/line_size.cc`), the step command
(research's `size_step.sh`) by `rulec::run_round()` (`xilinx/rulec/rulec_round.cc`).  What runs where:

| size_step.sh (08a7630309) | in-process (M5) |
|---|---|
| nextpnr writes routed.json, nextpnr.sdf | routed.json written AND kept as text; no nextpnr.sdf |
| xray_delay.py (or M1b's in-process xray files + stamp) | M1b's xray pass; its SDF text kept in memory; arcs.tsv + xray.log written (the races read arcs.tsv); no xray.sdf, no stamp |
| size_io.py cur -> sizes.vh | C++ (same text) |
| corner_audit.py x2 (background, CA_JOBS forks): corner_sdf.py (m36, chain 0.20) -> rule_B/soak.sdf; the rule; sizing | one std::thread per band: the corner SDF built in memory (byte-identical text to corner_sdf.py's; registered under its path, never written), rulec's graph from it and from the routed.json text (the in-memory input registry, `rulec_json.h mem_input_put`), rulec's Engine + Sizer |
| merge_rules.py | rulec's merge_rules (on the band dirs' files) |
| race check (n == 0 or round >= 3, AUTO_RACE_Z): race_find.py, race_kappa.py, race_pad.py | the same lines of size_step.sh run by bash (fork/exec), verbatim, on the round dir (research's Python) |
| size_io.py chains -> chains.tsv; status.txt; the summary line into sizer.log | C++ (same texts) |

The routed JSON text is parsed once for size_io / corner_sdf (shared by the band threads) and once per band by rulec's
reader (from the same in-memory text); the two bands run concurrently;
`NEXTPNR_SIZER_INPROC_THREADS=N` gives each band N sensitivity threads (default 1: the round uses 2 cores, as the
Python step's two background corner_audits do).

**Semantics** (research FOR-NPNR 12-23 06:45, no runtime knob):
- the flow build (`tc/m5`, the default compile): rulec at FULL precision with CANONICAL line / set orders;
- the harness build (`tc/m5c`, cmake `-DRULEC_PY_COMPAT=ON`, which defines RULEC_PY_COMPAT for rulec_round.cc only):
  the Python's roundings (`Options::py_round`) and CPython 3.12's set / line orders under PYTHONHASHSEED, so the round's
  files are the Python step's.  It exists for the port check against the Python step and the Python corpus.
- Both: the corner SDF is corner_sdf.py's text (integer ps: its rounding of each arc's banded value); it is the
  rule's input format, the same in both builds.  The roundings that differ are the rule's own (the line scale's
  int(round(w * f)) per arc, the int() of guards and margins).  The race scripts are research's Python in both.

**Item 2 (graph from memory):** done as option (b): rulec is fed the in-memory corner SDF text and routed.json text
(no files written or re-read for them), parsed by rulec's own readers.  Building rulec's Graph directly from
nextpnr's arc list and netlist (no text at all) is the next step (M6); the text parse is ~0.2 s of JSON and ~0.5 s of
corner SDF per band on horner, so it is not where the time is.

**Refusals (fall back, never guess):** `RoundUnsupported` when
- the research checkout's rule files (`$SZ_R`: size_step.sh, size_io.py, corner_audit.py, corner_sdf.py, ca_fast.py,
  merge_rules.py, tighten.py, skew.py, _walkc.c, arb_fork.py, xray_delay.py) are not 08a7630309's (FNV-1a 64 per file;
  `NEXTPNR_SIZER_INPROC_ANYREV=1` skips the check, a test hook);
- any environment knob the step reads has a value the port does not implement (AUTO_RULE_CORNERS other than
  "0.20 0.31", CA_BENCHCAP != 1, CA_TRIM=1, a CA_CELL_BAND other than m36/unset, ...; the full list is
  `RoundConfig::from_env`);
- the SDF or JSON text has a byte the Python would read differently (non-ASCII, CR, NUL), an SDF line corner_sdf.py
  does not know, or a listed instance missing.

**Fallback (item 3):** any exception in the round (a refusal, an I/O error, rulec's own checks) is logged as
`IN-PROCESS ROUND FAILED (...); FALLING BACK to the step command` (log_warning), the round's partial outputs are removed
(status.txt, chains.tsv, sizer.log, race files, inproc.txt, ca_*.txt, ca/, specs/), race_lines.txt is restored to its
state before the round, `inproc_failed.txt` records why, and, while the design is still as written, xray.sdf + its
stamp (from the kept text) and nextpnr.sdf are written; then the step command runs exactly as without M5 (an
unpatched size_step.sh runs xray_delay.py on nextpnr.sdf; a patched one takes the stamped xray files).  Test hook:
`NEXTPNR_SIZER_INPROC_FAIL=R|all[:stage]` (stage start, cur, corner, rule (before the band threads), merge, race
(only if the races run), chains, status; default rule).

**Unset (item 4):** the step command runs as before; nextpnr.sdf is always written (`sdf_always`), so the unpatched
size_step.sh works; M1b's in-process xray files with the stamp protocol are unchanged.  Tested: cl_p (countloop,
tc/m5, unset) gives cl_a's route (sdf 254909f6, fasm e4aa7797, routed w/o creator 1ca3114c) and every round file SAME.

**Other hooks (test only, to remove at adoption):** `NEXTPNR_SIZER_INPROC_NEGCTL=R:band:MACRO:delta` (a planted error:
delta elements on MACRO's final proposal at that band, in round R), `NEXTPNR_SIZER_INPROC_KEEP=1` (also write
ca/rule_B/soak.sdf); M1b's `NEXTPNR_SIZER_XRAY_KEEP=1` writes the round's xray SDF as xray.inproc.sdf (used on the
flow lanes below, so their rounds can be re-run offline; files only).

`rulec_round` (xilinx/rulec, `make rulec_round rulec_round_compat`) runs one round outside nextpnr on files (the
offline checks below), and its `--corner` / `--cur` modes run the pieces.

## Files a round writes

The same as the step's, by name and (harness build) by content: `sizes.vh`, `ca/seed1/pnr/{soak_xray.sdf,
soak_routed.json}` (links) + `sizes.vh`, `ca/rule_B/{sizes.vh, negative_sized.tsv, lines.tsv, report.txt, verify.txt}`,
`ca/rule/{sizes.vh, negative_sized.tsv}`, `ca_B.txt`, the race files and `specs/` (rounds >= 3), `chains.tsv`,
`status.txt`, `sizer.log`, `../race_lines.txt`; plus `inproc.txt` (the round's configuration and stage times).

Not byte-identical to the step's (by design):
- `ca/rule_B/report.txt`, `verify.txt`: rulec's texts (as in M2-M4; report.txt has corner_audit's section headings);
  `ca/rule_B/sens.tsv`: rulec's; no `arb_fork.log`, `skew.log`, `tighten.log` (the Python audits' logs), no
  `soak.sdf` (in memory; `_KEEP=1` writes it).
- `ca_B.txt`: the corner log (corner_sdf's lines, same counts) + the proposal line (the line the step copies into
  sizer.log, identical) + rulec's stats, instead of corner_audit's stdout.
- no `nextpnr.sdf`, no `xray.sdf` (in memory; written on a fallback).
- flow build only: `lines.tsv` row order (canonical) and its "NN ps left" margins (unrounded).

Who reads them later (origin/claude/research 92f4e5dfb2, grep of research/tools and research/data):
- the flow: `auto_size.sh` (summary.txt, race_lines.txt), `flowtrim.sh` (race_lines.txt), `edge_task.sh` (last
  round's sizes.vh), `board_rebuild.sh` / `rcache/seed.sh` (copy sizes.vh, status.txt, sizer.log, chains.tsv, race
  files, xray.log, ca_*.txt as an archive) -- all written identically, or copied only;
- one-off experiment scripts: `research/data/dctl/route_ship.sh` / `ds_ab.sh` copy the last round's
  `ca/rule_B/report.txt` and `results.py` / `results2.py` parse its "NEGATIVE at this corner (N" section: rulec writes
  the same headings and rows (the parser gives "0 neg (D29)" on both the step's and the in-process countloop r5);
  `unroll_collatz/keep.sh` and `rung_search.sh` grep `r*/ca/rule_c/report.txt` rows (rung_search runs its own step).
- no reader of a round's `soak.sdf`, `verify.txt`, `sens.tsv` or the audits' logs (the `$RUNS/ca/*/rule_*/soak.sdf`
  readers are auto_size's corner-audit dirs, not sizer rounds).

## Results

All lanes: `lane_m5.sh` (= M1b's lane_sz.sh: research's board spec with INPLACE=1, rebuilt by
`npnr/data/cyc/rebuild_variant_ip.sh` in `runs/m5/res`, research 08a7630309, its size_step.sh unpatched (md5 7a3c4ff0)),
same seed as the baselines, under the desktop's lock, nice 10; queue `queue_m5.sh` / `queue_m5b.sh`, log
`runs/m5/queue.log`; comparison `cmp_round.py` (every round file the step writes; routed.json compared without its
"creator" line, nextpnr's version string, which differs between any two builds); `final_md5.sh`.  Baselines: M1b's
Python-step lanes `runs/rcsz/cl_a` (countloop s1, tc/rc) and `runs/rcsz/hn_a` (horner s2 x8).

### (a) the port check: harness build (tc/m5c) vs the Python step

| lane | final sdf | fasm | routed.untrimmed (w/o creator) | rounds (status) | per-round files vs the step |
|---|---|---|---|---|---|
| cl_a (Python step) | 254909f6 | e4aa7797 | 02521783 (1ca3114c) | short 47 / 9 / 36 / 2 / clean 0, 509 elements | -- |
| **cl_c** (in-process) | **254909f6** | **e4aa7797** | b798fdb7 (**1ca3114c**) | the same | **SAME**: r1-r5 chains.tsv, status.txt, sizes.vh, sizer.log, ca/rule + ca/rule_B sizes.vh / negative_sized.tsv / lines.tsv, routed.json, arcs.tsv, race.txt / racek.txt / race_pad.txt (r3-r5), specs/ (26 files), race_lines.txt, summary.txt (seconds stripped) |
| hn_a (Python step) | 5378bc4f | d6e347d7 | 5517ee3a (2996f77e) | short 47 / 11 / 32 / 4 / clean 0, 690 elements | -- |
| **hn_c** (in-process) | **5378bc4f** | **d6e347d7** | 8192d1a4 (**2996f77e**) | the same | **SAME**, every file of r1-r5 as above |
| tm_p (Python step: tc/m5, NEXTPNR_SIZER_INPROC unset; test_memory_10 s2, 2 RAMB18E1) | 02b162cd | cdfc019d | b6101482 (5c8e846f) | short 4 / 7 / 6 / clean 0, 186 elements | -- |
| **tm_c** (in-process) | **02b162cd** | **cdfc019d** | **b6101482** (same build version line) | the same | every decision file SAME (chains, status, sizes.vh, sizer.log, rule and band sizes.vh / negative_sized.tsv, race files, specs/ (12), race_lines, summary); **except `ca/rule_B/lines.tsv` row order in r2-r4** (both bands; r1 identical): tied rows ("floor 1", D_ps 61) in another order -- see below |

Offline (`offline.sh`: `rulec_round` on the baseline's own round inputs, outside nextpnr): countloop 5 / 5 rounds every
file SAME (`runs/m5/off_cl`).

### (b) the flow build (tc/m5) vs the Python step

Offline first (the flow build's round on the Python step's own round inputs, `runs/m5/off_cl_fp`, `off_hn_fp`,
`off_tm_fp`):
- countloop: r1 differs, r2-r5 identical (sizes, negatives, chains, status, races, specs); horner: **all 5 rounds
  identical**; test_memory_10: r1 differs (the UCO line below), r2-r4 identical.  In every round `lines.tsv` differs
  in row order (canonical) and in its "NN ps left" margins (unrounded) only: macro / size / proposed the same.

The lanes:

| lane | final sdf | fasm | rounds (status) |
|---|---|---|---|
| cl_a (Python step) | 254909f6 | e4aa7797 | short 47 / 9 / 36 / 2 / clean 0, 509 elements |
| **cl_f** (flow build) | acb61192 | f0381de0 | short 47 / 9 / 15 / clean 0 (4 rounds), 505 elements |
| cl_fk (cl_f + NEXTPNR_SIZER_XRAY_KEEP=1) | acb61192 | f0381de0 | identical to cl_f, every round file (determinism; KEEP perturbs nothing) |
| hn_a (Python step) | 5378bc4f | d6e347d7 | short 47 / 11 / 32 / 4 / clean 0, 690 elements |
| **hn_f** (flow build) | **5378bc4f** | **d6e347d7** | the same; routed.untrimmed w/o creator 2996f77e = hn_a's; every round's sizes / negatives / chains / status / races / specs SAME (lines.tsv order and margins only) |
| tm_p (Python step) | 02b162cd | cdfc019d | short 4 / 7 / 6 / clean 0, 186 elements |
| **tm_f** (flow build) | 456c7410 | 791b683f | short 4 / 7 / 7 / clean 0, 186 elements (a different route) |

Attribution: each flow lane's rounds re-run offline in the harness build (`runs/m5/an_clf`, `runs/m5/an_tmf`: the
Python's decision on the flow's own routes, from the kept xray SDFs):
- **countloop: one round differs, r1** (band 0.31; same status, short 47).  r2-r4: the Python decides the same on the
  flow's routes (sizes, negatives, chains, status, races identical).  The lane's later statuses differ from cl_a's only
  because its routes differ after r1.
- **horner: no round differs**, in the lane or offline: hn_f's final route is hn_a's.
- **test_memory_10: one round differs, r1** (band 0.31; same status, short 4); r2-r4 the Python decides the same on the
  flow's routes (`an_tmf`); tm_f's r3 status (short 7 vs the step's short 6) is on its own route.
- In all: **2 differing rounds of 14** (countloop 5, horner 5, test_memory_10 4, on the Python's routes and again on
  the flow's own), each by one element at a value within 6 ps of a boundary: countloop a pair (one line longer, one
  shorter), test_memory_10 one line shorter.  **No round's clean / short status differs** on the same route; every lane
  ends clean.

| round band | line | C++ (flow) | Python | decided by (exact, RULEC_TRACE; `trace_m5.sh`, runs/m5/trace/{cl_r1_0.31, tm_r1_0.31}) |
|---|---|---|---|---|
| countloop r1 0.31 | ULINK_N_TRUERESULT_38_SDELAY | 2 (LONGER by 1) | 1 | greedy, constraint I `ulink_n_trueResult_38.many.stage[1].u.ctl.u.u`: one more SDELAY element drops 608 ps; budget at full precision 607.04 (guard 0.03 t = 90.96) < 608: SDELAY stays; the Python's guard int(0.03 t) = 90 gives budget 608 >= 608: SDELAY shrinks |
| countloop r1 0.31 | ULINK_N_TRUERESULT_38_UACK | 1 (SHORTER by 1; 2 chain elements, stage[0] and stage[1]) | 2 | the same budget: C++ then shrinks UACK (drop 115 <= 607.04); in the Python SDELAY took the budget and UACK's drop of 115 meets budget 0 |
| horner r1-r5 | -- | -- | -- | no round differs (offline on hn_a's inputs and in the lane) |
| test_memory_10 r1 0.31 | UMEM_CONTROLLER1_UMEM0_UCO (a RAM's clock-to-out line) | 13 (SHORTER by 1) | 14 | verify 1, rule C `umem_controller1_uport.umem0.uco` (the acknowledge must trail the RAM's clock edge by t_co 2454 ps): at 12 links it trails by 2327 (margin -127, both), the pad goes 12 -> 13 (need 127, credit 130); at 13 links the margin is **+3.000 at full precision** (passes) and **-3.000 in the Python**, which pads to 14 (need 3).  The 6 ps: the Python's int(round(w * 13/12)) on each scaled arc of the line sums 124 ps added instead of 130 -- the per-arc rounding research has since replaced by its residual-carrying line scale (078d2d23c0) |

The countloop pair is M4's `cyc_base_ip_r1 0.31` swap (the one shorter line of the corpus, from the guard's int()), met
again on the same route.  The merged rule takes it (SDELAY 2 from rule_0.31, UACK 1 from rule_0.20), chains.tsv: rdly 1 -> 2,
uack 2 -> 1 twice (522 elements after the edits instead of 523).  The flow's verify finds 0 sized constraints below
slack in that band, as the Python's does.

### Timings by stage

The Python step's stages come from its files' modification times (`stage_times.py`: nextpnr.sdf -> xray.log ->
sizes.vh -> rule_B/soak.sdf -> the band dir's last file -> race files -> chains.tsv -> status.txt; wall only) on the
baseline lanes, and from two re-runs of size_step.sh under /usr/bin/time (`time_step.sh`: wall and CPU of the whole
step).  The in-process round's come from nextpnr's own lines (`inproc.txt`, `rounds.txt`; `lane_table.py`): wall and
CPU per stage (CPU = the process's, both band threads, plus the race scripts').  Both rule parts use 2 bands at once;
the Python's corner_audits run with CA_JOBS=2 (forks), the in-process bands with 1 sensitivity thread each.

**countloop s1** (Python: cl_p, tc/m5 with INPROC unset, run on the same quiet desktop (load ~2) right after the
in-process lanes, and cl_a, M1b's baseline (load ~4-6); in-process: cl_c, the harness lane)

| stage | Python step, cl_p | Python step, cl_a | in-process, cl_c |
|---|---|---|---|
| xray (xray_delay.py vs M1b's in-process pass) | 10-10.5 s | 13-17 s | 1.3 s (r1), 0.5-0.8 s (r2-r5, incremental) |
| size_io cur | 1.6 s | 1.8-2.3 s | < 0.01 s |
| corner SDF, per band | 0.8 s | 0.9-1.5 s | 0.13 s (in memory) |
| rule, both bands (wall) | 251 / 137 / 141 / 135 / 137 s | 322 / 241 / 266 / 243 / 204 s | 24.4 / 28.0 / 26.6 / 20.8 / 19.7 s |
| rule speed-up (wall) | **10.3 / 4.9 / 5.3 / 6.5 / 7.0x** | 13 / 8.6 / 10 / 11.7 / 10.4x | |
| rule CPU | r1 ~745 s (re-timed step: 764 s CPU, xray / size_io ~20 s); r1-r5 ~2500 s (the lane's CPU less nextpnr / yosys, the races, xray, size_io) | | 47.4 / 52.6 / 52.1 / 41.5 / 39.2 s = 233 s (**~16x on r1, ~10.5x over r1-r5**) |
| races (r3-r5; the same Python scripts) | 51 / 62 / 65 s | 89 / 83 / 76 s | 61 / 63 / 65 s |
| merge, chains, status | 0.2-0.4 s | ~0.5 s | < 0.01 s |
| step / in-process round | 264 / 149 / 204 / 208 / 214 s | 341 / 257 / 375 / 345 / 296 s | 24.5 / 28.1 / 87.5 / 83.7 / 84.4 s |
| the sizer's round (nextpnr write + round + edits) | 266 / 151 / 206 / 210 / 216 s | 343 / 258 / 377 / 346 / 297 s | 26.8 / 29.8 / 89.1 / 85.2 / 85.9 s (vs cl_p **9.9 / 5.1 / 2.3 / 2.5 / 2.5x**) |
| whole lane (build, 5 rounds) | 1213 s wall, 2996 s CPU | 1850 s | 488 s wall, 664 s CPU (**2.5x wall, 4.5x CPU** vs cl_p) |

Re-timed on cl_a r1 (load ~4): size_step.sh 290.2 s wall, 764 s CPU (658 user + 106 sys), rule 228 / 278 s per band;
the in-process round 24.5 s wall, 47.5 s CPU: **11.8x wall, 16x CPU** for the round.

**horner s2 x8** (Python: hn_a; in-process: hn_c)

| stage | Python step | in-process |
|---|---|---|
| xray | 19-31 s | 2.7 s (r1), 1.8-2.1 s |
| size_io cur | 2.1-2.7 s | < 0.01 s |
| corner SDF, per band | 3.0-4.7 s | 0.48-0.88 s |
| rule, both bands (wall) | 1498 / 1000 / 974 / 873 / 789 s | 131.5 / 105.7 / 107.6 / 105.8 / 105.9 s (**7.5-11.4x**) |
| rule CPU, r5 | ~2000 s (step re-timed: 2178 s CPU in all, races ~145 s) | 210 s (**~9.5x**) |
| races (r3-r5) | 202 / 206 / 167 s | 124 / 136 / 141 s |
| step / in-process round | 1521 / 1023 / 1199 / 1113 / 982 s | 131.6 / 105.9 / 231.7 / 241.9 / 247.1 s |
| the sizer's round | 1524 / 1026 / 1203 / 1117 / 986 s | 136 / 109 / 235 / 245 / 251 s (**3.9-11.2x**) |
| whole lane (first file to the end; hn_a's 6501 s included a wait for the lock) | 6225 s | 1224 s (**5.1x**) |

Re-timed on hn_a r5 (load 2-6): size_step.sh 749.5 s wall (rule 588 s per band, races 145 s), 2178 s CPU; the
in-process r5 247 s wall (rule 106 s, races 141 s), 351 s CPU: rule **5.6x wall, ~9.5x CPU**.  With
`NEXTPNR_SIZER_INPROC_THREADS=2` (offline, load ~7): rule 80.9 s wall, 300 s CPU (files SAME).

**test_memory_10 s2** (2 RAMB18E1; Python: tm_p; in-process: tm_c)

| stage | Python step | in-process |
|---|---|---|
| xray | 7.5-7.6 s | 0.9 s (r1), 0.3-0.5 s |
| size_io cur | 1.4 s | < 0.01 s |
| rule, both bands (wall) | 20.8 / 18.9 / 17.9 / 18.2 s | 2.2 / 2.0 / 1.9 / 1.9 s (**~9.5x**), CPU ~4 s |
| races (r3-r4) | 16.7 / 18.6 s | 16.6 / 18.5 s |
| step / in-process round | 30.1 / 28.1 / 43.7 / 45.9 s | 2.3 / 2.0 / 18.5 / 20.5 s |
| the sizer's round | 31.8 / 29.3 / 44.7 / 46.9 s | 3.8 / 3.0 / 19.3 / 21.4 s |
| whole lane (flock'd build) | 273 s | 167 s |

Honest reading: the rule part is ~10x against the Python in CPU (countloop 16x on r1 and ~10.5x over its 5 rounds,
horner ~9.5x on r5) and 5-11x in wall at equal load (countloop vs cl_p 4.9-10.3x, horner r5 5.6x, test_memory_10 ~9.5x;
more against the baselines run under load).  The >= 10x target holds on round 1 and in CPU over a run; in wall at
2 cores it does not in later rounds, where the Python's rule is faster (fewer lines move) and rulec's is not
(`_THREADS=2` brings horner r5 to 81 s, 7.3x).  Its time is the sensitivities (horner band 0.20 r1: 103 of 123 s engine CPU); the optional per-level cutoff in
the level walks was not done.  The whole round is 2.3-10x at equal load (2.5x for the countloop lane, 5.1x for horner's against its loaded
baseline): from round 3 on, **the race scripts (research's Python) are
the largest stage** (61-65 s of 84-89 s on countloop, 124-141 s of 232-247 s on horner).

### Negative control and fallback (harness build, countloop s1)

- **cl_neg** (`NEXTPNR_SIZER_INPROC_NEGCTL=1:0.20:BD_SZ_BRIDGE_I_UDUT_ULINK_N127_FOLINK:1`, a line bound at band 0.20 whose
  0.20 value carries the merge): logged `NEGATIVE CONTROL ... +1 element(s)`; cmp_round against cl_a flags round 1
  exactly where it was planted: rule_0.20/sizes.vh `ULINK_N127_FOLINK 2 -> 3`, rule/sizes.vh `3 // rule_0.20`,
  chains.tsv `ulink_n127_folink.rdly 2 -> 3` (and rule_0.20 lines.tsv, sizer.log's proposal text); 66 differences over
  the run; final sdf 8affae35 / fasm ff07dc59 (not 254909f6 / e4aa7797); rounds short 47 / 6 / 22 / 2 / clean 0.
- **cl_fb** (`NEXTPNR_SIZER_INPROC_FAIL=2:rule`): `Warning: sizer: round 2: IN-PROCESS ROUND FAILED (error: test hook:
  forced failure at stage rule) after 0.1s; FALLING BACK to the step command`; size_step.sh ran (148.8 s, rc 0; it re-ran
  xray_delay.py on the nextpnr.sdf the fallback wrote); `M5 in-process rounds: 4 ok, 1 fell back`.  Final sdf 254909f6,
  fasm e4aa7797, routed.untrimmed w/o creator 1ca3114c: the baseline route; cmp_round vs cl_a: SAME on every round file
  (round 2's are the step's own; `inproc_failed.txt` says why).

### Predictions (PREDICT.txt, written before the first round) against the outcome

- P1 (per-round files identical, harness): held, countloop and horner, every round.  P2 (race files): held.  P3 (final
  routes): held (sdf, fasm, routed JSON without its version line).
- P4 (test_memory_10, 70 % on SAME): the route and every decision file the same; lines.tsv row order differs (r2-r4).
- P5 (time): faster than predicted.  Rule part: countloop 20-28 s wall (predicted 35-45), horner 106-132 s (predicted
  200-250); CPU 16x / ~9.5x (predicted 10-12x / 10x).  Whole round: countloop 27-30 s (r1-r2) and 84-89 s (r3-r5,
  races) (predicted ~100), horner 109-251 s (predicted ~400).
- P6 (negative control, fallback): held.  P7 (memory): the lanes' peak RSS 1.9 GB (countloop) and 4.3 GB (horner), whole
  build.

## What is left for M6, and state across rounds

- **Follow research's HEAD.**  The port is of 08a7630309.  origin/claude/research (92f4e5dfb2) has changed the guarded
  files since: corner_audit.py +397 lines (078d2d23c0: the residual-carrying line scale and INIT-dead LUT arcs cut from
  C-element returns; 61d6c3a6bd: the sign-off audit gates: NOT CLEAN on a crashed audit, rule J, gap triage, return
  gate at SLOW_MAX, race / RAM-hold rows), ca_fast.py (scale_line_exact), race_find.py, and size_step.sh's race lines
  (`--failed` flags, the `R!` row).  With today's research checkout the round refuses (revision check) and falls back
  to the step: safe, but no speed-up until rulec and rulec_round follow those commits.  That is the first step before
  research checks (b) at v34.
- **The races in C++** (race_find, race_kappa, race_pad): now the largest stage from round 3 on.
- **The graph from nextpnr's own data**: build rulec's Graph from the arc list xray_rc computes and from the netlist
  (no SDF text, no JSON text); the text parses cost ~1 s a round, so this matters for the next step (state), not for time now.
- **State across rounds**: today each round starts from text.  Between rounds only the delay lines' sizes change and
  nextpnr re-routes what moved (M1b already reuses 99.9 % of the RC trees: 12 rebuilt of 12113 nets on countloop r5).
  Keeping rulec's Graph, its Engine (the base timing and the sensitivity caches, which M4's incremental engine already
  keys by the pin-set configuration) and the parsed netlist across rounds, and updating only the arcs whose delays
  changed, would make rounds 2-7 a fraction of round 1.  The per-level cutoff in the level walks (optional in this task,
  not done) is the other lever on the sensitivities.
- **The test hooks** (`_FAIL`, `_NEGCTL`, `_KEEP`, `_ANYREV`) go at adoption; the opt-in env var goes when the flow
  adopts the round.

### The harness build's one gap: tied-row order in lines.tsv on test_memory_10

On test_memory_10 rounds 2-4 the harness build's `lines.tsv` lists tied rows (lines at the floor, D_ps 61) in another
order than corner_audit.py; sizes, negatives, chains and the route are the same.  It is rulec's (M2-M4), not M5's: M4's
standalone `rulec_size --py-round --line-order cpython --set-order cpython` on the Python step's own tm_p r2 band 0.20
inputs gives tm_c's order (`runs/m5/trace/tm_r2_py`).  corner_audit writes lines.tsv in `lines`' dict order (stable sort
by -D_ps), which is find_chains' iteration of the pin set; rulec_size.cc (~line 238) emulates that set as `set(edges)`
presized for a dict, then `update(dsts)`.  The emulation diverges on this kernel from round 2 (round 1 matches; countloop
and horner match on every round).  No decision depended on it here (ties at the floor); a tie-dependent decision could.
Next step: find which construction step of the pin set differs (compare the emulated and CPython iteration of the pins on
tm_p r2).  The flow build is not affected (canonical order by design).

## Scripts (scratch/m5/) and what is on disk

Scripts: `build_m5.sh` (build/m5|m5c + tc/m5|m5c), `lane_m5.sh` (one in-place lane), `queue_m5.sh` / `queue_m5b.sh` /
`queue_m5c.sh` (the lanes as run), `offline.sh` (rulec_round on a finished run's rounds; BIN, OFFLINE_ARGS),
`cmp_round.py` (per-round file comparison), `final_md5.sh`, `stage_times.py` (the Python step's stages from mtimes),
`time_step.sh` (size_step.sh re-run under /usr/bin/time), `lane_table.py` (the lanes' per-round stages),
`trace_m5.sh` (one band three ways with RULEC_TRACE, + data/rulec4/trcmp.py), `PREDICT.txt`, `NOTES.txt` (the working
notes these results come from).

On disk (bulk, rebuildable; delete when M5 lands or is dropped):
- `runs/m5/npnr`: the nextpnr worktree on npnr-m5 (`git -C nextpnr worktree remove --force runs/m5/npnr` keeps the branch);
  `runs/m5/res`: research 08a7630309, a detached worktree of repo (`git -C repo worktree remove --force runs/m5/res`);
- `runs/m5/{cl_c,cl_f,cl_fk,cl_fb,cl_neg,cl_p,hn_c,hn_f,tm_p,tm_c,tm_f}`: the lanes (info.txt, time.txt, rounds.txt,
  pnr.log, lane/ with the sizer's round dirs and the final route); `*.cmp`, `*.out`, `queue.log`;
- `runs/m5/{off_cl,off_cl_fp,off_clc_r1,off_hn_fp,off_hn_t2,off_tm_fp,an_clf,an_tmf,tstep_cl,tstep_hn,trace}`: the
  offline runs, attributions, step re-timings and traces;
- `build/m5`, `build/m5c` (~0.6 GB each), `tc/m5`, `tc/m5c`.
About 13 GB under runs/m5 (the lanes' routed JSONs), 1.5 GB in build/ and tc/.
