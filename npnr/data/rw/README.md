# rw: rule W (research v34.1c part 1, formal A121's mux acknowledge race) in the C++ round

A helper run on 2026-12-24 from about 06:00 UTC. Predictions: `scratch/rw/PREDICT.txt`, written after the port's first
build and one smoke run, before any check result (scored in section 8). Bulk: `runs/rw/` (not backed up). Scripts:
`scratch/rw/`.

STATUS: **done; every check passes; nothing of mine is running.** One commit, b2fde375 on npnr-rw (not pushed). The
compat build equals research's patched Python on every row of every audit run, W included, at both corners, on 12 / 12
reference rounds (tm r1-4, prime r1-6, countloop r1 / r4) and lfsrfind x2 s1 rounds 1-3 (umux3, a bdc_muxn), with the
same verdicts, sizes, negative_sized, merges, dip gates and statuses; the band path equals corner_audit.py on tm_r1 and
pr_r1. research's test_rule_w.py cases through the C++: A / B PASS, NEG noloop / selpin / noavoid FAIL, values equal to
the Python's. The neg1 edit on one of our muxes gives W -11785 / -16350 ps and the same pads (neg1s) in both; an
untimeable mux gates W-unmeasured in both; npnr-m11 (W reverted) differs. tc/rw and tc/rwc pass toolchain.sh 10 / 10.
The lane at the patched tree: tc/m11 refuses by hash and falls back on 4 / 4 rounds, tc/rwc runs 4 / 4 in-process,
the same rounds and final sdf / fasm. npnr-rw refuses c2d4f478bc3's tree by name.

## 1. What was ported

Branch `npnr-rw` (nextpnr, local only, never pushed), from npnr-m11 3e539126, in the worktree `runs/rw/npnr`
(`git -C nextpnr worktree add -b npnr-rw <absolute path> npnr-m11`):

| commit | what |
|---|---|
| `b2fde375` | rule W in the C++ round; REV / REV34 at 203da2033c2 + part1_rule_w.patch; c2d4f478bc3 refused by name |

9 files, +446 / -19 against npnr-m11 (rulec_skew.cc +371).

- **The rule (`rulec_skew.cc`, `Ctx::rule_w`)**: tighten.py's section W line for line.
  - Sites (`mux_ack_sites`): bd_mux parents from their `.uj0` cells (needing `.uj1`), legs (uj0, uxa.u) and
    (uj1, uya.u); bdc_muxn parents from `muxn_decode_sites` (its notes become "its select decode is not read (...)"
    sites first, then the parents sorted, request pins in the decode list's order, joins `<p>.uj<k>.u`, acks
    `<p>.ua<k>.u`). The same reasons in the same words: "no cell X", "X has no single output or no recorded
    permutation for I1 / I2", "X's I2 is not its own feedback", "jn has no single output ...".
  - Timing: `cross_shortest` (the EARLY tables, heap ordered by (d, name rank, pin), limit 4000 state nodes, the
    avoid set) for z_ack's driver -> each leg's ctl_req pin and join -> driver; the join's own EARLY table for
    ctl_req -> join; t_fall = LATE(D -> z_ack), the loop = arc_of(D->z, O->fb, fb->O) at LATE; guard(t_fall + loop);
    t_rise = rise[k] + arc_of(D -> z) at EARLY; margin = t_rise - t_fall - loop - guard, per ordered pair (j, k).
  - Rows: `W <parent>.ack<j>.vs<k>`, knob none, the Python's text byte for byte (`VIOLATION` through the tolerant
    `opt.below`); a site that cannot be timed gives one gap row with the reason and "-- not audited".
  - The band path and the sign-off path both get W: the rule sits in the rule list after I and before B/C (the
    Python's log order); the band uses corner_audit's guard, the sign-off its EARLY = MIN / LATE = MAX twin with guard
    0. In the sign-off, W rows take the "nocrpr" branch (vb = va), as the Python's b_value does for a rule it does not
    name.
  - Incremental rounds: the sites (topology only) are cached in `Shared::wsetup` as rule E's `esetup` is; the timing
    is computed fresh every run.
- **Sizing:** W is a sized rule (`SIZED_RULES` gains W in corner_audit.py): `Sizer::sized_rule` "AEFHIKLBCSW"; the
  sign-off's join-dip gate set gains W (`so_jd_tsv`).
- **The gate:** gap triage (`rulec_verdict.cc`): GAP_KINDS gains W-unmeasured with GAP_GATE_WHY's text, the section
  order is "AHIFWLKBCD", a W gap row triages as `W-unmeasured` with its own text; exit codes count W rows below 0 and
  W gap rows.
- **Residue tolerance:** W's decisions are minima of continuous sums plus `margin < 0`; the sizing of a W row goes
  through the Sizer's tolerant below-slack test like every sized rule, and the row's `VIOLATION` text through
  `opt.below` (tolerance 1e-6 in the flow build, 0 in compat).
- **REV / REV34** (`rulec_round.cc`): RESEARCH_PIN and RESEARCH_PIN34 = "203da2033c2 + v34.1c part 1 (rule W, rule
  code cc78d91194c6)"; corner_audit.py FNV 0xcaa8e91f14c907fa (md5 f3c7c7d6), tighten.py 0xd9cfc3712d50a7cf (md5
  44c9db8b); every other research file's hash is unchanged. New REV34_B (m11's REV34, c2d4f478bc3): `run_round`
  refuses that tree by name, loudly: "SZ_R ... is research c2d4f478bc3 (v34.1b), which has no rule W: this build
  follows 203da2033c2 + v34.1c part 1 (...); a tree without W cannot be sized by a W build: npnr-m11 is the build for
  c2d4f478bc3". c100d8aad5 is refused as before.
