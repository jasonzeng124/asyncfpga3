# s11t: synth11 HANDOFF section 3 -- the two judge bugs that block A1, fixed in the tools (2026-12-24)

A helper run from 19:56 UTC (stop by 03:00 UTC 12-25). Predictions: `PREDICT.txt`, written at about 20:12 UTC after reading
HANDOFF.md and the grep, before any site's context was read, any build or any check (scored in section 7). Bulk:
`runs/s11t/` (not backed up). Scripts here.

STATUS: **done; every check ran; nothing of mine is running.** 3.1: research's two proven sites were already fixed at the
pin (v34.1b); the audit found 18 more files that look an SDF name up outside the SDF (fixed, one line each) and 7 that
are harmless (left). The C++ (m13) keeps the `\\` names' delays: its in-process xray SDF equals the fixed
xray_delay.py byte for byte on research's own A1 / base / A2 routes, and bscheck gives 0 lost LUT sites (old tools:
709, research's number). tighten.py's rule W could not audit an abc9 mux without the fix (A1 umux11). 3.2: the monitor
now finds its start by the req_core flop; kwin_status=ok on all three arms, base's start net and kwin unchanged
(n1462, 38599297), negative controls exit loudly. 8 of 9 predictions held.

## 1. Where it stands at research's pin (ea5c9fd7c4c, v34.1c)

- v34.1b (c2d4f478bc3) landed research's `sdf_unescape` part: `cells/gls/fid/xray_delay.py:1011` and
  `cells/gls/fid/fasm2net.py:1576` already use `re.sub(r"\\(.)", r"\1", s)`. **Those two (the proven ones, HANDOFF 3.1)
  are fixed at the pin.** Nothing else moved: `grep -rn 'replace("\\\\", "")'` (and a PCRE grep for every spelling:
  single quotes, no spaces, lambdas, whole-text strips) still finds the drop-every-backslash idiom at **45 lines in 39
  files** outside .md / .patch files (scratch/s11t/sites_ea5c.txt is the plain grep).
- Already correct elsewhere (`re.sub` or a tokenizer that keeps escapes): cells/verify/zero_arcs.py:36,
  research/tools/dynsil/replay.py:12, research/tools/dynsil/sta_vs_seen.py:18, research/tools/suite/dyn_sta.py.
- Aside (not a backslash bug): `research/tools/static/hold_fast.py:60` imports `unescape` from `research/tools/suite/
  dyn_sta.py`, which defines none: `ImportError` at ea5c9fd7c4c (run: `hold_fast.py --help`). It is not in RULE_PATHS
  or the v34 flow paths; research's dynsta requests name it.

## 2. The audit: every site

Rule: a site **needs the fix (X)** if the unescaped SDF name is looked up in, or compared with, a name from anywhere
but the same SDF: the routed JSON (cell names, NEXTPNR_BEL, driver of a net), the synth JSON, the netlist, names.map,
or xray_delay.py's arcs.tsv (whose names keep the backslash since v34.1b). It is **harmless (S)** if it only compares SDF
names with SDF names (both sides go through the same unescape), or only regex-matches them for a region / prefix.
"lib" = the JSON-side names it looks up are library instances (bd_arbiter's `.ustate$LUT6`, bd_mux's `.uj0`, ...),
which no LUT mapping renames, so today's routes never hit it -- still a cross-lookup, fixed because the fix cannot
change a name without `\\`. The fix everywhere is research's `re.sub(r"\\(.)", r"\1", s)`; it differs from the old
idiom only on `\\`.

In the columns: **rule** = in research/tools/static/rule_code.sh's RULE_PATHS; **flow** = in v34's flow_code
(research/data/v34/v34_code.sh V34_FLOW_PATHS); **C++** = hashed by m13's REV / REV34 (xilinx/rulec/rulec_round.cc) and
its twin in the C++ round.

### 2.1 The flow and research's tools (cells/, research/tools/, hw-docs/)

