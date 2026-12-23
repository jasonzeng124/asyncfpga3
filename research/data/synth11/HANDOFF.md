# synth11 HANDOFF: open work 11(a), what main posts to npnr

npnr builds the synthesis arms into its stamped binary path (PROGRAM open work 11, owner 19:10). Research owns the sample,
the forms and the judgement (keep/PREDICTION.md). This file is the spec: the arms as exact commands, where they go, what the
varshift probe measured (nextpnr npnr_a21 e5015ac1c00ecc25), two tool FINDINGS that must be fixed before any arm is judged,
and what the probe does NOT show.

## 0. Tools (step 1)
- yosys 0.62 (git sha1 7326bb7d6), `$TC/openxc7/bin/yosys` sha256/16 32e66414282b0264; yosys-abc ("UC Berkeley, ABC 1.01,
  compiled Oct 30 2026") sha256/16 646e5c6d041a8c3b. npnr_a21 uses the image's yosys through symlinks
  ($SHARED/research_tc/npnr_a21/openxc7/bin/yosys -> $TC).
- nextpnr: $SHARED/research_tc/npnr_a21/openxc7/bin/nextpnr-xilinx, sha256/16 e5015ac1c00ecc25. toolchain.sh with
  BD_NPNR_REQUIRE=a21: rc 0, every fingerprint ok (19:40Z).
- THE KERNEL FLOW'S SYNTHESIS IS cells/hw/build_bench.sh lines 340-352 at 8cca605118, not cells/flow.sh (flow.sh:285 is the
  soak harness; cells/hw/build_hw.sh:309 is the mult*/arb designs). suite_one.sh -> auto_size.sh -> lane2.sh -> build_bench.sh.
  build_bench.sh does NOT run plain synth_xilinx. It runs `-run begin:map_luts`, then splices map_luts by hand (without
  xilinx_dffopt, cells/docs/TOOLING.md 4.2), then `-run finalize:`. Dynamatic's build38.sh:63 runs synth_xilinx end to end
  (xilinx_dffopt included).
- Identity: cells/hw/build_bench.sh is not a memo key and is not in rule_code.sh's RULE_PATHS. It IS in v34's flow_code
  (research/data/v34/v34_code.sh V34_FLOW_PATHS: cells/hw/build_bench.sh, cells/flow.sh, cells/gls). Landing synth_arm.patch
  changes v34's flow_code: do not land it under an in-flight refresh, or re-pin (pin_codes.sh) at filing.
  sdf_unescape.patch touches cells/gls/fid: it changes rule_code (RULE_PATHS has cells/gls/fid), flow_code, and the
  cells/gls memo keys.

## 1. The arms (keep/synth_arm.patch: knob BD_SYNTH_ARM in build_bench.sh; unset = the same yosys text, checked below)
Ours, the yosys -p block of cells/hw/build_bench.sh (the lines between the read_verilog lines and write_json):
- base (unchanged):
  ```
  synth_xilinx -family xc7 -flatten $DSPOPT -nosrl -nolutram -nobram -noclkbuf -top $TOP -run begin:map_luts
  opt_expr -mux_undef -noclkinv
  abc -luts 2:2,3,6:5,10,20
  clean
  techmap -map +/xilinx/ff_map.v
  techmap -map +/xilinx/lut_map.v -map +/xilinx/cells_map.v -D LUT_WIDTH=6
  opt_lut_ins -tech xilinx
  synth_xilinx -family xc7 -flatten $DSPOPT -nosrl -nolutram -nobram -noclkbuf -top $TOP -run finalize:
  ```
  The default -luts script is `strash; &get -n; &fraig -x; &put; scorr; dc2; dretime; strash; dch -f; if; mfs2`. ABC's `if`
  is already delay-optimal on its subject graph, but with unit delay per LUT: a LUT7 / LUT8 (MUXF7 / MUXF8) counts as one
  level, and wires cost 0.
