# m14: npnr-m13 + the three un-escape twins, REV / REV34 at ea5c9fd7c4c + sdf_unescape_all, 2026-12-24

A helper run from about 20:39 UTC. Predictions: `PREDICT.txt`, written after the branch edit and before any nextpnr build
or check result (scored in section 7). Bulk: `runs/m14/` (not backed up). Scripts: here.

STATUS: **done, 2026-12-24 ~23:55 UTC; nothing of mine runs.** Branch npnr-m14 (local commit 1a630fab) and three
builds OK. Check 1: m14's compat drivers = the patched Python on A1 (umux11's 6 W rows per corner, audited) and on the
12 rounds; m13 differs on A1 and equals the unpatched Python. Check 4: ea5c9fd7c4c refused by name (drivers and a lane,
3 / 3 fall back), c2d4f478bc3 / c100d8aad5 unchanged, test-hook faults and the parallel-arc control as m13. Check 3:
no env = tc/a21 (fasm e71f3953af2f), hold fix PASS. Check 2: tc/m14c = the step on A1 (4 rounds) and test_memory_10;
tc/m14 = the step on test_memory_10, its own roundings on A1 (one element at round 1).

## 1. The research tree and the branch

**runs/m14/res** = a repo worktree at research's v34.1c pin **ea5c9fd7c4c** + `npnr/data/s11t/sdf_unescape_all.patch`
(md5 b97ee4f4, the whole patch: 18 files) + `kwin_start.patch` (md5 6d94778d), both `git apply --check` clean; 19 files
changed; build/frontend copied from runs/rw/res. Its REV34 files (`revhash.py`, `runs/m14/srcdiff.txt`):
- 14 of 17 are ea5c9fd7c4c's, and ea5c9fd7c4c's 17 are runs/rw/res's (203da2033c2 + v34.1c parts = m13's REV34) byte for
  byte (fnv1a64 and md5);
- three move: research/tools/corner_sdf.py c65fbc41 -> **3ee2467a**, cells/verify/tighten.py 44c9db8b -> **96c1c064**,
  cells/verify/arb_fork.py 8594e551 -> **226d616e**. Each equals rw/res's file + s11t's parts/1_rule_hashed.patch
  (git apply on copies, byte for byte): **the REV-hashed files differ from m13's by the patch only.**

**Branch `npnr-m14`** (nextpnr, local only, never pushed), worktree `runs/m14/npnr`
(`git -C nextpnr worktree add -b npnr-m14 <absolute path> npnr-m13`), one commit on 6eaaa187:

| commit | what |
|---|---|
| `1a630fab` | npnr_twins_m14.patch (unchanged) + the REV / REV34 re-point + REV34_C and the ea5c9fd7c4c refusal |