- **Compat** stays exact (section 4); **no knob**; npnr-dack not merged.
- **Test hook** (`#ifdef NPNR_TEST_HOOKS`, compiled into the standalone drivers only): `RULEC_W_TEST=sites` prints the
  sites, `RULEC_W_TEST=noavoid` drops the avoid set (research's NEG noavoid). The nextpnr binaries hold no
  `RULEC_W_TEST` string.

**Patch:** `repo/npnr/patches/rw/npnr-async-timing.patch` = `git diff e79c6b16 npnr-rw` (65 files, 32348 lines,
+31536 / -15), sha256 **`d84f326a2d5d3437690b3710c186bb136637ae5a1659f1101d4ff0fc8c4eca82`** (untracked: the caller
commits). Scrub grep (the home path and the names CLAUDE.md lists): 0 lines on the
patch, this README and scratch/rw.

## 2. The research tree

`runs/rw/res`: a worktree detached at research 203da2033c2, both v34.1c patches applied with `git apply` (copies in
`runs/rw/sig/`: part1_rule_w.patch sha256 4751202a81e9..., part2_ctl_static_all1.patch d1057903184e...), build/frontend
copied from runs/v341b/res.
- `git diff --stat c2d4f478bc3 203da2033c2 -- <RULE_PATHS> auto_size.sh`: **empty** (0 lines). The rule files of
  203da2033c2 are c2d4f478bc3's; the C++ that followed c2d4f478bc3 (npnr-m11, rule code 9e84d69e6af3) needed only W.
- `rule_code.sh` on the patched tree: **rule_code=cc78d91194c6** code_head=203da2033c code_dirty=1 (runs/v341b/res,
  c2d4f478bc3: 9e84d69e6af3).
- Part 1 changes only tighten.py and corner_audit.py among the files REV hashes; part 2 changes route_ctl.sh,
  test_route_ctl.sh, suite_one.sh, test_suite_ctl.sh (the board / suite harness, none read by the round).
- research's t2p_fix.patch (bdc/emit.py, bdc/mem.py, held for v34.1c) touches no file REV hashes; not applied.

## 3. Check 5: the builds (first, since every other check uses them)

`scratch/rw/build_rw.sh rw|rwc` (scratch/m11/build_m11.sh with new names): new build dirs `build/rw` (flow:
RULEC_PY_COMPAT OFF) and `build/rwc` (compat ON), test hooks OFF in both, build/dev's configuration, `-j2`, nice 10, CPUs
6-7, installed as new `tc/rw` and `tc/rwc` (tc/m11's symlink layout: only nextpnr-xilinx is a file). The standalone
drivers (`runs/rw/npnr/xilinx/rulec`, its Makefile, hooks on) built first, rc 0.

| toolchain | nextpnr-xilinx sha256 | toolchain.sh from repo/ | from runs/rw/res |
|---|---|---|---|
| tc/rw  | `8095eab4fdc124d10948dff44aa752c2a1c0ffdd6c9222cec031cab116583def` | rc 0, 10 / 10 ok | rc 0, 10 / 10 ok |
| tc/rwc | `62dbfc3383c7f981ab3ffe8bffeb06e505b2839f4ac5f1d1dbf94d0682ab6f2f` | rc 0, 10 / 10 ok | rc 0, 10 / 10 ok |

- BD_TOOLCHAIN_LOG lines: `runs/rw/toolchain_{rw,rwc}_{repo,res}.log` (one "sha256 ok nextpnr-xilinx" line each).
- Warnings: 206 in each nextpnr build, all in upstream files (205 hashlib.h, 1 pybindings.cc); **0** in rulec/ or
  line_size.cc.
- `strings` on both nextpnr binaries: no `RULEC_W_TEST` (the hook is compiled out); the standalone drivers have it.

## 4. Check 2: row equality with the patched Python (compat)

References: `scratch/rw/refrw.sh` (scratch/v341b/ref341.sh at runs/rw/res; v341b's soak_xray.sdf reused, its md5
checked: xray_delay.py is unchanged) into `runs/rw/ref/ID`: research's signoff_size.py at SLOW and FAST through
scratch/m5c/so_dump.py (every audit run's rows dumped), merge_rules.py, the join dip gate. Comparison:
`scratch/rw/chk2.sh` per round:
- `cmprw.sh` (scratch/m11/cmp341.sh): `rulec_size --signoff` compat at each corner against every dumped run, by
  `scratch/rw/cmp_runs_w.py` (scratch/m5c2/cmp_runs.py with family W added to the checked families, `--how` on: the
  how text compared), the A'j dip records, verdict.tsv, signoff.txt, sizes.vh, negative_sized, the merge, the dip gate;
- `roundrw.sh` (scratch/m11/round341.sh): `rulec_round_compat`, the whole round at the patched tree (hash check on),
  file by file against the Python's round, status included;
- both outputs against m11's at c2d4f478bc3 (runs/m11/cmp_ID.txt, round_ID.txt) with timings, paths, the W lines and
  the "other rows N / N" counts masked.

| round | status (Python = C++ round = v341b) | runs matched slow / fast | W rows equal slow / fast (per run) | families E,A,B,J,C,Ch,S,W | verdict / signoff.txt / sizes / negative_sized | merge, dip gate | round files vs Python | vs m11's files |
|---|---|---|---|---|---|---|---|---|
| tm_r1 | short 5 = short 5 = short 5 | 67 of 67/67 / 67 of 67/67 | 536 of 536 / 536 of 536 (8/8) | SAME / SAME | SAME at both corners | SAME, SAME | SAME but netsplit(_cands).json and signoff.txt's in-net split count, both corners | cmp SAME, round SAME |
| tm_r2 | short 18 = short 18 = short 18 | 72 of 72/72 / 78 of 78/78 | 576 of 576 / 624 of 624 (8/8) | SAME / SAME | SAME at both corners | SAME, SAME | SAME but netsplit(_cands).json and signoff.txt's in-net split count, both corners | cmp SAME, round SAME |
| tm_r3 | short 15 = short 15 = short 15 | 69 of 69/69 / 72 of 72/72 | 552 of 552 / 576 of 576 (8/8) | SAME / SAME | SAME at both corners | SAME, SAME | SAME but netsplit(_cands).json and signoff.txt's in-net split count, both corners | cmp SAME, round SAME |
| tm_r4 | short 15 = short 15 = short 15 | 69 of 69/69 / 72 of 72/72 | 552 of 552 / 576 of 576 (8/8) | SAME / SAME | SAME at both corners | SAME, SAME | SAME but netsplit(_cands).json and signoff.txt's in-net split count, both corners | cmp SAME, round SAME |
| pr_r1 | short 60 = short 60 = short 60 | 72 of 72/72 / 72 of 72/72 | 864 of 864 / 864 of 864 (12/12) | SAME / SAME | SAME at both corners | SAME, SAME | SAME but netsplit(_cands).json and signoff.txt's in-net split count, both corners | cmp SAME, round SAME |
| pr_r2 | short 8 = short 8 = short 8 | 72 of 72/72 / 72 of 72/72 | 864 of 864 / 864 of 864 (12/12) | SAME / SAME | SAME at both corners | SAME, SAME | SAME but netsplit(_cands).json and signoff.txt's in-net split count, both corners | cmp SAME, round SAME |
| pr_r3 | short 7 = short 7 = short 7 | 72 of 72/72 / 74 of 74/74 | 864 of 864 / 888 of 888 (12/12) | SAME / SAME | SAME at both corners | SAME, SAME | SAME but netsplit(_cands).json and signoff.txt's in-net split count, both corners | cmp SAME, round SAME |
| pr_r4 | short 6 = short 6 = short 6 | 70 of 70/70 / 85 of 85/85 | 840 of 840 / 1020 of 1020 (12/12) | SAME / SAME | SAME at both corners | SAME, SAME | SAME but netsplit(_cands).json and signoff.txt's in-net split count, both corners | cmp SAME, round SAME |
| pr_r5 | short 23 = short 23 = short 23 | 76 of 76/76 / 77 of 77/77 | 912 of 912 / 924 of 924 (12/12) | SAME / SAME | SAME at both corners | SAME, SAME | SAME but netsplit(_cands).json and signoff.txt's in-net split count, both corners | cmp SAME, round SAME |
| pr_r6 | short 5 = short 5 = short 5 | 70 of 70/70 / 70 of 70/70 | 840 of 840 / 840 of 840 (12/12) | SAME / SAME | SAME at both corners | SAME, SAME | SAME but netsplit(_cands).json and signoff.txt's in-net split count, both corners | cmp SAME, round SAME |
| cl_r1 | short 38 = short 38 = short 38 | 242 of 242/242 / 239 of 239/239 | 9196 of 9196 / 9082 of 9082 (38/38) | SAME / SAME | SAME at both corners | SAME, SAME | SAME but netsplit(_cands).json and signoff.txt's in-net split count, both corners | cmp SAME, round SAME |
| cl_r4 | short 31 = short 31 = short 31 | 223 of 223/223 / 225 of 225/225 | 8474 of 8474 / 8550 of 8550 (38/38) | SAME / SAME | SAME at both corners | SAME, SAME | SAME but netsplit(_cands).json and signoff.txt's in-net split count, both corners | cmp SAME, round SAME |

W rows per run: tm 8 (4 bd_mux), prime 12 (3 bd_mux + a 3-input bdc_muxn), countloop 38 (16 bd_mux + a 3-input
bdc_muxn), lfsr 12 (3 bd_mux + umux3, a 3-input bdc_muxn: 6 ordered pairs, kind `(bdc_muxn)`). None below 0 on these routes; W changes no status (every round's
status = v341b's at c2d4f478bc3).

**Named differences (all known, none from W):**
- `rule_*/netsplit_cands.json` / `netsplit.json` and the in-net split count in signoff.txt (e.g. tm_r1 30 vs 25
  pairs): the C++ in-net split candidate list is a superset the Python prunes; known since m9, the same on every round
  as m11's (round files SAME against m11's).
- The flow build (rulec_round, rulec_size without --py-round) differs from the Python by roundings only, as m11:
  see 4.2.

### 4.1 lfsrfind x2 s1 iteration 1 (`scratch/rw/lfsrw.sh`)

Rounds 1-3 of the a21 lane (runs/lfsr/a21/sizer/rN; r4's round dir is gone) replayed at the patched tree with
`scratch/rw/rprw.sh` (scratch/lfsr/rp.sh: research's size_step.sh itself, its commands through so_dump.py,
rulec_round_compat, rulec_round, rulec_size --signoff compat and flow), the same round-common dip input as lfsr's
py_rN; rows by `rprows.sh` (cmp_runs_w.py --how), files by scratch/lfsr/rp_cmp.py.

| round | status: step / ref / rnd_c / rnd_F | compat rows (cx_a) slow, fast | W rows cx_a slow / fast | flow rows (cx_F) W | rp_cmp |
|---|---|---|---|---|---|
| r1 | short 8 x4 | RESULT SAME, SAME | 876 / 876 equal, 816 / 816 equal | 816 / 876 equal (20 <= 1 ps, 40 > 1 ps, max 2.3 ps) | step, rnd_c, cx_a SAME on every file |
| r2 | short 2 x4 | RESULT SAME, SAME | 828 / 828, 816 / 816 | 824 / 828 equal | step, rnd_c, cx_a SAME |
| r3 | short 6 x4 | RESULT SAME, SAME | 828 / 828, 816 / 816 | 822 / 828 equal | step, rnd_c, cx_a SAME |

(Checked rows / runs: W 876 at SLOW is 12 rows x 73 runs.) The statuses are lfsr's at 4d110da4e74 (short 8 / 2 / 6).
The flow build's differences (rnd_F, cx_F) are the ones scratch/lfsr found at c2d4f478bc3: the
ulink_n_trueResult_24 SDELAY / UACK tie (one line 2 -> 1, the other 1 -> 2) and sub-3-ps roundings; its W rows differ
by the same roundings (W's sums use the flow build's full-precision arcs). "lane DIFFER" on lines.tsv only: the a21
lane ran research without W, and lines.tsv's "bound by" text names the binding row.

### 4.2 The flow build

- tm_r1 flow: == tm_r1 a1F round rc=0 9.45 s wall 15.59 user 1.61 sys 847868 KB: size_step: round 1: short 5; proposal: 44 line(s) changed, kernel links 270 -> 177; verify: 0; status.txt SAME: short 5
-   slow verdict.tsv flow = compat
-   fast verdict.tsv flow = compat
-   residue: 1   band slow: floating-point residue: 1 decision(s) of the rule's own (sign-off credits, A'j) within 1e-06 ps of their bound read as at the bound (check(): replayed pair (b) - minimum -9.0949470177292824e-13 ps bridge_i.udut.ustore2.ujoin.genblk1.genblk1.g3.u.u/O6 -> bridge_i.udut.umem_controller1_up
-   residue: 1 residue (full precision), the rule's own comparisons: 1 decision(s) within 1e-06 ps of their bound read as at the bound:
- cl_r1 flow: == cl_r1 a1F round rc=0 20.95 s wall 38.41 user 2.36 sys 1385172 KB: size_step: round 1: short 38; proposal: 171 line(s) changed, kernel links 560 -> 450; verif; status.txt SAME: short 38
-   slow verdict.tsv flow = compat
-   fast verdict.tsv flow = compat

### 4.3 The band path (`scratch/rw/bandrw.sh`)

research's corner_audit.py --band 0.20 at the patched tree with the flow's band arguments (scratch/m5c/ref.sh), and
`rulec_size --band 0.20` compat on corner_audit's own corner SDF:

- == tm_r1 band 0.20: py band0.20 92.28 s wall 38.26 user 8.53 sys 635664 KB;py rc=0;cxx band0.20 5.56 s wall 3.71 user 0.11 sys 154628 KB;cxx rc=0; corner SDF soak.sdf
  - sizes.vh SAME (83 defines)
  - negative_sized SAME (2 rows)
  - verdict.tsv SAME (40 lines)
  - W lines: python 16, c++ 16; SAME
- == pr_r1 band 0.20: py band0.20 625.90 s wall 365.19 user 40.44 sys 2709924 KB;py rc=0;cxx band0.20 72.48 s wall 49.19 user 0.58 sys 325872 KB;cxx rc=0; corner SDF soak.sdf
  - sizes.vh SAME (93 defines)
  - negative_sized SAME (29 rows)
  - verdict.tsv SAME (81 lines)
  - W lines: python 24, c++ 24; SAME

## 5. Check 1: research's test_rule_w.py through the C++ (`scratch/rw/w_test_cxx.py`, out runs/rw/chk1)

The harness takes test_rule_w.py's graph and netlist builders (cases A, B, C), writes them as an SDF and a routed JSON,
runs `rulec_cli --a-frac 0 --a-min 0 --no-m3 --py-round` and compares with the test's expect(); it also runs the
patched tighten.py main on the same files against the C++ at the band guard (a-frac 0.2, a-min 200): W rows and text.

| case | Python (test_rule_w.py) | C++ | tighten.py main vs C++ at guard 0.2 / 200 |
|---|---|---|---|
| A healthy | {(0,1): 2998, (1,0): 2948} PASS | same, PASS | 2 W rows, rows + text SAME |
| B race | {-1862, 2948} PASS | same, PASS | 2 W rows (rc 1), SAME |
| NEG noloop | {3138, 3108} FAIL | {3138, 3108} FAIL | SAME |
| NEG selpin | {2568, 2538} FAIL | {2568, 2538} FAIL | SAME (rc 1) |
| NEG noavoid | {2246, 2196} FAIL | {2246, 2196} FAIL (test hook RULEC_W_TEST=noavoid) | (a code mutation: hook only) |
| C_perm sites | legs read at uj1/A6 (ctl), uya/A6 (z) | same sites | |
| C_bad | "t.umux1.uxa.u's I2 is not its own feedback" | same | |

test_rule_w.py itself at the patched tree: plain RESULT PASS; `--neg noavoid|selpin|noloop` each RESULT FAIL (case B
under the NEGs: -2614 / -2292 / 3138 in the Python; the harness compares case A for the NEGs).

## 6. Check 3: negative controls (`scratch/rw/negrw.sh`, out runs/rw/neg, runs/rw/cxneg)

research's neg1 route (fir s1, rcache) is not on this desktop, so the same edits on one of ours: test_memory_10 s2
round 1 (runs/rw/ref/tm_r1's inputs), research's Python as refrw.sh runs it (sizing on), then cmprw.sh against it.
- **W (neg1, xray_edit.diff's edit):** umux0.uxa.u's own feedback wire O6 -> A4 (I2) +20000 ps at every value of
  soak_xray.sdf (one line changed, as research raised fir's umux0.uxa.u O6 -> A4). Python: W
  `bridge_i.udut.umux0.ack0.vs1` -11785 ps SLOW, -16350 ps FAST, VIOLATION (z_ack falls at ack0 826 + loop 20567,
  rises again 9608); status short 7 (was 5).
  C++ compat: every run matched (76 SLOW, 86 FAST), RESULT SAME with W (608 / 688 W rows equal), verdict.tsv, sizes.vh,
  negative_sized, the merge (83 defines), the dip gate SAME; lines.tsv byte for byte SAME at both corners.
- **neg1s (W sized):** in the same run the W row is sized, the same in both: `BD_SZ_BRIDGE_I_UDUT_UMUX0 6 -> 59 PAD
  6->59 for W bridge_i.udut.umux0.ack0.vs1 (-11785 ps)` SLOW, `6 -> 178 ... (-16350 ps)` FAST (research's neg1s
  padded its link 3 -> 62 / 180 the same way); the row stays below 0 after the pad in both (negative_sized has W at
  both corners).
- **Untimeable mux (U):** umux0.uxa.u's X_ORIG_PORT records of A4 / A1 swapped (I2 <-> I3), so its recorded I2 is not
  on its own output net. Both: `GATE G -1 G W-unmeasured bridge_i.udut.umux0 rule W (...) could not time this mux: not
  measured` at both corners, the gap line "(bd_mux) bridge_i.udut.umux0.uxa.u's I2 is not its own feedback -- not
  audited"; all runs, rows (W 402 / 402), verdict, sizes, negative_sized, merge SAME.
- **W reverted:** npnr-m11's rulec_size (no W) against the patched references: tm_r1 67 / 67 runs differ (all 536 W
  rows "in one run only", RESULT DIFFERS) while verdict / sizes / negative_sized stay SAME (W is positive there); on
  the W edit, verdict.tsv, sizes.vh and negative_sized DIFFER (the W row and its pad missing, "4 sized row(s) below
  slack" vs 3).

## 7. Check 4: the lane at the patched tree (`scratch/rw/lanes_rw.sh`, out runs/rw/tm_m11, runs/rw/tm_rwc, pruned)

test_memory_10 s2 (4 bd_muxes, 8 W rows per run), research's spec, no environment, under scratch/arm.lock, CPUs 6-7:
- **tc/m11** at the patched tree: every round refuses by hash and falls back: "IN-PROCESS ROUND FAILED (not supported:
  SZ_R ...: research/tools/corner_audit.py differs from research c2d4f478bc3 (v34.1b)'s; cells/verify/tighten.py
  differs ...)"; 0 ok, 4 fell back to the patched tree's size_step.sh (the Python round, W in it). Lane 3134 s
  (the step 576-812 s per round, shared CPUs).
- **tc/rwc**: 4 / 4 rounds in-process, 0 fell back (89 s in all; rule stage ~21 s per round), residue lines 0.
- The same rounds: short 5, short 1, short 6, clean 0 (up / down / added / removed equal per round); final sdf
  **dbe85ae6** and fasm **5c5ebe43** in both (= m11's tm_m11c at c2d4f478bc3: W changes nothing on this route);
  cmp_round.py: VERDICT SAME (0 differences); ca/rule*/sizes.vh SAME in all 4 rounds. routed.untrimmed: 0a0b49f6
  (tc/m11) vs ef956c59 (tc/rwc), the JSON's creator line (the binary's version string); not re-checked after the
  prune (the sdf and fasm are equal).
- Both lanes pruned with repo/npnr/tools/prune_lane.sh after the rows were written (859 -> 15 MB, 644 -> 14 MB).
- **The refusal of c2d4f478bc3:** `rulec_round` (npnr-rw) with SZ_R=runs/v341b/res: rc 3, "UNSUPPORTED: SZ_R ... is
  research c2d4f478bc3 (v34.1b), which has no rule W: this build follows 203da2033c2 + v34.1c part 1 (...); a tree
  without W cannot be sized by a W build: npnr-m11 is the build for c2d4f478bc3"; c100d8aad5 (runs/m5c2/res1a) rc 3
  as before; the patched tree rc 0 (runs/rw/refuse.txt).

## 8. Predictions scored (`PREDICT.txt`, written before any check result)

| | p | result |
|---|---|---|
| R1, R2 | (seen) | held |
| P0a builds with no further fix | 85 % | held |
| P0b 0 warnings in touched files | 80 % | held (0; 206 upstream) |
| P0c toolchain.sh 10 / 10, both trees | 85 % | held |
| P0d no RULEC_W_TEST in the nextpnr binaries | 95 % | held |
| P1a cases A / B equal to the Python | 75 % | held |
| P1b case C sites / bad_fb reason | 85 % | held |
| P1c NEG cases FAIL | 80 % | held |
| P2a 12 / 12 RESULT SAME with W | 70 % | held |
| P2b W on all 12, none below 0 | 80 % | held; my per-run guesses were wrong for prime (~6, is 12) and countloop (~32, is 38): I forgot their bdc_muxn |
| P2c only the in-net split list differs | 75 % | held |
| P2d statuses = v341b's | 85 % | held |
| P2e lfsr umux3 6 rows, equal; short 8 | 70 % | held (rounds 1-3) |
| P2f flow round status = compat | 75 % | held (tm_r1, cl_r1; verdict.tsv equal too) |
| P3a neg1 not here; same edit ~ -13 ns, C++ = Python | 65 % | held (-11785 ps SLOW) |
| P3b neg1s pads equal | 55 % | held |
| P3c untimeable mux W-unmeasured in both | 75 % | held (by swapped port records rather than a cut pin) |
| P3d m11 against the patched refs differs | 95 % | held |
| P4a tc/rwc 4 / 4 in-process | 75 % | held |
| P4b Python step = tc/rwc, same route | 70 % | held (the Python step through tc/m11's fallback, not tc/a21) |
| P4c tc/m11 refuses by hash | 90 % | held |
| P4d tc/rw refuses c2d4f478bc3 by name | 90 % | held (rulec_round, the same code) |

22 / 22 held: I was underconfident, mostly on the checks whose code paths m11 had already proven (the rest of the round)
and on research's own test cases.

## 9. What is open

- research's real neg1 / neg1s route (fir s1, rcache) is not on this desktop: the controls used the same edit on
  test_memory_10 s2 r1's umux0.
- routed.untrimmed md5 differs between the two lanes (0a0b49f6 / ef956c59); the sdf and fasm are equal and the
  difference should be the creator line, but the JSONs were pruned before I looked.
- lfsr round 4 was not replayed (the a21 lane's r4 round dir is gone); the band path was compared on two rounds only;
  the flow build's in-process round on tm_r1 / cl_r1 and lfsr r1-3 only.
- The flow round's single residue line (tm_r1) is an A'j sign-off credit, not W; no W comparison landed within 1e-6 ps
  on these routes, so W's tolerant path is exercised only by construction.
- Left for the caller: the patch `repo/npnr/patches/rw/npnr-async-timing.patch` and `scratch/rw/` (untracked); the
  worktrees `runs/rw/npnr` (npnr-rw) and `runs/rw/res` (research 203da2033c2 + the two patches, uncommitted); `tc/rw`,
  `tc/rwc`, `build/rw`, `build/rwc`; runs/rw at 1.3 GB (references, dumps, the pruned lanes; delete when this lands).
