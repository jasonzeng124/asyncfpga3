# lfsr: lfsrfind x2 s1's iteration-1 divergence, m11 flow build vs research's Python step

A helper run on 2026-12-24, about 05:10 to 06:30 UTC, for research's FOR-NPNR 12-24 05:04 ("which is it, rounding or
a port bug?"). Predictions: `scratch/lfsr/PREDICT.txt`, written before any run (scored in section 6). Bulk:
`runs/lfsr/` (not backed up). Scripts: `scratch/lfsr/`.

**VERDICT: not a port bug. The compat build equals research's Python on every row (value and how text) of every audit
run, both corners, in all 8 rounds replayed (iteration 1's 4 rounds on both chains), and on verdict.tsv, sizes,
negative_sized, the merge, the dip gate, races and status. The flow build differs from the Python in two places, both by
design (PROGRAM 4.5 / research 12-23): (1) an exact TIE in round 1, and (2) the full-precision arithmetic in a pad-stall
check from round 2 on. The second is the one that gives "short 1".**
1. Round 1, SLOW: two lines of one link have exactly equal D (949 ps). The greedy shrink lowers whichever comes first,
   and the line order is CPython's set order in the Python (keyed by PYTHONHASHSEED) and canonical in the flow build.
   The Python's own pick depends on the seed: it lowers the flow build's line at PYTHONHASHSEED 3, 5, 6, 7, 8 and the
   other at 1, 2, 4 (the flow runs at 1). The compat build follows it at all 8. Effect: two delay chains of
   `ulink_n_trueResult_24` are 1 element (flow) instead of 2. This is research's "down 50 removed 54 elements 150" vs
   "down 48 removed 52 elements 152". On the Python chain the tie comes back in rounds 2-4 (SDELAY is still 2 there). On
   the C++ chain SDELAY is already 1 from round 2, so there is no tie.
2. Round 2 on both chains (the Python's own route too): one E row is -3 ps. Both pad `ULINK_N_INDEX_31` 4 -> 5, and the
   verify run re-times it at +1 ps under the Python's integer-rounded scaled arcs and -0.175 ps exact (the same on
   both chains: tc 1109 vs 1108.457). The flow build calls
   that a stall (bought +2 ps < 10 ps), undoes the pad and marks the row unfixable. The Python keeps the pad, and the row is gone
   from its round 3 on (its chain ends clean in round 4). On the flow's chain the row stays: it is round 4's "short 1" (the Python step on that
   same round-4 input also reports short 1, but with fix "line"). auto_size then raises exactly that line (it_1:
   "raised 1"), and two more iterations follow.

Neither is the residue tolerance (1e-6 ps): no round logs a residue decision. No code change and no new branch were needed.
Under PROGRAM 4.5 the C++ values stand. The outcome still moved (research: kwin 10763637 vs 10509114, both PASS CLEAN):
see section 3 for what research may want to decide.

## 1. Reproduction

### 1.1 The task, locally, with tc/m11 (lane L1)
- Research worktree `runs/lfsr/res` at **4d110da4e74** (`git -C repo worktree add --detach <abs path>`). One file changed,
  as in research's m11switch: `research/data/v32/v32_code.sh`'s `v32_tc` points at `tc/m11` and pins its sha256
  (3063c85359a5dc7d) in place of `$SHARED/research_tc/npnr_a21` / e5015ac1. That file is under neither the rule code nor
  the flow code: `v34_check` passes, and task.txt reads `rule_code=9e84d69e6af3 code_dirty=0; flow_code=4d7c9b50b038
  flow_dirty=0; emits x2:b41bf77d; nextpnr 3063c85359a5dc7d`.
- `scratch/lfsr/drive.sh`: `bash research/cluster/requests/v34w1p_m.sh` with TASK=7 (row 35, lfsrfind 1 x2), JOBS=2,
  RUNS / OUT / SHARED = `runs/lfsr/{RUNS,out,shared}`, the flow env from CLAUDE.md, under `flock scratch/arm.lock`, CPUs
  6-7, nice 10. It mirrored iteration 1's sizer dir by hard links into `runs/lfsr/keep/sizer1`, because auto_size.sh's
  inplace_done deletes each round's routed.json / arcs.tsv / ca after the iteration. It snapshotted the round-common
  dip.tsv / race_lines.txt on every change, saved nextpnr's sizer environment (`keep/env_it1.txt`), and stopped the task
  once iteration 1's rule step was logged (it ran 05:14 to 05:29).
- **Iteration 0 and iteration 1's start equal the farm's** (results/v34w1p_m/7/auto on claude/cluster): 18 files match by
  md5 with the task path (/tmp/task/runs vs runs/lfsr/RUNS), "seconds N" and the compiled walk module's hash masked
  (`scratch/lfsr/cmp_auto.sh`; `runs/lfsr/repro_auto.txt`):

| file | md5 (masked) local = farm | raw |
|---|---|---|
| start_0.vh / sizes_est.vh / sizes_0.vh | 9f4760dc / 202ae605 / a466c398 | equal |
| it_0.txt (sdf 41b472a9) / inplace_0.txt / seed_0.txt | a3a03120 / 80998e2c / c34672a8 | equal |
| ca_0.txt / neg_0.txt / ceret_neg_0.txt / lines_0_slow / lines_0_fast | 3661117f / d691385a / 47db4609 / ee9d8fd9 / 830c9b0f | equal |
| ca_0_slow.txt / ca_0_fast.txt / joindip_0.txt / rule_0.vh | b3e006c6 / e08abc62 / b8d5a76a / 2bdf5ea9 | path only |
| sizer_0.txt (4 rounds 18 / 4 / 2 / clean, 146 elements) | ff568f00 | seconds only |
| **start_1.vh** / seed_1.txt | **2544469e** / b026324c | path only / equal |

  log.txt's first 12 lines equal the farm's (seconds masked; line 13 is iteration 1's result).
- **Iteration 1 equals research's local m11 run** (research/data/v34/m11switch/m11_lfsr): sizer_1.txt = its
  it1_sizer_summary.txt (seconds masked), rounds **short 8 / 2 / 7 / 1**, round 1 "up 4 down 50 added 9 removed 54
  elements 150", it_1 **sdf a24e4a20**; log.txt's 15 lines = research's auto_log.txt's first 15 ("it 1 su_lfsrfind_1_1
  a24e4a20 ... raised 1 unfixable 0 negative 1 lowered 4"). So the desktop's tc/m11 (3063c853) and research's
  np_np_build_m11 (2dc4edc1) give the same iteration 1. (sizes_1 / sizer_1 / it_1 differ from the farm's a21 + Python,
  which is the question.)

### 1.2 Iteration 1 again, alone: the Python chain and a C++ chain with its xray SDFs
The in-process round writes no nextpnr.sdf and keeps its xray SDF in memory, so L1's round dirs cannot feed the
Python's xray_delay.py. `scratch/lfsr/rebuild_it1.sh` rebuilt iteration 1 alone with the lane2.sh command line and
environment captured from L1 (`keep/lane2_it1_{cmdline,env}.txt`; only RUNS, the sizer dir and the start_1.vh copy
moved):
- **L2 `k`: tc/lfsrk**, a new build of npnr-m11 3e539126 unchanged, flow semantics with the test hooks on
  (`scratch/lfsr/build_lfsrk.sh`; build/lfsrk, sha256 851a3b7b8c55bad5; toolchain.sh ok incl. a18 / a21; the same 206
  upstream deprecation warnings), with NEXTPNR_SIZER_XRAY_KEEP=1 (each round's xray.inproc.sdf) and
  NEXTPNR_SIZER_INPROC_KEEP=1. **= L1 on every round**: routed.json 8b112c43 / 235341a2 / e9b8dd7d / 19e88f90, arcs.tsv
  b54a3b9e / db592a83 / 37499bd4 / 520c2401 (each = L1's), chains.tsv, status, race_lines, chains_final equal, the ca/ files
  differ only in paths and timings; final sdf a24e4a20. So L2's xray.inproc.sdf files are the SDFs tc/m11's rounds used.
- **L3 `a21`: tc/a21** (desktop build 10a41c44 of the farm's a21 source) with research's size_step.sh each round.
  **= the farm's Python iteration 1**: summary = farm sizer_1.txt (seconds masked): short 8 / 2 / 6 / clean 0, round 1
  "up 4 down 48 added 9 removed 52 elements 152", 153 elements; final sdf **ccf4d0e1** = the farm's it_1.
- Round 1's input is one route on both chains: routed.json equal but the creator line (version 0.9.2-147-gc5000ecf vs
  0.9.2-245-g3e539126; md5 with it removed 3f11a1bc both), and **research's xray_delay.py on L3's nextpnr.sdf gives
  arcs.tsv b54a3b9e and xray SDF 8d25bc31, byte-equal to the in-process pass's** (L1's arcs.tsv, L2's xray.inproc.sdf).
  Rounds 2-4 differ (different chains applied).

## 2. The replay (`scratch/lfsr/rp.sh`, `rp_cmp.py`, `rp_rows.sh`)
Each round, on its own inputs (routed.json, arcs.tsv, the xray SDF: L2's xray.inproc.sdf for the C++ chain, xray_delay.py
on L3's nextpnr.sdf for the Python chain; dip.tsv / race_lines.txt as the round found them, from the snapshots: dip.tsv
was empty after round 1 on both chains and race_lines.txt appeared in round 3 with the same content, 8a365f33), the flow's
environment (`keep/env_it1.txt`), SZ_START = start_1.vh:
- **(a) step**: research's size_step.sh itself (C++ chain: `size_step_x.sh`, the same script with only its xray_delay.py
  line replaced by a copy of the in-process SDF and H pointed at research's inplace dir; `mk_step_x.py`);
  **(a) ref**: the same commands with signoff_size.py run through scratch/m5c/so_dump.py (every audit run's rows
  dumped), merge_rules.py, `--dip-gate`, size_step.sh's race tail with AUTO_RACE_Z=4.5 / KAPPA 0.13 / KEEP 1, chains;
- **(b)** npnr-m11's compat tools (runs/m11/npnr/xilinx/rulec): `rulec_size --signoff` per corner with `--py-round
  --line-order cpython --set-order cpython` on ref's netsplit.json (cx_a; dumps against ref's with cmp_runs.py --how and
  cmp_jd.py), and `rulec_round_compat`, the whole round (rnd_c);
- **(c)** npnr-m11's flow tools: the same without the compat flags (cx_F) and `rulec_round` (rnd_F); plus the lanes'
  own round files (C++ chain: L1's in-process round; Python chain: L3's step).

### 2.1 The table (every way against ref; "=" byte-equal; files: `runs/lfsr/rp/cmp_*.txt`, `rows_*.txt`)

| replay | status (all ways) | step | rnd_c | cx_a | rnd_F | cx_F | lane |
|---|---|---|---|---|---|---|---|
| cx_r1 | short 8 | = (13 files) | = (13 files) | = (8 files) | differs: chains.tsv, slow/sizes.vh, slow/lines.tsv, fast/lines.tsv, merged sizes | differs: slow sizes.vh, slow lines.tsv, fast lines.tsv | differs: chains.tsv, slow/sizes.vh, slow/lines.tsv, fast/lines.tsv, merged sizes |
| cx_r2 | short 2 | = (13 files) | = (13 files) | = (8 files) | differs: chains.tsv, slow/sizes.vh, slow/negative_sized.tsv, slow/lines.tsv, fast/lines.tsv, merged sizes, merged negative_sized | differs: slow sizes.vh, slow negative_sized.tsv, slow lines.tsv, fast lines.tsv | differs: chains.tsv, slow/sizes.vh, slow/negative_sized.tsv, slow/lines.tsv, fast/lines.tsv, merged sizes, merged negative_sized |
| cx_r3 | short 7 | = (14 files) | = (14 files) | = (8 files) | differs: chains.tsv, slow/sizes.vh, slow/negative_sized.tsv, slow/lines.tsv, fast/lines.tsv, merged sizes, merged negative_sized | differs: slow sizes.vh, slow negative_sized.tsv, slow lines.tsv, fast lines.tsv | differs: chains.tsv, slow/sizes.vh, slow/negative_sized.tsv, slow/lines.tsv, fast/lines.tsv, merged sizes, merged negative_sized |
| cx_r4 | short 1 | = (14 files) | = (14 files) | = (8 files) | differs: chains.tsv, slow/sizes.vh, slow/negative_sized.tsv, slow/lines.tsv, fast/lines.tsv, merged sizes, merged negative_sized | differs: slow sizes.vh, slow negative_sized.tsv, slow lines.tsv, fast lines.tsv | differs: chains.tsv, slow/sizes.vh, slow/negative_sized.tsv, slow/lines.tsv, fast/lines.tsv, merged sizes, merged negative_sized |
| py_r1 | short 8 | = (13 files) | = (13 files) | = (8 files) | differs: chains.tsv, slow/sizes.vh, slow/lines.tsv, fast/lines.tsv, merged sizes | differs: slow sizes.vh, slow lines.tsv, fast lines.tsv | = (13 files) |
| py_r2 | short 2 | = (13 files) | = (13 files) | = (8 files) | differs: chains.tsv, slow/sizes.vh, slow/negative_sized.tsv, slow/lines.tsv, fast/lines.tsv, merged sizes, merged negative_sized | differs: slow sizes.vh, slow negative_sized.tsv, slow lines.tsv, fast lines.tsv | = (13 files) |
| py_r3 | short 6 | = (14 files) | = (14 files) | = (8 files) | differs: chains.tsv, slow/sizes.vh, slow/lines.tsv, fast/lines.tsv, merged sizes | differs: slow sizes.vh, slow lines.tsv, fast lines.tsv | = (14 files) |
| py_r4 | clean 0 | = (14 files) | = (14 files) | = (8 files) | differs: chains.tsv, slow/sizes.vh, slow/lines.tsv, fast/lines.tsv, merged sizes | differs: slow sizes.vh, slow lines.tsv, fast lines.tsv | = (14 files) |

cx_rN = the C++ chain's round N (lane = L1's in-process round), py_rN = the Python chain's (lane = L3's size_step.sh).
step / rnd_c / rnd_F / lane: 13-14 files each (status, chains, per corner verdict / sizes / negative_sized / lines, the
merged sizes and negative_sized, dip.tsv and race_lines.txt after the round). cx_a / cx_F: the 8 per-corner files. In
the C++ chain, lane = rnd_F byte for byte in every round: the in-process round is the standalone flow round.

Row level, (b) cx_a against the Python's dumps: **every audit run matched and every row of every family equal in (b)
and in its how text, at both corners, on all 8 rounds** (69-73 runs per corner; round 1: A'j dip records 6 / 22
derivations equal; `runs/lfsr/rp/rows_cx.txt`, `rows_py.txt`). (c) cx_F against them: verdict.tsv equal on all 8, but rows differ at sub-ps to ~2 ps in every run (J's
arb_fork estimate c, 1268.714 vs 1269; scaled-run E / A rows): full precision against the Python's integer roundings.
Only the two cases below move a proposal.

### 2.2 Case 1, round 1 (identical input on both chains): an order tie
SLOW corner, the greedy shrink ("longest line first": a stable sort by -D, corner_audit.py ~L2896; rulec_size.cc the same), link `ulink_n_trueResult_24`:

| line (SLOW) | size | D_ps | c_rm | constraints | Python (= compat) | flow |
|---|---|---|---|---|---|---|
| ..._TRUERESULT_24_UACK | 2 | **949** | 825 | 5 | **1**, floor 1 | 2, bound by I ...stage[2].u.ctl.u.u (31 ps left) |
| ..._TRUERESULT_24_SDELAY | 2 | **949** | 825 | 2 | 2, bound by I ... (949 ps left) | **1**, floor 1 |

The two D values are equal (949 ps in both builds), so the order among them decides which line
is lowered first; once one is, the I row's budget holds the other. The Python's order is the order its lines were first
seen, which comes from `set(edges)` iteration (CPython 3.12's string hash, PYTHONHASHSEED; emulated by rulec_size.cc's
`--line-order cpython`, ~L325), and the flow build's is canonical (`--line-order canonical`). At FAST the two D differ (SDELAY 410, UACK 393),
so both lower SDELAY. The merge takes each line's maximum: Python UACK 2 (fast) / SDELAY 2 (slow); flow UACK 2 / SDELAY 1.
SDELAY drives two chains, `ulink_n_trueResult_24.many.stage[0].u.rdly` and `stage[1].u.rdly`: **2 (Python) vs 1
(flow)**, which is the farm's "down 48 removed 52 elements 152" vs the flow's "down 50 removed 54 elements 150". Status
(short 8), both verdict.tsv, both negative_sized, the dip gate, the FAST sizes: equal. The fast lines.tsv differ only in
the row order of tied lines.

Which knob decides (rulec_size --signoff slow on this round; `runs/lfsr/rp/ord_2x2.txt`):

| flags | UACK / SDELAY | lines.tsv, sizes |
|---|---|---|
| `--py-round --line-order cpython --set-order cpython` (compat) | 1 / 2 | = Python |
| `--line-order cpython` only (full precision) | 1 / 2 | **= Python, byte for byte** |
| `--py-round` only (canonical orders) | 2 / 1 | = flow |
| none (flow) | 2 / 1 | = flow |

So the line order alone decides, and the flow build's full-precision rows (the sub-ps J differences above) move nothing
here. The residue tolerance (1e-6 ps) is not involved: inproc.txt logs no residue decision in any round, and the
order flag alone moves the result.

**The Python's own pick depends on its hash seed** (`scratch/lfsr/hs.sh`: research's signoff_size.py at SLOW on this
round, PYTHONHASHSEED = 1..8, against rulec_size compat with `--hash-seed` = the same):

| PYTHONHASHSEED | 1 (the flow's) | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|---|---|
| Python UACK / SDELAY | 1 / 2 | 1 / 2 | 2 / 1 | 1 / 2 | 2 / 1 | 2 / 1 | 2 / 1 | 2 / 1 |
| compat, same seed | = | = | = | = | = | = | = | = |

The flow build's choice is the Python's at 5 of 8 seeds. Compat's lines.tsv and sizes equal the Python's at every seed,
so the CPython set-order emulation is exact here too.

### 2.3 Case 2, round 2 on both chains (and rounds 3-4 of the C++ chain): full precision in a verify run (pad stall)
In round 2 on both chains' routes (and in rounds 3-4 on the C++ chain's), SLOW has the row `E bridge_i.udut.umux3.$abc$21103$auto$blifparse.cc:557:parse_blif$21105/A6`
at **-3 ps** (both sides). Step 1 pads `ULINK_N_INDEX_31` 4 -> 5 for it. Step 3's verify re-times with the padded line:

| verify run (scale incl. INDEX_31 at 5) | (b) of the E row | how |
|---|---|---|
| Python (= compat) | **+1** | `E: tc 1109 != captured prefix 1610 (e-join / floor case; credit 0)` |
| flow | **-0.175** | `E: tc 1108.457 != captured prefix 1610 ...` |

The Python re-times the scaled line with its arcs rounded (scale_line_exact, int(round(w f)) with the residual carried),
the flow build with the exact w f. The Python sees the row fixed and keeps the pad (INDEX_31 5, `..._INDEX_31_SDELAY`
floor 1). The flow sees it still short and the pad's gain below CA_PAD_STALL_PS=10, so `STALL: 4->5 bought +2 ps
..., undone` (and SDELAY's pad 2->3 stalls too, -374 ps). The row becomes `unfixable` and INDEX_31 stays 4 (chain
`ulink_n_index_31.many.stage[1].u.rdly` 4 vs 5). Statuses are equal (short 2 / 7 / 1): the row counts either way. Only
its fix column and that line differ. 2x2 on round 2: `--py-round` alone gives the Python's sizes and negative_sized
(lines.tsv equal as a set). The orders alone change nothing. At round 4 the row is the flow's last short row, unfixable,
so the in-process loop ends "short 1". auto_size's own Python rule() on that route then raises exactly that line
(it_1's rule_1.vh: INDEX_31 4 -> 5; neg_1.txt: the same E row, `line`), and the two extra iterations follow. On the
Python chain the same row is padded in round 2 and is gone from round 3 (2.4), so case 2 alone parts the two chains,
with or without the tie.

### 2.4 The Python chain (L3)
Inputs: L3's rounds; xray_delay.py on each round's nextpnr.sdf gives L3's own arcs.tsv in all 4 rounds (round 1: arcs
b54a3b9e, xray SDF 8d25bc31, both = the in-process pass's). Results (table rows py_r1..4): status 8 / 2 / 6 / clean,
all ways. (a) step = ref = L3's size_step.sh on every file, and (b) = them on every file and row. (c) differs by the tie
in all 4 rounds (the trueResult_24 UACK / SDELAY pick, the same two SDELAY chains 1 vs 2; it stays a tie because the
Python keeps SDELAY at 2), and in round 2 also by case 2
(the same E row, -3 ps; flow: INDEX_31's pad stalls, row unfixable; Python: INDEX_31 5, `line`). So the flow round on
the Python's own round-2 input would have kept INDEX_31 at 4 too: the "short 1" does not need the tie.

## 3. What it means
- **Port check: passed.** Compat = Python on all 8 rounds at every level, and the in-process xray SDF is byte-equal to
  xray_delay.py's on round 1. There is nothing to fix before the next landing.
- **The flow build's difference here is by design, two kinds:** (1) its canonical line order at an exact tie (research
  12-23 01:17: "the port can use its own deterministic order and expect OUTCOME SAME there"). The Python's own choice at
  such a tie is a function of PYTHONHASHSEED (2.2), so neither pick is the "right" one; and (2) its full-precision
  arithmetic in a verify run, where the requirement sits within ~1 ps of zero (PROGRAM 4.5: "where Python's rounding
  differs, the C++ value stands"; the outcome bar allows a one-element line difference there).
- **Not OUTCOME SAME along the loop, though.** The exact verify left a -3 ps E row unfixable where the Python's rounded
  one saw it fixed (+1 ps). The loop took two more iterations, and the shipped route differs (research's numbers: PASS
  CLEAN both, kwin 10763637 (m11) vs 10509114 (a21), +2.4 %). The pad stall's 10 ps threshold makes this a cliff: the
  same pad is "bought +2 ps, undone" exactly and "fixed" rounded. That is the rule's behaviour at full precision,
  not the port's. If research wants the two to agree more often near zero, the knob is in the rule (e.g. let the stall
  check accept a pad that leaves the row within ~1 ps, the PROGRAM 4.5 band), a rule change for both.
- The tie (case 1) moved a proposal on this round, unlike research's 12-23 01:17 control (seed 2 vs 1 on usqrt r1 /
  fibcall r1). It alone did not cause the extra iterations (2.4). If research wants a deterministic tie rule that is
  the same in both: break D ties by name in the Python and the C++ alike (a rule change). The flow build taking
  `--line-order cpython` would only copy PYTHONHASHSEED=1's arbitrary order.

## 4. No fix
(b) = (a) everywhere, so there is no branch npnr-lfsr, no rebuild into build/lfsr{,c} and no patch. npnr-m11 / tc/m11
stand as landed.

## 5. Files and state
- Scripts (`scratch/lfsr/`): PREDICT.txt, drive.sh, cap_lane.sh, cmp_auto.sh, build_lfsrk.sh, rebuild_it1.sh,
  lanes23.sh, snapw.sh, rp.sh, mk_step_x.py, rp_cmp.py, rp_rows.sh, hs.sh, mk_table.py, this README.
- Small results (`scratch/lfsr/results/`, home paths scrubbed): repro_auto.txt (1.1), k_info.txt / a21_info.txt (L2 /
  L3), table.md (2.1), cmp_{cx,py}_rN.txt (every file diff per round), rows_{cx,py}.txt (row level, cmp_runs --how /
  cmp_jd), ord_2x2.txt (the flag tests), hs_cx_r1.txt (the hash seeds), the lanes' outputs.md5, res_v32_code.diff (the
  one edit in the research worktree).
- Bulk (`runs/lfsr/`, not backed up, 1.3 GB at the end; KEEP files in keep/, k/, a21/): keep/sizer1 (KEEP: L1's iteration-1 round dirs, routed JSON,
  arcs, ca), k/sizer (L2's rounds incl. xray.inproc.sdf and corner SDFs; hard-linked to keep/ where equal), a21/sizer
  (L3's rounds incl. nextpnr.sdf), rp/ (the replays; corner SDFs deleted, md5s in rp/deleted_corner_sdf.md5), RUNS/auto
  and out/ (the task's text), farm7/ (the farm's auto files), res/ (the research worktree). The three lanes' checkouts
  were removed with `git worktree remove --force`. Their routes' .json / .sdf / .bit / .fasm were deleted after their md5s
  were recorded (RUNS/outputs.md5, k/RUNS/outputs.md5, a21/RUNS/outputs.md5).
- New: build/lfsrk (about 680 MB) and tc/lfsrk (diagnostic: flow + test hooks). Delete them when no longer needed; the
  source is npnr-m11 unchanged.
- Nothing of mine is running. runs/lfsr/res (detached at 4d110da4e74, committed nowhere) still has the v32_code.sh edit,
  and research's v34_build.sh deleted its 88 committed graph files under research/data/eventgraph/graphs/{p8,su}_* by
  design ("no committed graph files under a flow route's name"). The replay scripts need it; remove it with
  `git -C repo worktree remove --force <abs path>/runs/lfsr/res` when done.

## 6. The predictions, scored
| # | prediction | p | outcome |
|---|---|---|---|
| P1 | tc/m11 reproduces the farm's iteration 0 and iteration 1's start, and research's C++ rounds 8 / 2 / 7 / 1, 150, a24e4a20 | 85 % | hit |
| P2 | round 1: compat = Python on every row, file, status | 70 % | hit (and all 8 rounds) |
| P3 | flow differs in round 1 only in the merged sizes of two lines, each one element lower; short set and status equal | 70 % | half: one line (SDELAY) one element lower, which drives two chains; short set and status equal |
| P4 | cause: 0.5 ps rounding 45 %, residue tolerance 30 %, order tie 25 % | - | round 1: the order tie (my lowest); rounds 2-4: a rounding (Python's integer scaled arcs vs exact), the 45 % kind; residue tolerance: no |
| P5 | port bug (in-process xray 10 %, rule port 15 %) | 25 % | no (in-process xray SDF = xray_delay.py's on round 1; compat = Python on every row) |
| P6 | rounds 2-4 of the C++ chain: (b) = (a) | 80 % | hit (and the Python chain's rounds 2-4) |