- A1 `BD_SYNTH_ARM=abc9`: synth_xilinx -abc9's own map_luts, as yosys 0.62 runs it (read off a full -abc9 run's log):
  ```
  synth_xilinx -family xc7 -flatten $DSPOPT -nosrl -nolutram -nobram -noclkbuf -abc9 -top $TOP -run begin:map_luts
  opt_expr -mux_undef -noclkinv
  read_verilog -icells -lib -specify +/xilinx/abc9_model.v
  abc9 -W 300
  techmap -map +/xilinx/lut_map.v -map +/xilinx/cells_map.v -D LUT_WIDTH=6
  opt_lut_ins -tech xilinx
  synth_xilinx -family xc7 -flatten $DSPOPT -nosrl -nolutram -nobram -noclkbuf -abc9 -top $TOP -run finalize:
  ```
  With -abc9, map_ffs ends with `techmap -map +/xilinx/ff_map.v`, so flip-flops are mapped before ABC. That is the only
  difference in the pass list besides map_luts (diffed on a toy design). abc9's ABC script: `&scorr; &sweep; &dc2;
  &dch -f -r; &if -W 300 -v; &mfs`.
- A2 `BD_SYNTH_ARM=depth`: base with the abc line replaced by
  ```
  abc -luts 2:2,3,6:5,10,20 -script +strash;&get,-n;&fraig,-x;&put;scorr;dc2;dretime;strash;dch,-f;if,-g;strash;dch,-f;if;mfs2
  ```
  This is the default script plus one SOP-balancing pass (`if -g`, Mishchenko et al., ICCAD 2011) and a fresh choice
  network before the final delay-optimal `if`. `mfs2` keeps levels (-L 0 default). `if -g` returns an AIG, which is why
  mfs2 cannot follow it directly ("can only be applied to a logic network", tried). On a toy (a >> s ^ b << 1 + a - b) it gave
  lev 4 against 5, the best of 3 variants (if -g x2 also 4, more nodes; if -x 5).
- Dynamatic (build38.sh:63):
  A1 = research/data/static/patches/build38_abc9.patch (DYN38_ABC9=1: `-abc9` appended).
  A2 = the same splice as ours, with xilinx_dffopt KEPT because Dynamatic's flow keeps it:
  ```
  synth_xilinx -family xc7 -top dynsil_top -flatten -nosrl -nolutram -nobram -noclkbuf -run begin:map_luts
  opt_expr -mux_undef -noclkinv
  abc -luts 2:2,3,6:5,10,20 -script +<A2's script>
  clean
  techmap -map +/xilinx/ff_map.v
  techmap -map +/xilinx/lut_map.v -map +/xilinx/cells_map.v -D LUT_WIDTH=6
  xilinx_dffopt
  opt_lut_ins -tech xilinx
  synth_xilinx -family xc7 -top dynsil_top -flatten -nosrl -nolutram -nobram -noclkbuf -run finalize:
  ```
  Check before use: the same splice with the default script must give a byte-identical JSON to build38's (not run here).
- Checks of the knob: BD_SYNTH_ARM=bogus exits 2 with "is not an arm" (run). Unset gives the same route: a build in the patched worktree, knob unset, seed 1: JSON md5 f704b6cb and SDF md5 a8ff1969,
  byte-identical to the unpatched base build (run).
- Patch applies at origin/claude/research 8cca605118 (git apply --check).

## 2. The varshift probe (step 2)
varshift is the plain fixture (build/frontend/varshift = cloud/fixtures/frontend/varshift, identical), not the shipped x4
form. Build: build_bench.sh BD_SIZES=none (every line at emit.py's estimate, the same in every arm) BD_NO_TIGHTEN=1 BD_DSP=1
BDC_AUTO=1 NEXTPNR_SEED=S, TC=npnr_a21, CPUs 55,119. Unsized throughout: no sizing rule was run. Each build took about
2-3 min wall.

Synthesis (deterministic; the same for every seed):
| | base | A1 abc9 | A2 depth |
|---|---|---|---|
| routed SLICE_LUTX, whole design | 10444 | 8895 (0.85) | 11169 (1.07) |
| kernel LUTs, delay-line LUTs apart (bridge_i.udut.*, minus *.chain.g[k].u: 1826 in every arm) | 4537 | 4255 (0.938) | 4873 (1.074) |
| harness LUTs (rest of the design) | 4081 | 2814 | 4470 |
| fasm LUT sites | 8490 | 6953 | 9215 |
| data LUTs in the 9 fused regions (LUTs on a *_data -> z_data path) | 1057 | 778 (0.74) | 1393 (1.32) |
| MUXF7 / MUXF8 (whole design) | 616 / 119 | 3 / 1 | 671 / 140 |
| keep'd LUTs (delay lines, latches, C-elements): names, types, INIT | 3316 | identical | identical |
| synthesis warnings | 17 | 19 (2 more "network is combinational") | 17 |

Mapped depth per keep_hierarchy region, before routing (keep/region_depth.py: longest *_data -> z_data path, LUT levels,
then MUXF7/F8 and CARRY4 on that path):
| region | base | A1 abc9 | A2 depth |
|---|---|---|---|
| uxori7 (the variable shifter + xors) | 5 LUT + 10 MUXF | 10 LUT + 0 MUXF | 6 LUT + 9 MUXF |
| uxori11 | 3 + 4 MUXF | 6 + 0 | 3 + 4 |
| ucmpi2 | 4 + 2 MUXF + 7 CARRY4 | 5 + 0 + 2 CARRY4 | 4 + 0 + 8 CARRY4 |
| ucmpi1 | 3 + 1 MUXF + 8 CARRY4 | 3 + 0 + 8 | 3 + 1 + 8 |
| ucmpi0 / uandi0 / ucmpi3 / ushli0 / uaddi4 | 2 / 1 / 1 / 1 (10 CARRY4) / 0 (8 CARRY4) | same | same |
Unit LUT depth does not rank these arms. abc9 doubles uxori7's LUT levels (no MUXF7/F8) and is as fast there over 4 seeds
(below): base's "one-level" LUT8s are LUT + MUXF7 + MUXF8 plus the routing into them, which abc9's delay model prices.

Routed data peak per region at SLOW_MAX, SEED 1 ONLY (4 seeds below) (prjxray SLOW_MAX on every arc: xray_delay.py -> corner_sdf.py --band 1 -> tighten.py
rule A "peak" = latest data arrival of the region's cell; the lines the sizing rule would set follow these). Seed 1, tools
with keep/sdf_unescape.patch applied (needed for A1, see 3.1):
| region | base s1 | A1 s1 | A1/base | A2 s1 | A2/base |
|---|---|---|---|---|---|
| uxori7 | 13958 | 11952 | 0.856 | 14372 | 1.030 |
| ucmpi1 | 10134 | 8364 | 0.825 | 9686 | 0.956 |
| ucmpi2 | 7994 | 6670 | 0.834 | 7589 | 0.949 |
| uxori11 | 7641 | 8044 | 1.053 | 10678 | 1.397 |
| ushli0 | 7340 | 5995 | 0.817 | 6039 | 0.823 |
| umux11 | 6976 | 7944 | 1.139 | 7726 | 1.108 |
| ucmpi0 | 6807 | 6230 | 0.915 | 7081 | 1.040 |
| uandi0 | 5460 | 4888 | 0.895 | 5520 | 1.011 |
| uaddi4 | 4134 | 4048 | 0.979 | 4940 | 1.195 |
Seeds 1-4, all three arms (tools patched; mean [min-max] ps). SEED 1 ALONE MISLED on the main region:
| region | base | A1 abc9 | A2 depth | A1/base | A2/base |
|---|---|---|---|---|---|
| uxori7 (shifter) | 13008 [12141-13958] | 13039 [11952-14135] | 14602 [14219-15096] | 1.002 (overlap: no effect) | 1.123 (no overlap) |
| ucmpi1 | 9560 [8864-10134] | 8024 [7353-8621] | 9736 [9452-10327] | 0.839 (no overlap) | 1.018 |
| ucmpi2 | 8220 [7659-8773] | 7086 [6670-7412] | 7859 [7589-8307] | 0.862 (no overlap) | 0.956 |
| uxori11 | 7906 [7579-8299] | 7986 [7484-8643] | 9828 [9246-10678] | 1.010 | 1.243 (no overlap) |
| ushli0 | 6665 [5981-7340] | 6174 [5995-6318] | 6033 [5784-6320] | 0.926 | 0.905 |
| umux11 | 7865 [6976-9311] | 8426 [7944-8854] | 7802 [7552-8110] | 1.071 | 0.992 |
| ucmpi0 | 6733 [6424-6867] | 6122 [5302-6499] | 7120 [7057-7198] | 0.909 | 1.057 |
| uandi0 | 5076 [4579-5560] | 4472 [3820-4888] | 5376 [5082-5812] | 0.881 | 1.059 |
| uaddi4 | 4166 [3941-4493] | 3944 [3559-4236] | 4823 [4582-4965] | 0.947 | 1.158 |
| ucmpi3 | 665 [432-844] | 660 [474-771] | 839 [577-1040] | 0.992 | 1.262 |
| sum of the 10 peaks per route | 69864 [68451-71019] | 65933 [63344-68656] | 74017 [72383-75609] | 0.944 | 1.059 |
Geomean of the 10 region ratios: A1 0.941, A2 1.072. SDF md5s per route: probe_results.txt.
After 3 seeds umux11 looked 1.15x slower with A1; base seed 4 (9311) brought it to 1.07x with overlapping ranges.

Bitstream and GLS path, every arm, seed 1. The path works end to end on all three; the only break is in the judge's
tools (section 3):
- build_bench.sh PASS. fclk0 (the harness) closes at 95.66 (base), 100.63 (A1), 97.04 (A2) MHz against the 83 MHz target.
- fasm_audit.py PASS; ffmux_scan clean; fasm_equiv on the bits-decoded netlist: EQUIVALENT ("only the benign kinds").
- bench_gate.sh at SLOW_MAX (GATE_ANNOTATE=1) with expected values from the C (oracle.sh; 10 vectors, 9 distinct answers):
  PASS 10/10 on all three. Annotation gate: base ANNOTATE_DONE, 0 refused; A2 ANNOTATE_DONE, 0 refused; A1 ANNOTATE_DONE but
  "GENANNOT REFUSED ... 592 refused (no-arc 592)", 51 SDF WARNING lines (FINDING 3.1). With sdf_unescape.patch: 0 refused,
  0 warnings.
- Kernel window (unsized lines, so it measures nothing about mapping): base kwin_call_sum 38599297 ps; A2 38691419 (1.002);
  A1: kwin_status=no-monitor (FINDING 3.2); with a diagnostic start net, 38326326 (0.993).

## 3. FINDINGS for npnr (fix in the tool; never steer the arm around them)
### 3.1 SDF names with an escaped backslash lose their delays (cells/gls/fid/xray_delay.py:984, fasm2net.py:1568)
- Both tools un-escape SDF names with `s.replace("\\", "")`, which deletes every backslash. nextpnr writes a literal backslash
  in a cell name as `\\` (e.g. `bridge_i.udut.uxori7.\$abc\$107482\$lut\\z_data\[9\]`, abc9's `$abc$N$lut\<net>` naming;
  yosys's `$flatten\...` names). The un-escaped name no longer matches the routed JSON, and the cell's arcs are lost:
  - xray_delay.py leaves the cell's IOPATHs and the INTERCONNECTs INTO it at nextpnr's single nominal value, not prjxray's
    FAST_MIN:SLOW_MIN:SLOW_MAX. Example: an arc into uxori7's z_data[9] LUT is 438:438:438 instead of 389:865:1054, so SLOW_MAX
    is understated by 616 ps on that one arc.
  - fasm2net.py's re-keyed SDF (the full stack's fasm.sdf) has NO CELL entry for those LUTs, and their inter-slice input arcs
    are written as 0 ps.
- Measured (keep/bscheck.py, counted on fasm.sdf; the check prints the failures, so it can fail):
  A1: 709 LUT sites with no IOPATH and 1932 of 1948 inter-slice input arcs at 0 ps, 66 of those LUTs in the KERNEL (umux11
  35, uxori7 17, uxori11 12, ucontrol_merge6 2). Base and A2: 40 LUT sites plus 12 CARRY4, all in the bench harness
  (`$flatten\bridge_i.$lt$` / `$ge$`: gen_bench's `lat_ctr < lat_min` and `prep_ctr >= run_gap`). With the patch: 0 and 0 on
  all arms, and the annotation gate goes from 592 refused to 0.
- The shipped flow: a census of the routed-file cache (40 kernels, one route each, $SHARED/rcache, a18; keep/bs_census.py)
  finds NO kernel cell with a backslash name. Every route has the same 80 LUT halves + 12 CARRY4 in the harness. So today's
  kernel numbers are unaffected. The harness's two statistic comparators are timed at nominal or 0 in bench_sta and the GLS
  (on varshift base the bench period stays 14000 ps with the fix, and kwin is identical).
- Any synthesis change that names kernel cells with a backslash (abc9 does) makes the judge optimistic on exactly the
  regions it changes: UNSAFE, because a line sized on that SDF would be too short. The fix is
  `re.sub(r"\\(.)", r"\1", s)`. It differs from today's only on `\\`.
- The same `replace("\\", "")` appears in 25 more files (gen.py, match.py, tighten.py, arb_fork.py, corner_sdf.py,
  ce_return.py, delay_budget.py, rloc_dist.py, adv_sdf.py, ...: `grep -rn 'replace("\\\\", "")'`). It is harmless only where a
  tool compares SDF names with SDF names. tighten.py on both routes gave identical rule A output with and without the fix.
  Every tool that looks an SDF name up in the routed JSON needs the fix. npnr should audit each one, or fix them all at once.
  keep/sdf_unescape.patch fixes the two proven ones.
### 3.2 The kernel-window monitor cannot find its start net on an abc9 netlist (cells/gls/ps/gen_kwin_mon.py:36)
- It finds the request flop through yosys's `$0\req_core` D-net name (in base: `$abc$24762$flatten\bridge_i.$0\req_core[0:0]`,
  an `abc` output named after the original). abc9 names its outputs `$abc$N$lut...` / `$aiger...`, so the netlist has no
  such net. The monitor exits 2 ("no start (the req_core flop's Q) net"), and kwin_call_sum = NA on every A1 route: no
  kernel-only time.
- The flop itself is the same in every arm: synth JSON's `bridge_i.req_core` is the Q of `$auto$ff.cc:337:slice$9193`. It
  sits at SLICE_X12Y17/AFF (base) and SLICE_X4Y31/BFF (A1). The decoded SLICE_FFX at that BEL has Q = n1462 on base, which is
  exactly the net the current monitor picks there. A diagnostic start-by-BEL (not delivered) gave A1's window: kwin_status=ok.
- Fix (npnr / research's choice): find the flop by a name every mapping keeps, either the synth JSON's `bridge_i.req_core`
  driver -> its routed NEXTPNR_BEL -> the decoded SLICE_FFX's Q (needs the synth JSON, or the BEL, passed to the GLS), or a
  (* keep *) name on req_core in gen_bench.py. The second changes every harness, so it is a flow change for both arms.
### 3.3 Not found
No bitstream bug: fasm_audit PASS, fasm_equiv EQUIVALENT and ffmux clean on all three arms. The keep'd cells come through
abc9 unchanged (3316 / 3316, same INIT; keep/keepcmp.py fails on a one-INIT change, checked). abc9 runs with -flatten,
-nosrl -nolutram -nobram -noclkbuf, and bdc's keep_hierarchy regions (all 9 fused modules kept). It was NOT tried on a DSP48 or
RAMB18 kernel (varshift has neither): abc9 treats both as boxes. That is the start-test's job (P3).

## 4. What main posts to npnr (suggested text)
"synth11 (open work 11(a)) hands over the synthesis A/B spec: $SHARED/helpers/synth11/keep/{HANDOFF.md, PREDICTION.md,
synth_arm.patch, sdf_unescape.patch}. Arms: A1 synth_xilinx -abc9 (abc9 -W 300 in build_bench.sh's spliced map_luts), A2 the
default ABC LUT script + `if -g` (exact commands in HANDOFF 1, knob BD_SYNTH_ARM); Dynamatic A1 = build38_abc9.patch. Two
judge bugs block A1 and must be fixed in the tools first: (1) xray_delay.py / fasm2net.py un-escape `\\` wrongly, so every
cell named with a backslash (abc9 names 709 LUTs that way on varshift, 66 in the kernel) keeps nextpnr's nominal delays or
0 ps. Patch attached (2 files; 25 more files carry the same idiom: audit). (2) gen_kwin_mon.py finds the kernel start by
yosys's `$0\req_core` net name, which abc9 drops, so no kwin. Sample, forms, seeds and the decision rule are in PREDICTION.md
(16 kernels by kind, seeds 1-4, 64 tasks per arm). The probe (varshift plain, unsized, npnr_a21 e5015ac1c00ecc25,
seeds 1-4 per arm): A1 kernel LUTs 0.938x; SLOW_MAX region data peaks 0.941x geomean (sum 0.944x): compares
0.84-0.86x, the shifter region unchanged (1.002x); A2 LUTs 1.074x and slower (1.072x, the shifter 1.12x). Bitstream path clean on all arms."

## 5. What this does NOT show
- No sized route and no static kernel-only time: lines were at emit.py's estimate, the same in every arm. Region peaks are what
  the rule would size from, not the cycle. With the shifter region unchanged (1.002x), whether A1's 0.84-0.86x compares move
  varshift's cycle at all depends on which regions sit on its critical cycle under the v34 rule. That needs the farm A/B.
- Only the plain varshift form (the table ships x4); 4 seeds per arm for the region peaks, but the GLS / bitstream checks
  were run on seed 1 only. Placement scatter on these peaks is 0.4-2.3 ns per region across 4 seeds (uxori7: 1.8 ns base, 2.2 ns A1), which is as
  large as most arm differences. Seed 1 alone showed uxori7 at 0.856x; 4 seeds show 1.002x.
- No DSP / RAM / control-heavy kernel (re-scoped to varshift only). abc9 on DSP48E1 / RAMB18 boxes is untested.
- No Dynamatic-side route was run here.
- The `if -g` arm is one depth-first script. A better one may exist (e.g. a K=6-only library so wide LUTs stop looking free,
  or abc9 with its own &if options); that is 11(b).