| site (ea5c9fd7c4c) | rule | flow | C++ | the unescaped SDF name is matched against | class | fixed |
|---|---|---|---|---|---|---|
| cells/gls/fid/xray_delay.py:1011 | y | y | REV (xray_delay.py) / twin xray_rc_core.cc `unesc` | routed JSON cells | X | already (v34.1b) |
| cells/gls/fid/fasm2net.py:1576 | y | y | no (the round does not run it) | routed JSON cells -> BELs | X | already (v34.1b) |
| cells/verify/tighten.py:336 | y | - | REV, REV34 / twin rulec_graph.cc `unescape` | the graph is SDF names, but select_consumers / muxn_decode_sites / mux_ack_sites name pins from the routed JSON: a bdc_muxn's decode LUT is yosys-mapped (`$abc$N$lut\uj0.b` under abc9) | X (**measured on A1**: section 4.3) | yes |
| research/tools/corner_sdf.py:46 | y | - | REV, REV34 / twin rulec_round.cc `unesc` | `ib`: routed JSON cell names / BELs from --inst-rx, --inst-file, chain bands | X (a listed backslash cell exits "not in the SDF"; its INTERCONNECTs took the default band) | yes |
| cells/verify/arb_fork.py:49 | y | - | REV, REV34 / twin rulec_arb.cc `unesc` | A0's driver from the routed JSON -> `ic[(src, ...)]` | X (a backslash driver: KeyError, "NOT RESOLVED -- a gap", exit 2) | yes |
| research/tools/ce_return.py:82 | y | - | no | `io[cn]` / `ic[pin]` for routed-JSON C-elements (self-feedback LUTs, found by structure) | X | yes |
| cells/verify/rloc_dist.py:39 | y | - | no | `dst in selpins`: routed-JSON select pins | X lib | yes |
| cells/gls/fid/arb_holdreach.py:12 | y | y | no | routed-JSON arbiter cells -> SDF wire / arc dicts | X lib | yes |
| cells/gls/fid/arb_roundtrip.py:49 | y | y | no | the same | X lib | yes |
| cells/gls/fid/acceptance.py:156 | y | y | no | SDF graph walked from ring prefixes (inventory.json items); the JSON it reads is inventory.json | S | no |
| cells/gls/fid/ring_predict.py:25 | y | y | no | SDF graph + a ring prefix from argv | S | no |
| cells/gls/gen.py:547 | - | y | no | `iopaths[cname]` / `ic` for routed-JSON cells (DSP / RAM groups, the baked T-parameters, the fid self-loops) | X (json mode: a backslash cell keeps prims.v's nominal arcs; bit mode, bench_gate's, names cells by BEL: no effect) | yes |
| cells/gls/match.py:5 | - | y | no | SDF instances vs routed-JSON cells (a diagnostic that prints matched / SDF-only / JSON-only) | X | yes |
| cells/hw/ctl_latch_reach.py:15 | - | - | no | `norm(dst)` in `grouped`, routed-JSON cell names | X | yes |
| cells/hw/delay_budget.py:32, 38, 47 | - | - | no | regex `udut\.(\w+)\.` on SDF names only | S | no |
| cells/hw/carry_ring/carry_predict.py:57 | - | - | no | SDF graph + prefix | S | no |
| cells/hw/toggle_ring/toggle_predict.py:67 | - | - | no | SDF graph + prefix | S | no |
| hw-docs/ref/xc7/timing_signoff.py:193 | - | - | no | whole-text strip before tokenizing; names then matched with the sidecar's elements | X (legacy reference flow) | yes |
| research/tools/adv_sdf.py:29 | - | - | no | `("IC", src, dst) in arcs`: xray_delay.py's arcs.tsv, whose names keep `\` since v34.1b | X (v34.1b made it a mismatch) | yes |
| research/tools/draw_sdf.py:36 | - | - | no (corner_audit's opt-in draw input, not itself in RULE_PATHS) | `cells.get(cell)` for the wire factor, the region factor by site | X (a backslash cell's arcs fall back to one draw each) | yes |
| research/tools/dynsil/test_fasm2net_constlut.sh:49 | - | - | no | `bel.get(sc)` from the routed JSON (a test of fasm2net) | X | yes |
| research/tools/scatter_ruleA/check_equal.py:31 | - | - | no | `bel.get(dc)` from the routed JSON | X | yes |
| research/tools/scatter_ruleA/scale_sdf.py:133 | - | - | no | `bel.get(dc)` from the routed JSON | X | yes |
| research/tools/twophase/sta.py:66 | - | - | no | routed-JSON cells by SDF chain names | X | yes |
| research/tools/twophase/sta2.py:79 | - | - | no | the same | X | yes |
| research/tools/fifteen/sdf_inject.py:22 | - | - | no | the caller's regexes on SDF names only | S | no |
| research/tools/runt_predict.py:26 | - | - | no | SDF graph + prefix | S | no |
| research/tools/dyn38/memmap38.py:28 `cn.lstrip("\\")` | - | - | no | a routed-JSON name's leading backslash, not an SDF unescape | n/a | no |