- **The twins** (s11t's patch as it is): rulec_graph.cc `unescape` (tighten.py), rulec_round.cc `unesc` (corner_sdf.py),
  rulec_arb.cc `unesc` (arb_fork.py) become `re.sub(r"\\(.)", r"\1", s)`, equal to xray_rc_core.cc's `unesc`. No other
  caller of the three (grep).
- **REV and REV34:** the three moved files' fnv1a64 (0x33dee2ac8945f60e, 0xdaf2d6392083be3e, 0xf909da622a74e253);
  RESEARCH_PIN / RESEARCH_PIN34 = "ea5c9fd7c4c + sdf_unescape_all (rule W, rule code a95eb1adeb50)" (s11t's measured
  rule code with the patch).
- **REV34_C** (`check_research_rev_of(res, 6)`) = m13's REV34 = ea5c9fd7c4c's files. A tree that fails REV / REV34 and
  matches REV34_C is refused by name: "SZ_R ... is research ea5c9fd7c4c (v34.1c), whose rule tools (tighten.py,
  corner_sdf.py, arb_fork.py) drop every backslash of an SDF name: this build follows ea5c9fd7c4c + sdf_unescape_all
  (...) (an escaped backslash stays one, as in the routed design's names); **npnr-m13 is the build for ea5c9fd7c4c**".
  Checked after the c2d4f478bc3 one, whose words are unchanged ("npnr-m12 is the build for c2d4f478bc3").
- No knob; compat stays exact (no change to the compat paths). Comments: rulec_round.cc's header and pin notes,
  rulec_round.h's `which` list, line_size.cc's refusal paragraph (ea5c9fd7c4c, npnr-m13's).

**Patch:** `repo/npnr/patches/m14/npnr-async-timing.patch` = `git diff e79c6b16 npnr-m14` (67 files, +32907 / -15),
sha256 **`b791107fa268ce0a8f12b698e11cdf5bb98d376ee1e9e4f10082c39b43b28419`** (untracked: the caller commits).
srcchk (`srcchk_m14.sh`): upstream bfdeaf7c + repo/patches + the m14 patch = `git archive npnr-m14`, 1079 files,
**0 diff lines**.

## 2. Builds

`build_m14.sh` (build_m13.sh with new names, **-j2 on CPUs 4,5**, nice 10); new build dirs, new tc/ dirs (tc/m13's
symlink layout: only nextpnr-xilinx is a file). The standalone drivers (runs/m14/npnr/xilinx/rulec, hooks on) first:
214 s, 0 warnings.

| toolchain | build dir | configuration | nextpnr-xilinx sha256 | toolchain.sh repo/ | runs/m14/res |
|---|---|---|---|---|---|
| tc/m14  | build/m14  | flow | `aea5366f9f929858f70fa7a0366e3a65093ec60702ed1eb23f5304bd6bf1d528` | rc 0, 10 / 10 ok | rc 0, 10 / 10 ok |
| tc/m14c | build/m14c | `-DRULEC_PY_COMPAT=ON` | `3631991e09d1cd2c2538cdb90bea2ad364328c57c864fc5e0bf0d08f7e927a23` | rc 0, 10 / 10 ok | rc 0, 10 / 10 ok |
| tc/m14t | build/m14t | compat + `-DNPNR_TEST_HOOKS=ON` | `d886d9bf451feaed48359bdec2d3f1f351ebe1ab9237dc662d382ee49509ba3e` | rc 0, 10 / 10 ok | rc 0, 10 / 10 ok |

- Build times: m14c 335 s, m14 275 s, m14t 278 s. Version string 0.9.2-256-g1a630fab.
- Warnings: 206 lines in each build, all upstream (205 hashlib.h, 1 pybindings.cc); **0 in xilinx/**.

**Literals** (`literals_m14.sh`, `runs/m14/literals.txt`):
- All 16 columns (m13's 15 + m14's own "npnr-m13 is the build for ea5c9fd7c4c") in tc/m14, tc/m14c, tc/m14t.
- Farm fingerprints (m13's thirteen + m14's own): tc/m14* 14 / 14; tc/m13* 13 / 14; tc/m12* 12 / 14; tc/a21 and the
  installed binary 0 / 14. **m14's own literal is absent in tc/m13*, tc/m12*, tc/a21 and the installed binary.**
- Hook names in the flow and compat binaries: only m10's dead strings (nojson, "RULEC_TRACE verify %d:%s", so_c_plant,
  so_dip_plant), exactly tc/m13's / tc/m13c's lines. tc/m14t has every hook name tc/m13t has.

## 3. Check 1: the rows against the patched Python (compat), at runs/m14/res

`chk1_14.sh` per round: research's Python at runs/m14/res (`refm14.sh` = rw's refrw.sh: so_dump.py, i.e. signoff_size.py
unchanged with every audit run's rows dumped, at SLOW and FAST; merge_rules.py; the join dip gate; size_step.sh's R!
tail; status), then the reference against rw's (runs/rw/ref: the Python at 203da2033c2 + v34.1c parts, whose rule files
are ea5c9fd7c4c's), `cmp14.sh` (rulec_size --signoff compat at both corners: every run's rows with the how text, family
W checked; verdict, signoff.txt, sizes, negative_sized, merge, dip gate) and `round14.sh` (rulec_round_compat, the whole
round, hash check on), both m13's scripts with m14's paths. The xray SDF of the 12 rounds is rw's (xray_delay.py is the
same file, 9e772f05; md5 checked against rw's source.txt, 12 / 12); A1's is made by xray_delay.py at runs/m14/res.

**First pass discarded** (kept in `runs/m14/first_pass_no_prjxray/`): refrw.sh / round13.sh set `TC=tc/m9`, which the
retention removed; signoff_size.py's in-net split imports prjxray from `$TC/openxc7-src`, so it failed closed ("in-net
split: FAILED (credit 0): No module named 'prjxray'") on both sides. TC=tc/m14 now (the same prjxray source); every number
below is from the second pass, with the in-net split working (tm 30 pairs, prime 40, countloop 87, A1 66 / 69).

### 3.1 The backslash fixture (A1: varshift plain s1, abc9)

`prep_a1.sh`: s11t's KEEP route (runs/s11t/arms/abc9_s1, ea5c9fd7c4c + synth_arm + both patches, tc/m13t) as a round
dir: xray_delay.py at runs/m14/res gives **178544f2 = s11t's C++ hook SDF**, arcs.tsv equal; 68 backslash-named kernel
cells; an empty start.vh (the route was built BD_SIZES=none), sizes.vh = size_io.py cur (151 defines).

- **The patched Python** (`a1_rows.py`, base run): 380 rows per corner, 28 W rows, **umux11's 6 W rows audited at both
  corners**: SLOW ack0.vs1 14972, ack0.vs2 14845, ack1.vs0 14991, ack1.vs2 14825, ack2.vs0 14773, ack2.vs1 14734 ps;
  FAST 6801 / 6744 / 6803 / 6738 / 6725 / 6717 ps (how "nocrpr"). Also 3 E rows that name a backslash pin
  (`E bridge_i.udut.umux11.$abc$107500$lut\uj{0,1,2}.b/A6`: SLOW 2156 / 1932 / 2242, FAST 945 / 843 / 991). Status
  short 9.
- **m14 (rulec_size --signoff compat):** 156 / 156 runs matched at each corner, every checked row equal with its how text
  (A 3744, E 10764, J 1248, **W 4368**, other 39156 per corner), RESULT SAME at both; A'j 10 records / 42 derivations 0
  differences; verdict.tsv SAME (98 / 95 lines), signoff.txt, sizes.vh, negative_sized SAME; merged sizes.vh (151
  defines), negative_sized before / after the dip gate, joindip.tsv, dip.tsv SAME.
- **m14 (rulec_round_compat, hash check on):** rc 0, 15 s; status short 9 SAME; cur sizes.vh, both corners' sizes /
  negative_sized / verdict.tsv, jd, merged sizes / negative_sized, joindip.tsv, dip.tsv, chains.tsv (207 lines) SAME.
  DIFFER only on the in-net split's candidate list (66 vs 46 SLOW, 69 vs 49 FAST: netsplit_cands.json, netsplit.json and
  signoff.txt's pair count) -- the known difference, named since m9 (rw README 4: the C++ list is a subset; m13 has it
  on every round: tm_r1 30 vs 25). The 20 pairs only the Python lists are of the kind the known difference is made of
  on every round: a link's latch output into a mux's two join LUTs (umux0-umux10) and the feeding links' ctl -> rdly /
  lat forks; 4 of them are umux11's through its abc9-named decode LUTs (`$abc$107500$lut\uj{0,1,2}.b`), so A1 adds no new
  kind (tm_r1: 5 Python-only pairs, 2 into a mux; prime r1 13 / 7; countloop r1 23 / 20). m14's list is m13's + one
  pair (ulink_n_index_53's ctl fork, from umux11's rows now audited); the C++ list names no backslash pin at all.
- **The flow round (rulec_round):** status short 9, verdict.tsv = compat's at both corners.
- **Negative control: m13's drivers on the same inputs differ.** rulec_size (m13): RESULT DIFFERS at both corners;
  W rows "in one run only" 912 (= umux11's 6 rows x 152 runs) and E 456 (its 3 backslash E rows), 4 runs only on each
  side; verdict.tsv gains `GATE G -1 G W-unmeasured bridge_i.udut.umux11 ... could not time this mux: not measured`;
  negative_sized gains `G W-unmeasured bridge_i.udut.umux11` and `G E-orphan skew`; sizes.vh DIFFER (11 DIFFER lines).
  rulec_round_compat (m13, --no-rev-check): status short 13 against the Python's short 9 (19 DIFFER lines). m13 with the
  hash check on refuses the patched tree (rc 3) -- the lane's fallback.

### 3.2 The 12 reference rounds (tm r1-4, prime r1-6, countloop r1 / r4)

| round | m14 Python status | vs rw's reference | sizes.vh defines vs rw (slow / fast / merged) | dumps vs rw (slow / fast) | cmp: DIFFER lines, RESULT SAME, W rows slow / fast | round: status; DIFFER items | vs m13's output files |
|---|---|---|---|---|---|---|---|
| a1_r1 | short 9 | 0 SAME, 0 DIFFER (none) | - | - | 0, 2 / 2,  4368/4368 4368/4368 | status.txt SAME: short 9; rule_fast/netsplit_cands.json rule_fast/netsplit.json rule_fast/signoff.txt rule_slow/netsplit_cands.json rule_slow/netsplit.json rule_slow/signoff.txt  | - |
| tm_r1 | short 5 | 10 SAME, 3 DIFFER (rule_slow/sizes.vh rule_fast/sizes.vh rule/sizes.vh ) | SAME SAME SAME  | RESULT SAME RESULT SAME  | 0, 2 / 2,  536/536 536/536 | status.txt SAME: short 5; rule_fast/netsplit_cands.json rule_fast/netsplit.json rule_fast/signoff.txt rule_slow/netsplit_cands.json rule_slow/netsplit.json rule_slow/signoff.txt  | cmp SAME, round SAME |
| tm_r2 | short 18 | 10 SAME, 3 DIFFER (rule_slow/sizes.vh rule_fast/sizes.vh rule/sizes.vh ) | SAME SAME SAME  | RESULT SAME RESULT SAME  | 0, 2 / 2,  576/576 624/624 | status.txt SAME: short 18; rule_fast/netsplit_cands.json rule_fast/netsplit.json rule_fast/signoff.txt rule_slow/netsplit_cands.json rule_slow/netsplit.json rule_slow/signoff.txt  | cmp SAME, round SAME |
| tm_r3 | short 15 | 10 SAME, 3 DIFFER (rule_slow/sizes.vh rule_fast/sizes.vh rule/sizes.vh ) | SAME SAME SAME  | RESULT SAME RESULT SAME  | 0, 2 / 2,  552/552 576/576 | status.txt SAME: short 15; rule_fast/netsplit_cands.json rule_fast/netsplit.json rule_fast/signoff.txt rule_slow/netsplit_cands.json rule_slow/netsplit.json rule_slow/signoff.txt  | cmp SAME, round SAME |
| tm_r4 | short 15 | 10 SAME, 3 DIFFER (rule_slow/sizes.vh rule_fast/sizes.vh rule/sizes.vh ) | SAME SAME SAME  | RESULT SAME RESULT SAME  | 0, 2 / 2,  552/552 576/576 | status.txt SAME: short 15; rule_fast/netsplit_cands.json rule_fast/netsplit.json rule_fast/signoff.txt rule_slow/netsplit_cands.json rule_slow/netsplit.json rule_slow/signoff.txt  | cmp SAME, round SAME |
| pr_r1 | short 60 | 10 SAME, 3 DIFFER (rule_slow/sizes.vh rule_fast/sizes.vh rule/sizes.vh ) | SAME SAME SAME  | RESULT SAME RESULT SAME  | 0, 2 / 2,  864/864 864/864 | status.txt SAME: short 60; rule_fast/netsplit_cands.json rule_fast/netsplit.json rule_fast/signoff.txt rule_slow/netsplit_cands.json rule_slow/netsplit.json rule_slow/signoff.txt  | cmp SAME, round SAME |
| pr_r2 | short 8 | 10 SAME, 3 DIFFER (rule_slow/sizes.vh rule_fast/sizes.vh rule/sizes.vh ) | SAME SAME SAME  | RESULT SAME RESULT SAME  | 0, 2 / 2,  864/864 864/864 | status.txt SAME: short 8; rule_fast/netsplit_cands.json rule_fast/netsplit.json rule_fast/signoff.txt rule_slow/netsplit_cands.json rule_slow/netsplit.json rule_slow/signoff.txt  | cmp SAME, round SAME |
| pr_r3 | short 7 | 10 SAME, 3 DIFFER (rule_slow/sizes.vh rule_fast/sizes.vh rule/sizes.vh ) | SAME SAME SAME  | RESULT SAME RESULT SAME  | 0, 2 / 2,  864/864 888/888 | status.txt SAME: short 7; rule_fast/netsplit_cands.json rule_fast/netsplit.json rule_fast/signoff.txt rule_slow/netsplit_cands.json rule_slow/netsplit.json rule_slow/signoff.txt  | cmp SAME, round SAME |
| pr_r4 | short 6 | 10 SAME, 3 DIFFER (rule_slow/sizes.vh rule_fast/sizes.vh rule/sizes.vh ) | SAME SAME SAME  | RESULT SAME RESULT SAME  | 0, 2 / 2,  840/840 1020/1020 | status.txt SAME: short 6; rule_fast/netsplit_cands.json rule_fast/netsplit.json rule_fast/signoff.txt rule_slow/netsplit_cands.json rule_slow/netsplit.json rule_slow/signoff.txt  | cmp SAME, round SAME |
| pr_r5 | short 23 | 10 SAME, 3 DIFFER (rule_slow/sizes.vh rule_fast/sizes.vh rule/sizes.vh ) | SAME SAME SAME  | RESULT SAME RESULT SAME  | 0, 2 / 2,  912/912 924/924 | status.txt SAME: short 23; rule_fast/netsplit_cands.json rule_fast/netsplit.json rule_fast/signoff.txt rule_slow/netsplit_cands.json rule_slow/netsplit.json rule_slow/signoff.txt  | cmp SAME, round SAME |
| pr_r6 | short 5 | 10 SAME, 3 DIFFER (rule_slow/sizes.vh rule_fast/sizes.vh rule/sizes.vh ) | SAME SAME SAME  | RESULT SAME RESULT SAME  | 0, 2 / 2,  840/840 840/840 | status.txt SAME: short 5; rule_fast/netsplit_cands.json rule_fast/netsplit.json rule_fast/signoff.txt rule_slow/netsplit_cands.json rule_slow/netsplit.json rule_slow/signoff.txt  | cmp SAME, round SAME |
| cl_r1 | short 38 | 10 SAME, 3 DIFFER (rule_slow/sizes.vh rule_fast/sizes.vh rule/sizes.vh ) | SAME SAME SAME  | RESULT SAME RESULT SAME  | 0, 2 / 2,  9196/9196 9082/9082 | status.txt SAME: short 38; rule_fast/netsplit_cands.json rule_fast/netsplit.json rule_fast/signoff.txt rule_slow/netsplit_cands.json rule_slow/netsplit.json rule_slow/signoff.txt  | cmp SAME, round SAME |
| cl_r4 | short 31 | 10 SAME, 3 DIFFER (rule_slow/sizes.vh rule_fast/sizes.vh rule/sizes.vh ) | SAME SAME SAME  | RESULT SAME RESULT SAME  | 0, 2 / 2,  8474/8474 8550/8550 | status.txt SAME: short 31; rule_fast/netsplit_cands.json rule_fast/netsplit.json rule_fast/signoff.txt rule_slow/netsplit_cands.json rule_slow/netsplit.json rule_slow/signoff.txt  | cmp SAME, round SAME |

- **The m14 Python = rw's Python** on all 12: status, verdict.tsv, negative_sized, signoff.txt, merged negative_sized,
  dip.tsv, joindip.tsv SAME; every audit run's dump equal (scratch/m13/cmp_pydumps.py, both corners); sizes.vh equal in
  every `define (the files differ only in their first line, which names the route dir). The fix changes nothing on
  these routes.
- **The m14 compat drivers = the m14 Python** on all 12: cmp RESULT SAME at both corners with W rows equal (536-9196 per
  corner), 0 DIFFER lines; round status SAME and every file SAME but the known in-net candidate list (tm 30 vs 25, prime
  40 vs 27, countloop 87 vs 64).
- **m14's output files = m13's** (cmp_ID.txt / round_ID.txt against runs/m13's, times and paths masked): SAME 12 / 12.
- The flow round (rulec_round) on tm_r1 / cl_r1: status short 5 / short 38 SAME, verdict.tsv = compat's at both corners;
  tm_r1's one residue line is the A'j sign-off credit rw and m13 recorded (-9.09e-13 ps).

### 3.3 The unpatched Python on A1: m13 = ea5c9fd7c4c's Python, m14 = the patched one

`extra_a1.sh` (after the lanes): research's Python at **runs/m14/res0** (a clean ea5c9fd7c4c worktree, made for this and
removed after) on the same A1 round (`runs/m14/ref0`, 335 s a corner):
- **The unpatched Python is another result:** status **short 13** against the patched short 9; verdict.tsv gains
  `GATE G -1 G W-unmeasured bridge_i.udut.umux11 rule W (tighten.py, the mux acknowledge race, formal A121 Q2) could not
  time this mux: not measured` at both corners (98 -> 100 / 95 -> 97 lines; "2 other gating row(s) (G 2)");
  negative_sized differs; every one of the 157 audit runs per corner differs (dumps: W rows 4396 -> 3454 = umux11's 6
  x 157, E 10833 -> 10362 = its 3 backslash E rows x 157).
- **m13's rulec_size = the unpatched Python:** 156 / 156 runs matched, every checked row equal with its how text (A 3744,
  E 10296, **W 3432** per corner), RESULT SAME at both; verdict.tsv (100 / 97 lines), sizes.vh, negative_sized SAME;
  merged sizes.vh (151 defines) and negative_sized before / after the dip gate SAME.
- **m13's rulec_round_compat at the unpatched tree, hash check on** (it accepts ea5c9fd7c4c): rc 0, 17 s, **short 13**
  = the unpatched Python; DIFFER only on the known in-net candidate list (60 vs 45 SLOW, 63 vs 48 FAST).
- **m14's rulec_size against the unpatched Python:** 11 DIFFER lines, RESULT SAME 0 / 2 (it must differ: it follows the
  patch).

So on the first backslash route each build equals its own research tree exactly, and they differ from each other by
umux11's audited W rows and the 3 E rows that name its decode LUTs' pins: **the twins are the whole change.**

## 4. Check 4: the refusals

- **By name, the drivers** (`drv14.sh`, rulec_round = the flow driver on m14's tm_r1 round, `runs/m14/drv/refuse.txt`):
  - SZ_R = ea5c9fd7c4c unpatched (runs/s11t/res, clean, read only): **rc 3**, "UNSUPPORTED: SZ_R ... is research
    ea5c9fd7c4c (v34.1c), whose rule tools (tighten.py, corner_sdf.py, arb_fork.py) drop every backslash of an SDF name:
    this build follows ea5c9fd7c4c + sdf_unescape_all (rule W, rule code a95eb1adeb50) (an escaped backslash stays one,
    as in the routed design's names); **npnr-m13 is the build for ea5c9fd7c4c**".
  - runs/rw/res (203da2033c2 + v34.1c parts, m13's tree): the same refusal -- its REV34 files are ea5c9fd7c4c's, so
    the message names ea5c9fd7c4c (the hash cannot tell the two trees apart, and m13 is right for both).
  - c2d4f478bc3 (runs/v341b/res): rc 3, "... which has no rule W ... **npnr-m12 is the build for c2d4f478bc3**";
    c100d8aad5 (runs/m5c2/res1a): rc 3, "... npnr-m10 is the build for c100d8aad5". Both lines equal m13's refuse.txt
    with the pin string and paths masked.
  - the patched tree runs/m14/res: rc 0, short 5.
- **By name, in a lane** (lanes_m14.sh `ea`): test_memory_10 s2 at runs/m14/res0 (a clean ea5c9fd7c4c worktree +
  build/frontend, made for the lane and removed after) with tc/m14, no environment: **every round (3 / 3) logs
  "IN-PROCESS ROUND FAILED (not supported: SZ_R ... is research ea5c9fd7c4c (v34.1c) ... npnr-m13 is the build for
  ea5c9fd7c4c)" and falls back**: 0 ok, 3 fell back to res0's size_step.sh (188-200 s a round). Rounds short 1 / short 1 /
  clean, final sdf **5a313643** / fasm **441a4c48** = tm_m14c (the compat lane at the patched tree, below); cmp_round.py
  against tm_m14c: VERDICT SAME (0 differences).
- **The parallel-arc control** (drv14.sh: m12's pa_route.sh with m14's rulec_size; divmodu r2, m13's xray SDF of it,
  xray_delay.py being the same file at runs/m14/res): the INTERCONNECT into `udivui0.uhold$LUT5/A4` written twice: rc 1,
  "ack-cut site bridge_i.udut.udivui0: 2 parallel arc(s) into the joined pin ...", verdict.tsv not written; hook P
  (RULEC_NEG_ACKCUT=P) on the unedited SDF: rc 1, the same refusal "(one planted: RULEC_NEG_ACKCUT=P)"; plain: rc 0,
  verdict.tsv = the step's and = the Python's (runs/m13/ref/du_r2). Output = m13's pa_route.txt byte for byte. (The
  refusal still says "npnr-m12 and npnr-m13 do not match it"; m14 does not either -- wording only, see 9.)
- **Test-hook faults** (lanes_m14.sh `e`: tc/m14t, `XRAY_RC_NEGCTL=unresolved` + `NEXTPNR_SIZER_INPROC_FAIL=3:nojson`,
  test_memory_10 s2 at runs/m14/res): the log names the TEST BUILD; round 1 falls back ("no in-process xray SDF for this
  round": 1 routing element did not resolve, so nothing is written in-process and the step runs xray_delay.py), round 3
  falls back (routed JSON absent-for-test), round 2 in-process (1 ok, 9.3 s). This design takes 3 rounds at ea5c9fd7c4c
  (below), so there is no round 4. Rounds short 1 / short 1 / clean, final 5a313643 / 441a4c48 = tm_m14c; cmp_round.py
  against tm_m14c: VERDICT SAME (0 differences).
- **tm_m14c** (the comparison lane: test_memory_10 s2 at runs/m14/res, tc/m14c, no environment): 3 / 3 in-process
  (28.4 s in all), rounds short 1 / short 1 / clean, final sdf 5a313643 / fasm 441a4c48. **Not m13's tm_m13c route**
  (dbe85ae6 / 5c5ebe43, short 5 / 1 / 6 / clean): that lane was built at runs/rw/res, whose HEAD is 203da2033c2;
  ea5c9fd7c4c's t2p_fix moves bdc/emit.py and bdc/mem.py (+138 / -3), so test_memory_10 is another netlist here
  (lane2.sh builds at the research tree's HEAD). Every lane comparison below is at ea5c9fd7c4c's netlist.

## 5. Check 3: no environment, and the hold fix (mul_example task 152, tc/m14)

Staged again with scratch/v34b/stage_m152.sh (runs/holddyn/rtree, a repo worktree at ec1908c88c + dynsta), run with
repo/npnr/data/holddyn/run_task.sh, as m13 (lanes_m14.sh `d`); runs/holddyn removed after (its rtree with `git worktree
remove --force`), results kept in runs/m14/d_keep:
- **No environment** (no NEXTPNR_ / RULEC_ / XRAY_RC_ / BD_ variable): status=OK, fasm **e71f3953af2f**, npsdf
  **cae4c5558502** = tc/a21 and m13; hold=FAIL at -186.0 ps (13 failing), as expected without the fix.
- **Hold fix on** (NEXTPNR_HOLD_FIX=1): **hold=PASS**, hold_exact 0.0 ps, 0 failing; fasm 4c9d7a44fa27 = m13.
- Both result lines equal m13's (runs/m13/d_keep) with the nextpnr sha masked.
- The staging's manifest reports est.txt and export.log not matching (path-only lines), as m12 / m13 recorded.

## 6. Check 2: the in-process lane at the patched tree

### 6.1 varshift A1 s1 (BD_SYNTH_ARM=abc9), the first in-process lane on a backslash route

`lane_a1.sh` (after_chk1.sh, then extra_a1.sh): lane2.sh with `v20/varshift_s1.spec`, `BD_SYNTH_ARM=abc9`, RV_R =
runs/m14/res; the lane's build checkout is made first at ea5c9fd7c4c + synth_arm + both patches (lane2.sh keeps a
checkout's changes when it detaches it at HEAD) and removed at the end. Every lane: 1 arm line in the build log, abc9 in
synth.log 27 times, **68 backslash-named kernel cells in the final routed JSON**, 0 W-unmeasured rows in any round's
verdict, and **umux11's 6 W rows audited in every round at both corners** (verify.txt), with its 3 backslash E rows.

| lane | toolchain | in-process | rounds (status, elements) | final sdf / fasm | against the step lane (cmp_round.py) |
|---|---|---|---|---|---|
| a1_m13 = **the step** | tc/m13 (refuses the patched tree by hash: "corner_sdf.py / tighten.py / arb_fork.py differ from research 203da2033c2 + v34.1c part 1's") | 0 / 4, 4 fell back to runs/m14/res's size_step.sh (295-309 s a round) | short 71 (612) / short 2 (426) / short 16 (430) / clean (430) | **e913aa1e / ffaf8e50** | - |
| a1_m14c | tc/m14c (compat) | **4 / 4** (54.8 s in all) | short 71 (612) / short 2 (426) / short 16 (430) / clean (430) | **e913aa1e / ffaf8e50** | **every compared file == in rounds 1-4** (chains.tsv, status, sizes.vh, sizer.log, both corners' rule sizes / negative_sized, race / racek / race_pad, specs/ (14)); arcs.tsv md5 equal in all 4 rounds (recorded by prune_lane) |
| a1_m14 | tc/m14 (flow) | 4 / 4 (55.1 s in all) | short 71 (614) / short 3 (417) / short 21 (422) / clean (422) | fd0ff8b6 / c5b1c0f4 (its own) | r1: status, input sizes.vh, negative_sized, routed.json, arcs.tsv, both corners' verdict.tsv == ; **one element** of the proposal (ca/rule/sizes.vh) differs, so chains.tsv and sizer.log too; from r2 the routes part (29 differences in all) |

- **The compat build is the step, round for round, on a backslash route.** The two "DIFFERS (only in B)" items in
  cmp_round's output (routed.json, arcs.tsv) are files the step lane's prune had already deleted; by the recorded md5s,
  arcs.tsv is equal in all four rounds; routed.json's bytes differ between a step and an in-process lane on tm as well
  (tm_m13s 16e07d23 / tm_m14c ce05b226 at r1, where cmp_round says ==), and routed.untrimmed differs (f662026e /
  786392a2), as on tm here (f4759bf6 / feaa9eed) and in m13's lanes (51a37b15 / 0a0b49f6).
- **The flow build takes its own roundings at round 1:** `BD_SZ_BRIDGE_I_UDUT_ULINK_N155_UACK` 48 (step) / 49 (flow)
  in rule_fast's proposal: the same four PAD steps for `F bridge_i.udut.uxori11.udly`, each 1-2 ps apart (-754 / -148 /
  -16 against -755 / -149 / -18 ps), so the flow build adds one more pad (kernel links 477 against 478); rule_slow's
  sizes equal, verdicts equal at both corners. This is the flow build's recorded behaviour (dack's pr_f, m13's prime
  lane: "the flow build's own roundings, by design not the step", repo/npnr/data/m13/README.md), not a name effect: the line is a delay
  pad on uxori11, no backslash in it, and the compat build, with the same twins, equals the step. On the fixture route
  (prep_a1, another route: arcs ea1280ee against the lane's 26098e36) the flow round's sizes equal compat's. The flow
  lane converges too (4 rounds, clean).

### 6.2 test_memory_10 s2 (lanes_m14.sh `tm13`, `tmf`, `tm`)

| lane | toolchain | in-process | rounds | final sdf / fasm | against the step |
|---|---|---|---|---|---|
| tm_m13s = **the step** | tc/m13 (refused by hash: 3 / 3) | 0 / 3 (189-199 s a round) | short 1 / short 1 / clean | 5a313643 / 441a4c48 | - |
| tm_m14c | tc/m14c | 3 / 3 (28.4 s) | short 1 / short 1 / clean | 5a313643 / 441a4c48 | VERDICT SAME, every file == in rounds 1-3 (routed.json and arcs.tsv included) |
| tm_m14 | tc/m14 (flow) | 3 / 3 (28.4 s) | short 1 / short 1 / clean | 5a313643 / 441a4c48 | VERDICT SAME, every file == ; and = tm_m14c |

The in-process rounds are 10-11 s against the step's 189-199 s (about 18x); on A1, 14-16 s against 295-309 s (about
20x). W rows in the rounds' verdict.tsv: 0 in every lane (none gates).

## 7. Predictions scored (PREDICT.txt)

| id | prediction (short) | conf. | outcome |
|---|---|---|---|
| P0a | drivers + 3 builds compile, 0 warnings in xilinx/ | 90 % | held |
| P0b | toolchain.sh rc 0, 10 / 10, all three | 90 % | held (from repo/ and from runs/m14/res) |
| P0c | m14's literal in all three, absent elsewhere; m13's columns kept | 95 % | held (16 / 16 in tc/m14*; 0 of m14's own in tc/m13*, tc/m12*, tc/a21, installed) |
| P0d | flow / compat: only m10's dead hook strings; tc/m14t has the hook names | 90 % | held |
| P0e | srcchk 0 diff lines | 90 % | held (1079 files) |
| P1a | the 12 references at runs/m14/res = rw's | 85 % | held (every define, dump, verdict, status) |
| P1b | compat = the m14 Python on the 12; round "every file SAME" | 85 % | **half**: cmp RESULT SAME 12 / 12, statuses SAME; the round's in-net candidate list DIFFERS as on every round since m9 -- I forgot to except the known difference |
| P1c | A1: patched Python has umux11's 6 W rows per corner, audited | 75 % | held |
| P1d | A1: rulec_size compat = patched Python, rows / verdict / sizes | 65 % | held (W 4368 per corner equal with how) |
| P1e | A1: rulec_round_compat = the patched step | 65 % | held but for the same known candidate list (status, sizes, verdicts, merge SAME) |
| P1f | A1: m13 differs (umux11's W rows unmeasured) | 90 % | held (912 W rows in one run only; GATE G W-unmeasured umux11; and m13 = the unpatched Python, 3.3) |
| P4a | drivers: ea5c9fd7c4c rc 3 naming npnr-m13; c2d4f478bc3 rc 3 naming npnr-m12; patched rc 0 | 90 % | held |
| P4b | a lane at unpatched ea5c9fd7c4c: every round refused by name, falls back, = the step | 85 % | held (3 / 3 refused by name; final = tm_m14c = tm_m13s) |
| P4c | tc/m14t faults: r1, r3 fall back, r2 / r4 in-process, final = compat lane | 85 % | held (the design takes 3 rounds at ea5c9fd7c4c: no r4) |
| P4d | parallel-arc: duplicate and hook P refuse, plain rc 0 | 90 % | held |
| P3a | mul_example no env: fasm e71f3953af2f, npsdf cae4c5558502 | 90 % | held |
| P3b | hold fix: PASS, fasm 4c9d7a44fa27 | 90 % | held |
| P2a | compat lane at the patched tree = the step's, every round file and the final route | 80 % | held on A1 (4 rounds) and on test_memory_10 (3 rounds) |
| P2b | flow lane = the step on test_memory_10 (90 %); on A1 it may take its own roundings | 55 % | held: = the step on test_memory_10; on A1 its own roundings at r1 (one element). A "may" scores weakly |

18 of 19 held, one half: the miss is my wording, the difference itself was known.

## 8. Footprint and what is left

- **Made and left for the caller:** the nextpnr worktree runs/m14/npnr (739 MB; branch npnr-m14, local commit 1a630fab,
  never pushed), the repo worktree runs/m14/res (417 MB, ea5c9fd7c4c + the two patches, the tree tc/m14 accepts),
  build/m14, build/m14c, build/m14t (about 685 MB each), tc/m14, tc/m14c, tc/m14t (177 MB each), the untracked patch
  repo/npnr/patches/m14/npnr-async-timing.patch, and this folder.
- **runs/m14: 1.8 GB** (ref 309 MB, ref0 31 MB, drv 68 MB, a1 27 MB, rnd / cx small; every lane pruned by prune_lane.sh,
  outputs.md5 kept); the sign-off SDFs of finished references deleted (`trim_ref.sh`). runs/ in all: 20 GB (it was
  20 GB before this run; m14 is 1.8 GB of it).
- **Made and removed by my scripts:** runs/m14/res0 (twice: the `ea` lane and extra_a1.sh), every lane's build checkout,
  runs/holddyn (staged by stage_m152.sh, its rtree removed with `git worktree remove --force`).
- Nothing of mine runs (checked at the end).

## 9. What is open

- **The parallel-arc refusal's words** (rulec_ackcut.cc:517) still say "npnr-m12 and npnr-m13 do not match it"; m14
  does not match it either. Wording only; the behaviour was checked (4).
- **runs/rw/res (203da2033c2 + v34.1c parts) is refused as "ea5c9fd7c4c"**: REV34_C hashes its 17 files, which are
  ea5c9fd7c4c's, so the message names ea5c9fd7c4c; npnr-m13 is the right build for both trees.
- **The in-net split's candidate list** (the C++ list a subset of the Python's, named since m9) is still there; on A1
  too it is gate-neutral (verdicts, sizes, status equal).
- **The flow build's own roundings** also show on A1 (one element at round 1). A farm route with tc/m14 on varshift A1
  is therefore its own route, not the step's; the compat build is the step's.
- **m13's tm_m13c lane is not comparable** to m14's test_memory_10 lanes: it was built at 203da2033c2, whose bdc
  produces another netlist (ea5c9fd7c4c's t2p_fix).
- **The first pass** of check 1 (tc/m9 gone, prjxray missing on both sides) is discarded and kept in
  runs/m14/first_pass_no_prjxray/; any old script that still sets `TC=tc/m9` fails the same way.
- **Not done:** no farm request, no farm toolchain (build here and copy to $SHARED, per Jason 12-24, is the caller's
  step), nothing committed or pushed.

## 10. Files

- Scripts (here): `revhash.py`, `build_m14.sh`, `builds.sh`, `post_build.sh`, `literals_m14.sh`, `srcchk_m14.sh`,
  `prep_a1.sh`, `refm14.sh`, `cmp14.sh`, `round14.sh`, `chk1_14.sh`, `run_m14.sh`, `run_chk1.sh`, `chk1_table.sh`,
  `a1_rows.py`, `trim_ref.sh`, `drv14.sh`, `lane_m14.sh`, `lanes_m14.sh`, `lane_a1.sh`, `after_chk1.sh`, `extra_a1.sh`.
- Results (runs/m14, not backed up): builds.log, post_build.log, literals.txt, srcchk.txt, toolchain_*.txt, srcdiff.txt,
  chk1.log, chk1_table.md, cmp_*.txt, round_*.txt, a1_rows.txt, pyd_*.txt, drv/, lanes.log, after.log, extra.log,
  a1_cmp.txt, a1c_cmp.txt, cmp13u_a1_r1.txt, cmp14u_a1_r1.txt, round13u_a1_r1.txt, d_keep/, the pruned lanes.