18 files fixed (sdf_unescape_all.patch). The 7 S files are left as they are: their keys never leave the SDF, and two
of them (cells/gls/fid/acceptance.py, ring_predict.py) are in RULE_PATHS, so touching them would move the rule code for
nothing.

### 2.2 research/data/** (records of past runs)

None of these is run by the flow: no script under cells/, bdc/, research/tools/ or research/data/v34/ names any of them
but `research/tools/static/test_rejudge_neg.sh`, which runs stretch_do.py (S: regexes only). They are the record of runs
already made, so they are listed, classed by what they read, and NOT changed:

| file | lines | class |
|---|---|---|
| research/data/divack3/scripts/sdf_scale_line.py | 14, 19 | S (regex) |
| research/data/dynbuf/dynbuf4/scripts/lost_arcs.py | 27 | X (routed JSON, BELs) |
| research/data/signoff/icap/tests/stretch_do.py | 14 | S (regex; run by test_rejudge_neg.sh) |
| research/data/signoff/ixrow/tools/sdf_add.py | 17 | S (regex) |
| research/data/signoff/ixrow/tools/sdf_scale.py | 13 | S (regex) |
| research/data/signoff/sosize/sofast/scripts/cap_static.py, cap_static2.py | 19, 15 | X (routed JSON) |
| research/data/signoff/sosize/sofast/scripts/uco_static.py | 16 | S |
| research/data/signoff/sosize/sofast/v2/scripts/cap_static3.py, datacheck.py | 16, 11 | X (routed JSON) |
| research/data/signoff/sosize/sofast/v2/scripts/scale.py, vcheck.py | 32, 38 / 14, 18 | S (regex) |
| research/data/signoff/v34p1/racehole/census/disc_census_v2.py, lutram_census.py | 14 / 8, 11 | S |
| research/data/dynbuf/dynbuf4/patches/*.patch, research/data/corner/data/dyn_namefix/unesc.diff, the synth11 / land341b patches | -- | patch text, not code |

(Classed by inputs -- whether the script reads a routed JSON -- not line by line.)

## 3. The fixes (patches against research's tree; each checked with `git apply --check` on ea5c9fd7c4c)

| file | md5 | what | rule_code (ea5c: f21ecea3e632) | v34 flow_code (ea5c: c8694ee0c33b) | C++ REV / REV34 |
|---|---|---|---|---|---|
| `scratch/s11t/sdf_unescape_all.patch` | b97ee4f4bf19bd67f4261901561119e5 | the 18 X files of 2.1, one line each: `re.sub(r"\\(.)", r"\1", s)` | **moves** -> a95eb1adeb50 | **moves** -> 494891b7c14e | **moves**: tighten.py, corner_sdf.py, arb_fork.py are hashed |
| `scratch/s11t/kwin_start.patch` | 6d94778d5c93914956205f2c71e0975e | cells/gls/ps/gen_kwin_mon.py: the start net by the flop (section 5) | unchanged (cells/gls/ps is not in RULE_PATHS) | **moves** -> 80408e0b889a | unchanged |
| both | | | a95eb1adeb50 | c2bb0da375dc | as the first |

(Codes measured with research/tools/static/rule_code.sh and v34_code.sh's v34_flow_code on ea5c9fd7c4c with the patch
applied, then reversed; ea5c9fd7c4c's own codes equal the pins 7c175acc381 set, f21ecea3e632 / c8694ee0c33b.)

**The same patch in four parts by landing cost** (`scratch/s11t/parts/`, each applies alone on ea5c9fd7c4c, together = the
whole patch):

| part | files | rule_code | flow_code | C++ |
|---|---|---|---|---|
| 1_rule_hashed.patch | cells/verify/tighten.py, research/tools/corner_sdf.py, cells/verify/arb_fork.py | -> 7b80ac4332b1 | unchanged | m13 refuses the tree (REV hash) until re-pointed |
| 2_rule.patch | research/tools/ce_return.py, cells/verify/rloc_dist.py, cells/gls/fid/arb_holdreach.py, arb_roundtrip.py | -> e74c34c2f1e4 | -> 72c0bd9be91b | not hashed |
| 3_flow.patch | cells/gls/gen.py, cells/gls/match.py | unchanged | -> 9a82f71a73cf | not hashed |
| 4_free.patch | research/tools/adv_sdf.py, draw_sdf.py, scatter_ruleA/{check_equal,scale_sdf}.py, twophase/{sta,sta2}.py, dynsil/test_fasm2net_constlut.sh, cells/hw/ctl_latch_reach.py, hw-docs/ref/xc7/timing_signoff.py | unchanged | unchanged | not hashed |

Part 4 can land at any time; part 3 and kwin_start.patch move only the flow code (and the cells/gls tree id: the vck /
stk memo keys of suite_one.sh / auto_size.sh, which hash `HEAD:cells/gls`); parts 1 and 2 move the rule code (and the rck
memo key, which hashes `HEAD:cells/verify`), so they wait for a re-pin, and part 1 also for an npnr build re-pointed at
the patched tree (section 6). Nothing here lands under an in-flight v34 refresh.

**When research can land them (my reading of HANDOFF 0 / v34_code.sh):** kwin_start.patch and part 3 at the next re-pin of
the flow code (pin_codes.sh at filing); parts 1-2 at the next rule-code landing, with m14.

## 4. Checks, 3.1 (SDF names with an escaped backslash)

Routes: varshift plain (cloud/fixtures/frontend/varshift), seed 1, built in `runs/s11t/arm` = ea5c9fd7c4c + research's
synth_arm.patch, `BD_SIZES=none BD_NO_TIGHTEN=1 BD_DSP=1 BDC_AUTO=1` (research's build_arm.sh), TC = **tc/m13t**
(m13 6eaaa187, compat + test hooks, nextpnr sha256 1cdcbe253ba0a90a, toolchain.sh ok) with `NEXTPNR_XRAY_SDF` set: the
C++'s own prjxray SDF of the route, written in process. `scratch/s11t/build_arms.sh`, CPUs 4-5, nice 10.

| arm | build | nextpnr SDF md5 | = research's npnr_a21 route (probe_results.txt)? | backslash-named cells (LUT / CARRY4), kernel cells |
|---|---|---|---|---|
| A1 abc9 | rc 0, 175 s | a244ebe1 | **yes**, byte for byte | 721 (709 / 12), 68 kernel: umux11 35, uxori7 17, uxori11 12, ucontrol_merge6 2, uandi0 1, ucmpi1 1 |
| base | rc 0, 213 s | a8ff1969 | **yes** | 92 (80 / 12), 0 kernel (gen_bench's `$flatten\bridge_i.$lt$` / `$ge$` comparators) |
| A2 depth | rc 0, 221 s | 24412846 | **yes** | 92 (80 / 12), 0 kernel |

So every number below is on research's own three routes.

### 4.1 The C++ (m13 6eaaa187): KEEPS the `\\` names' delays

How it un-escapes and looks cells up (xilinx/xray_rc_core.cc, xray_rc.cc):
- The in-process xray (`xray_rc_listing`: the sizer's round and the NEXTPNR_XRAY_SDF hook) takes plain names straight
  from the design; an arc line with a name that is not plain (any backslash) goes as text through `run()`'s parser,
  which un-escapes with `Pass::un()` = `unesc()` when `Options::v341b` (the default, the sizer's), the port of
  research's `re.sub(r"\\(.)", r"\1", s)` made in npnr-v341b (9fdf5f0c), then `DesignView::findCell()` on the routed
  design's own names (literal backslash). `unescDrop()` (the old idiom) is used only with `v341b = false`, i.e.
  `hold_fix.cc:722` (Dynamatic's hold fix models research's pre-v34.1b dynsta check), which also sets `name_fallback`
  (`unescSdf()`, "every cell found"), so its cell lookups do not fail either.
- The C++ twins of the three hashed Python sites still drop every backslash: `rulec_graph.cc:78 unescape` (tighten.py),
  `rulec_round.cc:849 unesc` (corner_sdf.py), `rulec_arb.cc:51 unesc` (arb_fork.py). They equal research's Python at the
  pin (which also drops), so m13 is right for ea5c9fd7c4c; they must move with part 1 (section 6).

Measured (`scratch/s11t/chk_xray.sh`, out/chk_xray_*.txt):

| | A1 abc9 | base | A2 depth |
|---|---|---|---|
| C++ hook SDF vs fixed xray_delay.py (ea5c9fd7c4c) | **byte-equal** (178544f2), arcs.tsv byte-equal | byte-equal (891aa47b), arcs equal | byte-equal (ba587628), arcs equal |
| xray_delay.py with the old unescape (NEG CTL) vs fixed | DIFFER: 4804 lines; arcs IC nocell 2267, IOPATH 35354 of 37789 at prjxray | DIFFER: 560 lines; nocell 344 | DIFFER: 560 lines; nocell 344 |
| m13's standalone xray_rc_cli, `--model v341b` | = fixed Python byte for byte | | |
| xray_rc_cli `--model before-v341b` (the C++'s old idiom: NEG CTL of the C++ side) | nocell 2267, IOPATH 35354 = the old Python's counts; SDF = the old Python's but for the CARRY4 DI lines (that model also drops carrydi): 0 other lines | | |

research's example arc (HANDOFF 3.1), into `bridge_i.udut.uxori7.$abc$107482$lut\z_data[9]`/A1: old unescape 438:438:438,
fixed Python **389:865:1054**, C++ hook **389:865:1054**; its IOPATH A6->O6 124:124:124 (old) vs 45:100:124 (fixed, C++).

**bscheck.py** (research's keep/bscheck.py, unchanged, on fasm2net's re-keyed SDF of each tag; `new` = fixed
xray_delay.py + fixed fasm2net (ea5c9fd7c4c), `m13t` = the C++ hook's SDF + fixed fasm2net, `old` = both tools with
the old unescape (only that line reverted, runs/s11t/old)):

| arm / tag | backslash 6LUT BELs | with no CELL entry | inter-slice LUT input arcs | of them 0 ps |
|---|---|---|---|---|
| A1 new | 709 | **0** | 1948 | **0** |
| A1 m13t (C++) | 709 | **0** | 1948 | **0** |
| A1 old (NEG CTL) | 709 | **709** | 1948 | **1932** |
| base new / m13t / old | 40 | 0 / 0 / **40** | 80 | 0 / 0 / **80** |
| A2 new / m13t / old | 40 | 0 / 0 / **40** | 80 | 0 / 0 / **80** |

Plain-named BELs: 0 with no CELL entry and 0 at 0 ps in every tag. The negative control gives research's numbers exactly
(709; 1932 of 1948). The two fasm.sdf of `new` and `m13t` differ only in their PROGRAM line (the input file's name).

### 4.2 The full GLS on the patched tree (both patches + synth_arm.patch; `scratch/s11t/gls_arms.sh`)

research's bench_gate.sh at SLOW_MAX with GATE_ANNOTATE=1, expected values from oracle.sh (= kernels/varshift/vec.exp):

| arm | verdict | annotation gate | bench period | kwin_status | kwin_call_sum_ps | research's (probe_results.txt) |
|---|---|---|---|---|---|---|
| A1 abc9 | PASS 10/10, EQUIVALENT | DONE, **0 refused**, 0 SDF warnings | 14000 | **ok** | **38326326** | 592 refused / no-monitor with image tools; 38326326 with its diagnostic start-by-BEL |
| base | PASS 10/10, EQUIVALENT | DONE, 0 refused | 14000 | ok | **38599297** | 38599297 |
| A2 depth | PASS 10/10, EQUIVALENT | DONE, 0 refused | 15000 | ok | **38691419** | 38691419 |

### 4.3 The rule tools, old unescape against fixed, on each route (`scratch/s11t/rules_ab.sh`)

research's slow_peaks2.sh chain on the fixed xray SDF: corner_sdf.py --band 1, then tighten.py, from runs/s11t/res
(ea5c9fd7c4c) and from runs/s11t/arm (patched):
- corner_sdf.py's SDF: byte-equal on all three routes (no listed instances in this call).
- tighten.py: base and A2 **byte-equal** (965 lines). **A1 differs** (out/tighten_abc9_old_vs_fixed.diff): five "latest
  peer" names (cosmetic: `$lutz_data` -> `$lut\z_data`), and **rule W's mux-ack audit of umux11** (a 3-input bdc_muxn):
  with the old unescape "no path from z_ack's driver ... to leg 0's ctl_req pin
  bridge_i.udut.umux11.$abc$107500$lut\uj0.b/A6 -- not audited" (muxn_decode_sites names the decode LUT by its routed
  JSON name; the graph holds it as `$lutuj0.b`), counted as one boundary not met (24); fixed: 6 rows audited, all ok
  (margins 17713-18017 ps), 28 pairs audited instead of 22, 23 boundaries not met. **Rule A is unchanged** (as research
  measured). Today's flow failed closed here (a gap, not a pass), but the fix is needed for tighten.py to audit an abc9
  mux at all.

### 4.4 gen.py in json mode (`scratch/s11t/json_mode.sh`, A1)

build_ps.sh without "bit" (the netlist from the routed JSON; PS_NO_RUN=1) on A1 with the fixed xray SDF:
- ea5c9fd7c4c's gen.py: **crashes**, `KeyError: '$flattenbridge_i.$ge$build/gen/varshift_bench_gen.v:584$1361...carry4'`
  (net_of_pin looks the dropped name up in the routed JSON). The harness's `$flatten\` CARRY4s are on every bench route,
  so json-mode GLS of any bench route fails this way today (it fails loudly).
- patched gen.py: runs; every routed LUT / CARRY4 has its baked timing parameters: SLICE_LUTX 8186 plain + **709
  backslash**, CARRY4 101 + **12**, 0 without.
(bench_gate uses bit mode, where cells are named by BEL: no backslash, no effect there.)

## 5. Checks, 3.2 (the kernel-window monitor's start net)

The fix (kwin_start.patch), as research preferred: the synth JSON's driver of `bridge_i.req_core` (yosys' own flop,
`$auto$ff.cc:337:slice$9193`, an FDCE, in every arm), that cell's NEXTPNR_BEL in the routed JSON, then the netlist's
SLICE_FFX of that BEL (bit mode: names.map names cells by BEL) or of that cell name (json mode); its `.Q`. The HW dir is
read from the work dir's provenance.txt ("routed.json md5 ... <- HWDIR/DESIGN_routed.json", build_ps.sh's line; env
KWIN_ROUTED_JSON overrides), the synth JSON is HWDIR/DESIGN.json (build_bench.sh writes both). The old `$0\req_core`
D-net search still runs: where both find a net they must be the same, else exit; with no synth JSON the D net alone, as
before. gen_bench.py and the monitor's text (kwin_mon.v's template, which research/data/speed/gen/ext.py pins by hash,
KW_SKELETON) are unchanged. Exit status on every refusal is 1 with the reason, as the existing checks (`sys.exit(msg)`).

Note: the routed JSON alone is not enough: nextpnr names that net `bridge_i.p_end_req` (no `bridge_i.req_core` in its
netnames), so the synth JSON is what carries the name.

`scratch/s11t/kwin_neg.sh` (out/kwin_neg.txt), in each arm's GLS work dir:

| arm | old monitor (ea5c9fd7c4c) | new monitor | kwin_mon.v old vs new |
|---|---|---|---|
| base | n1462 | n1462 = Q of `$auto$ff.cc:337:slice$9193` at SLICE_X12Y17/AFF (c_001147); "the $0\req_core D net gives the same" | **byte-equal** (043ed891): base kwin unchanged, 38599297 |
| A1 abc9 | **exit 1: "no start (the req_core flop's Q) net"** (FINDING 3.2 at the pin) | n9687 = Q at SLICE_X4Y31/BFF (research's BEL) | -- |
| A2 depth | n2212 | n2212 at SLICE_X14Y18/AFF, both agree | byte-equal (c645f839) |
| A1, json mode | (no nets.map there: n/a) | n67054 by the cell name (c_004641) | -- |

Each GLS run's own kwin_mon.v equals the new monitor's output here. **Negative controls** (copies of base's work dir):

| plant | result |
|---|---|
| the flop's BEL line removed from names.map (absent) | exit 1 "names.map has 0 cells for the req_core flop ... (want 1)" |
| a second cell at that BEL (ambiguous) | exit 1 "names.map has 2 cells ... ['c_001147', 'c_999999']" |
| names.map's BEL swapped with another flop's (SLICE_X0Y15/AFF) | exit 1 "the start net is ambiguous: n1462 by the $0\req_core D net, n142 by the flop" |
| the synth JSON names a flop the routed JSON lacks | exit 1 "the req_core flop ... is not a placed SLICE_FFX in ..." |
| no synth JSON, base | rc 0, n1462 by the D net (as before) |
| no synth JSON, A1 | exit 1 "no start" (as before: loud) |

## 6. Open, for npnr (m14) and research

- **The C++ twins must move with part 1.** `scratch/s11t/npnr_twins_m14.patch` (against npnr-m13 6eaaa187, `git apply
  --check` ok; not built, no branch made, no farm binary): rulec_graph.cc `unescape`, rulec_round.cc `unesc`,
  rulec_arb.cc `unesc` become xray_rc_core.cc's `unesc` (the re.sub port). It must land in the same build as the REV /
  REV34 re-point at the tree with part 1, never before: until then the Python they mirror drops backslashes. Checked
  only as a function: `scratch/s11t/unesc_eq/` (the body against Python's re.sub on 20006 strings, backslash / newline /
  SDF punctuation heavy, A1's names included: 0 differ; the old body: 9455 differ). Not checked: the rounds themselves
  (rulec compat on A1's rule W row, section 4.3, is the row to compare at m14).
- Once part 1 lands, m13 refuses the tree by hash (tighten.py, corner_sdf.py, arb_fork.py in REV and REV34) and falls
  back to research's Python step: correct, slower.
- The C++ xray needs nothing (4.1). If research ever moves `hold_fix`'s dynsta model to v34.1b, hold_fix.cc:722
  flips `v341b`.
- Not run: arb_fork.py, ce_return.py, rloc_dist.py, draw_sdf.py, adv_sdf.py on a backslash route (varshift has no
  arbiter; the others need inputs this probe did not make): their fixes are justified by reading only. Dynamatic routes
  (`$flatten\dut.\...` names, research/data/dynsil) were not run here.
- hold_fast.py's ImportError (section 1), not mine to fix.
- Only seed 1; the routes are research's own (byte-equal SDFs), so research's 4-seed table stands as it is.

## 7. Predictions (PREDICT.txt), scored

| | prediction | result |
|---|---|---|
| P1 | at most ~10 flow sites need the fix; candidates gen.py, corner_sdf, rloc_dist, acceptance, arb_fork / arb_roundtrip, ce_return | **missed on the count**: 18 X files (16 in cells/ + research/tools, plus a hw-docs reference tool and a test); acceptance.py is S; tighten.py, arb_holdreach, ctl_latch_reach, adv_sdf (arcs.tsv), draw_sdf, scale_sdf, check_equal, sta / sta2, match.py were not in my list |
| P2 | tighten.py's rule A unchanged on A1 with the fix | held (rule A byte-equal); but tighten.py does need the fix: rule W's umux11 audit (4.3) |
| P3 | research/data/** scripts are records, none called by the flow | held, with one exception named: stretch_do.py is run by research/tools/static/test_rejudge_neg.sh (S) |
| P4 | the C++ keeps the names; hook SDF = fixed xray_delay.py byte for byte | held (three routes) |
| P5 | NEG CTL 600-800, exactly 709 if the route equals npnr_a21's; fixed 0 | held: the route is research's byte for byte, 709 and 0 |
| P6 | the C++ twins drop like the Python; editing them moves REV; twins change in step | held (three twins; patch prepared, not built) |
| P7 | kwin by the flop; base the same net, bit-identical; A1 / A2 ok | held (n1462, 38599297 / 38326326 / 38691419) |
| P8 | fails loudly on absent / ambiguous | held (exit 1 with the reason, the status the existing checks use, not 2) |
| P9 | both apply; unescape moves rule and flow code, kwin only flow code | held |

8 of 9 held.

## 8. Files

- Patches: `sdf_unescape_all.patch`, `kwin_start.patch`, `parts/{1_rule_hashed,2_rule,3_flow,4_free}.patch`,
  `npnr_twins_m14.patch` (npnr side, for m14); research's `synth_arm.patch` (copy, unchanged) and `bscheck.py` (copy).
- Scripts: build_arms.sh, chk_xray.sh, gls_arms.sh, rules_ab.sh, json_mode.sh, kwin_neg.sh, prune_s11t.sh, unesc_eq/.
- Outputs (paths scrubbed): out/.
- runs/s11t (about 1.0 GB, not backed up): `res` (ea5c9fd7c4c, clean) and `arm` (ea5c9fd7c4c + synth_arm + both
  patches, uncommitted) repo worktrees; `old/` (the NEG CTL copies of xray_delay.py / fasm2net.py); `arms/abc9_s1` KEEP
  (the A1 route whole: the backslash fixture); base / depth pruned to logs and outputs.md5. Remove the worktrees with
  `git -C repo worktree remove --force <absolute path>` when done.
