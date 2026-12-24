# gen_prim: a primitive-level differential harness, generated simulator against vvp

Two helpers of the research agent, 2026-12-21 20:3x UTC to 2026-12-22 03:50 UTC (the first to 02:12, the second
after it). Brief: owner 2026-12-22 01:20 item 1, "the primitive models ... each checked against prims.v /
fid_core.vh on its own". Harness, test netlists and patches: keep/ (MANIFEST.txt says where each goes). Logs:
run/ (first helper), run/second/ (second helper).

## STATE (2026-12-22 04:50 UTC) -- finished; nothing of mine is running. The job ends 2026-12-23 05:31 UTC (corrected).
- Base 80d38336fd (gen_s5 stage 5 + 5b; the generator is unchanged up to 321e902645):
  - keep/gen_prim_on_80d38336fd.patch + .sha256 is THE ONE TO APPLY.
  - Checked on it: the 190 stimuli, the minimal netlists, every probe matrix, the bug-5 probes, nc4 with its
    controls, bs1 and d1. All as on 0184170030.
- Base 0184170030 (gen_cover stage 4): keep/gen_prim_combined.patch + .sha256, fully checked (section below), with the
  NCs and the d1 cost.
- Not done on 80d38336fd:
  - NCs 1-3;
  - the d1 cost series (one run only);
  - hor2s and the Dynamatic routes.
  gen_s5 says it checked its combo on dot2 / memsum.
- The old wt is removed. wt2 could not be made (EDQUOT on scratch); git archives in /tmp/bot/gen_prim were used
  instead (s5base = 80d38336fd, head = 0184170030).

## On 80d38336fd (gen_s5's stage 5 + 5b in; origin/claude/research's generator and cells/gls unchanged since, at 321e902645)
- ps5 = 80d38336fd + gen_s5's hand-resolved research/data/speed/gen/stage5/combo/gen_prim_on_s5.patch + my README
  hunk. The one patch is keep/gen_prim_on_80d38336fd.patch, regenerated against 80d38336fd. Applied to a fresh
  `git archive 80d38336fd` it gives ps5 byte for byte.
- sha256 after applying (keep/gen_prim_on_80d38336fd.sha256):
  - rt.c 0244c21a1b49a63c...;
  - rt_ext.c c9d65be22344bb62...;
  - gen_sim.py 6612355ba546c74f... (unchanged).
- Every part of fix_vvp_functor_order is in it: K_RAMX, K_MUXF, K_C4N, K_LUTM and K_LUTFE, as in pcomb. The default
  is -faithful.
- Checks (GP_REPO = archive of 80d38336fd; run/third/s5*.log):
| check | result |
|---|---|
| (all NC patterns apply to ps5's rt.c, nc_fanout_rev included) | |
| 190 stimuli | 187 SAME / 3 DIFF: selmux xsel and the 2 zpins (bug 4), the same 3 as on 0184170030 |
| minimal netlists (7) | 6 SAME; mux_zz_xsel DIFF (bug 4) |
| run_wake_parity / run_nc4 | 4 / 4 and 6 / 6 SAME |
| `en` matrix (126) | 126 / 126 SAME |
| probes4 (36) | 36 / 36 SAME |
| run_nc4 with its controls | clean 6 / 6 SAME; nc_fanout_rev caught 6 / 6 |
| probes2 / probes3 / `addr` | 72 / 72, 32 / 32, 126 / 126 SAME |
| bs1 (full judge, byte compare) | SAME (4.19 s user) |
| d1 (full judge, byte compare) | SAME: 243.5 s user at load ~55, 6.319 G events (the same count as pcomb on 0184170030) |

## On 0184170030 (gen_cover's stage 4 in; "HEAD" in this section), 2026-12-22 03:52-04:45 UTC
Logs: run/third/. HEAD = `git archive origin/claude/research` (0184170030, fetched 03:52). The worktree on scratch
failed with EDQUOT, so I used the archive. Its cells/gls is unchanged (prims.v 3e4718df, fid_core.vh 0415f1a3,
tb_ps.v 43aa5873).
- hgen = HEAD's research/data/speed/gen as is.
- pcomb = HEAD + fix_vvp_functor_order + fix_collapse_default_off: offsets only, no fuzz. Written as ONE patch against
  HEAD, keep/gen_prim_combined.patch: rt.c, rt_ext.c and a README hunk for the new default. Applied to a fresh
  archive it gives pcomb byte for byte. sha256 after applying (keep/gen_prim_combined.sha256):
  - rt.c c67f3426b404eb91...;
  - rt_ext.c 3c221b8d249fd4ab...;
  - gen_sim.py a6936d4c6ce1fb4c... (unchanged).

**Bug 5 is fixed at HEAD.** gen_cover's `ic_par` (calloc 0: netlist order on a net's 1st wake, reverse on the 2nd, ...)
gives the same sequence as my fix_icbuf_wake_order.patch (ic_fwd = 1 at start: forward first, then flip). The patch
no longer applies and is not needed. On hgen and on pcomb: run_wake_parity 4 / 4 SAME and run_nc4 6 / 6 SAME.

**Bugs 1-4 are still there at HEAD:**
- hgen: all 7 minimal netlists DIFF (min_hgen.log, min2_hgen.log).
- pcomb: only mux_zz_xsel DIFFs (bug 4, no patch).

| check (pcomb unless said) | result |
|---|---|
| 190 stimuli, 36 netlists (res_comb) | 187 SAME / 3 DIFF: selmux xsel and the 2 zpins (bug 4), as before |
| HEAD as is, 190 stimuli (res_hgen) | 185 SAME / 5 DIFF: the same 5 as the pre-stage-4 generator (bug 4 x 3, bug 1 x 2) |
| `en` matrix | 126 / 126 SAME |
| `addr` matrix | 126 / 126 SAME |
| probes2 (CARRY4 depth) / probes3 (collapse) / probes4 (LUT depth) | 72 / 72, 32 / 32, 36 / 36 SAME (probes3 now SAME in the default mode too: -faithful is the default) |
| minimal netlists (7) | 6 SAME; mux_zz_xsel DIFF (bug 4) |
| run_wake_parity / run_nc4 | 4 / 4, 6 / 6 SAME (hgen the same) |

Negative controls on pcomb (a control counts where the clean binary is SAME):
- nc_fanout_rev is now "HEAD's ic_par wake parity swapped"; the old always-reverse control is kept as
  nc_fanout_rev_s3, for pre-stage-4 trees only. It is caught on run_nc4 6 / 6.
- nc_samp_inact: caught on 12 / 12 lat0 probes (nc3_comb).
- nc_ff_sr_order: 0, as before (an equivalent mutant).
- The 1 ps model changes (nc1_comb: 11 cases + 63 `en` probes, clean SAME on all 126 rows):
  - nc_lut_a3_1ps: 25 (lut 10, mux 5, mixed 10);
  - nc_c4_1ps: 31;
  - nc_ff_lq_1ps: 37;
  - nc_lat_1ps: 30;
  - nc_fanout_rev: 1.
- nc2_comb (32 lat0 probes): the clean binary is now SAME on all 32 (16 before the fixes). Caught there:
  - nc_lat_1ps: 32;
  - nc_samp_inact: 12;
  - nc_c4_1ps: 8;
  - nc_ff_lq_1ps: 4.
- So every control except the equivalent mutant is caught at least once on the combined generator.

Routes: stage 4's reg5.sh checks, with its plusargs and references (cC.log). Each is a byte compare of run.log
against the vvp reference.
| route | HEAD (hgen) | pcomb (default = -faithful) | pcomb -collapse |
|---|---|---|---|
| bs1 (binary_search draw_1, full judge) | SAME 4.05 s | SAME 4.47 s | SAME 4.48 s |
| hor2s (horner s2 x8 ship) | SAME 0.54 s | SAME 0.72 s | SAME 0.76 s |
| d1 (quadrec s4 x8 ship, full judge) | SAME x3 | SAME x3 | SAME |

Cost on d1 (user s; run/third/cC.log, d1_events.txt). Runs alternate HEAD, combined, HEAD, ... and the load fell
during the series:
| run | load (1 min) | HEAD (hgen, collapse default) | combined (pcomb, -faithful default) |
|---|---|---|---|
| 1 | 83 -> 70 | 183.8 | 307.5 |
| 2 | 70 -> 60 | 149.1 | 311.6 |
| 3 | 55 -> 51 | 145.6 | 266.2 |
- Mean (range): HEAD 159.5 (145.6-183.8) s; combined 295.1 (266.2-311.6) s, +85 %. The lowest-load pair (run 3)
  gives +83 %.
- pcomb with -collapse: one run, 226.5 s at load ~57, about +53 % over HEAD.
- Events, which do not depend on load:
  - HEAD 1.880 G (the figure stage 4 quotes);
  - pcomb -collapse 4.850 G (x2.58);
  - pcomb -faithful 6.319 G (x3.36).
- So most of the cost is the functor fixes (bugs 1-2: one event per vvp .functor hop); -faithful adds about another
  17 %.
- My earlier estimates (+10 % functors, +39 % faithful, at load ~95) were too low. Contention at load ~95 hid
  part of the difference, and both arms then ran far slower.
- The combined default is still far faster than vvp. vvp's own d1 reference run took 7933 s user
  (/tmp/bot/speed/gen/d1/env/vvp_full_ref_time.txt, another time and load): about 27x the combined generator's mean.
Dynamatic memory routes: gen_cover's final_check.sh `one` runs, with GEN = pcomb (run/third/fc.sh, fc.log), against
gen_cover's stored vvp outputs; its scripts and data were read only, and the outputs went to /tmp. All 7 are SAME on
log, judge and every memory dump, with 0 refused:
- fill_s1: p9605 m0 PASS, p9580 m0 PASS, p9580 m2 FAIL;
- neg4_fill: p9605 m0 FAIL (the inverted-clock control that needs the RAM XOR fix);
- loop_path_s1: p9930 m0 PASS, p9905 m0 FAIL, p9905 m1 PASS.

Not run: reg5's fibcall.

## Verdict (first pass, on the pre-stage-4 generator e4b2ad8af0; at HEAD see the follow-up above)
The committed generator (research/data/speed/gen at e4b2ad8af0; gen/ and cells/gls/ unchanged at HEAD 4b05457955)
matches vvp on every class's own stimuli except for z (bug 4). It gets the ORDER of same-picosecond events wrong in
four ways (bugs 1, 2, 3, 5). Order bugs act only when two events reach an order-sensitive reader in the same ps:
a RAMB18 (CLK against ADDR / DI / WE / EN / RST: a SETUP line, a HOLD line, or no line) or a flip-flop (CK copy
against D / CE / SR copy: setup path or hold path, so different `$dist_normal` draws and possibly another Q).
bench_gate fails a run on any `RAMB18 ` line, so a tie at a RAM can turn PASS into FAIL or back; the minimal netlists
below do exactly that. Fixes for bugs 1, 2, 3 and 5 are in keep/ and leave only z. Routes: bs1 and d1 stay
byte-identical to vvp with and without the fixes, so on those two routes none of this changed a result.

1. **RAMB18 CLK / EN / RST go through `PIN ^ IS_..._INVERTED`** (first helper). In vvp that XOR is a `.functor`. It is
   evaluated as a coalesced ACTIVE event, so vvp's `@(clk)` wakes one hop after an `@(addr)`, `@(din)` or `@(we)` from
   the same NBA round. gensim woke `@(clk)` at once. Minimal (keep/min/): `ram_clk_addr_tie` (vvp `SETUP VIOLATION
   ADDR`, gensim `HOLD VIOLATION ADDR`, nets identical) and `ram_clk_we_tie_en0` (vvp prints `SETUP VIOLATION ... WE`,
   gensim prints nothing: **PASS where vvp FAILs**). Fix: K_RAMX.
2. **The functions of SELMUX2_1, CARRY4, LUT and FID_RESOLVE are vvp `.functor` chains** (second helper):
   - FID_MUX2's `s0 ? d1 : d0` is one MUXZ.
   - A CARRY4 output is `cin | cyinit`, then one MUXZ per stage, then an XOR for O<j>: 1-5 hops depending on the pin.
   - FID_LUT6's f6 is a MUXZ, two `.part`s, then MUXZ again at each level: pin A<k> is 2k-1 hops.
   - FID_RESOLVE's `fe` is three MUXZ fed by `.cmp/eeq`s, which act at once: 1-3 hops.

   In vvp each hop is a coalesced ACTIVE event, and an input that does not change schedules nothing (checked with
   small vvp tests: run/second/vvp_semantics_tests). gensim evaluated each function at once. As a result,
   FID_SAMPLE's `#1` is armed in a different order from vvp's: against a latch's `#1`, which has no hop, or between
   two LUTs driven on different pins. In the next ps the outputs then change in that different order.

   Minimal netlists:
   - `src_order_lat_mux_rst`: a latch and a SELMUX2_1 drive RAM CLK / RST with EN = 0. gensim prints an extra
     `SETUP VIOLATION ... RST`: **FAIL where vvp PASSes**.
   - `c4_depth_vs_lat`.
   - probes4.py: LUT A1 against A6 / A3, 8 / 8 DIFF.

   Fix: K_MUXF, K_C4N, K_LUTM and K_LUTFE, each coalesced per node:
   - K_C4N: one event per CARRY4 expression node.
   - K_LUTM: one event per MUXZ and per `.part` pair of the LUT tree, 4-state vectors held as value / x masks.
   - K_LUTFE: fe's three MUXZ; I took the fanout order of a reg as the reverse of its connection order.

   The LUT-tree fix on its own exposed the fe hops (4 celem / LUT probes went DIFF), which is why fe is included.
3. **The default ICBUF collapse reorders copies that land in the same ps** (second helper). By default gensim merges
   `w <= #D I` and the reader's `cp <= #(d) w` into one NBA, queued when I changes. vvp queues the copy D later, when w
   changes, and NBAs of one ps run in the order they were queued. Two effects:
   - Two copies that land in the same ps through wires of different D run in a different order (a LUT on ICBUF
     876 + arc 124 against one on ICBUF 376 + arc 624).
   - A copy with d = 0 (latch TCKQ 1) lands one NBA round early.

   The sampler order, and then the output order, follow. `-faithful` is exact on every probe. Minimal:
   `collapse_lut_lutB`, `collapse_lat0_mux` (vvp SETUP, gensim default HOLD, -faithful SETUP). Fix:
   fix_collapse_default_off.patch (-faithful becomes the default; `-collapse` keeps the old mode).
4. **z through a mux with an x select** (first helper). With both data inputs z and the select x, vvp's MUXZ passes z;
   gensim's k_tern gives x. Minimal: `mux_zz_xsel` (first difference at 1398 ps on n8: vvp z, gensim x). zpins
   (an unconnected SELMUX2_1 D1 or CARRY4 DI pin) is the same thing. No routed netlist has an unconnected SELMUX2_1 /
   CARRY4 data pin or a 1'bz (checked d1, bs1, hor2s: 0), so this cannot change a verdict on gen.py's netlists.
   Proposed, no patch: gen_sim.py refuses an open data pin on those cells.
5. **The wake order of the ICBUF threads on one net** (second helper). vvp wakes the threads blocked on one net's
   `@(I)` in an order that reverses on every change of I. run/second/vvp_semantics_tests/t6.v + t6.out: 5 ps a,b,c
   (from the time-0 initialisation, so the first change runs in instance order); 15 ps c,b,a; 25 ps a,b,c; and so
   on. That is what a LIFO wait list gives when each thread re-waits as it runs.

   gensim runs a net's ICBUFs in one fixed netlist order. The test drives one net into a RAM's CLK and EN through two
   equal ICBUFs:
   - run_nc4.py (rises at the net's 2nd and 4th change): committed and plut2 DIFF on 6 / 6 (vvp SETUP EN, gensim
     HOLD EN, or the reverse).
   - run_wake_parity.py (rises at the 2nd and 5th change, through an x): vvp gives SETUP then HOLD (`S 7500`,
     `H 25500`), the committed generator HOLD, HOLD. DIFF on 4 / 4. A fixed order gives the same line at both
     edges, so no fixed order can match vvp; nc_fanout_rev (always reversed) matched run_nc4 only because both of
     its edges have the same parity.

   Fix: fix_icbuf_wake_order.patch, on top of fix_vvp_functor_order.patch (= plut3b). At HEAD it is superseded by
   gen_cover's `ic_par`, which gives the same order. It keeps a per-net direction
   bit, toggled on each net_run, and makes the first change wake the ICBUFs in netlist order. With it, run_nc4 is
   6 / 6 SAME and run_wake_parity 4 / 4 SAME. Minimal: keep/min/icbuf_wake_parity (stim_clk).

   For this to matter, one net must reach two pins of one order-sensitive cell (or two LUT copies that land
   together) through equal-delay wires in the same ps.

Could bugs 1-3 / 5 have changed a verdict already? Only through a same-ps tie at a RAM or a flip-flop. On bs1's full
run the first helper's diagnostic counted 0 RAM same-ps ties. bs1 and d1 are byte-identical to vvp with and without
the fixes. Not shown: any other route, draw or kernel. With scatter draws a tie is a matter of chance, and FF ties
were not counted.

## What ran
- Netlists are in cells/gls/gen.py + gsplit.py's netlist_split.v dialect (keep/mknet.py): every pin is read through
  its own ICBUF, each arc has a different delay (so a swapped arc or a wrong stride shows), and the stimulus
  channels are the PS7's outputs.
- vvp side: `iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I cells/gls`, with tb_ps.v, prims.v and fid_core.vh
  (md5 3e4718df / 0415f1a3, as at HEAD). keep/stim_ps7.v takes ps7_bench.v's place: a PS7_PS7 that plays a stimulus
  file, every output x until set. Icarus Verilog 12.0; `vvp -n +STIM +VCD +TEND`.
- gensim side: gen_sim.py code + rt.c / rt_ext.c, with keep/stim_bench.c in bench.c's place; gcc -O2 (build.sh's
  flags). Each stimulus runs in the default mode (ICBUFs collapsed; n-nets compared) and with -faithful (every net
  compared).
- Compared: the end-of-step value-change list of every net (keep/cmp.py: the VCD against gensim -trace) and every
  printed line. A stimulus counts as SAME only if both modes match on both.
- Stimuli (keep/cases.py):
  - pulses of width d-1 / d / d+1 around each arc;
  - same-ps events on several inputs;
  - x and z inputs, and x at start-up (time-0 events);
  - glitch trains with 1-30 ps spacing (the storm's);
  - seeded random runs (up to 1 us and 6000 events);
  - setup / hold walks for the flip-flops;
  - META_SEED 0-9, META_X, FID_LEVEL_PS 7, and META_TAU / META_WIN / FF_MPW variants.

  Draws exercised (run/coverage_res1.txt): 5287 LUT runt / meta draws and 27423 FF aperture / runt draws.
- Ordering probes (keep/probes.py, probes2-4.py, run_nc4.py, run_wake_parity.py): two sources of given kinds change in the same ps and
  reach a RAMB18 through equal ICBUFs, either at CLK and ADDR4 (`addr`: vvp's own XOR bias included) or at CLK and EN
  (`en`: both go through the XOR, so only the sources' order shows). The printed SETUP / HOLD line shows which ran
  first. Source kinds:
  - stimulus line, LUT (A1, A3, A6), latch, latch with TCKQ 1, SELMUX2_1, FF, BUFG;
  - CARRY4 O0, CO1 (2 hops) and CO3 (5 hops);
  - C-element LUT (resolver);
  - LUT / mux with another ICBUF / arc split.

## Per class
Committed generator: run/res1/results.jsonl. "fixed" = plut2 = fix_vvp_functor_order.patch:
run/second/res_plut2.jsonl.
| class | netlists | stimuli | committed SAME / DIFF | fixed SAME / DIFF | first difference of each DIFF |
|---|---|---|---|---|---|
| ICBUF wire (transport) | 1 (6 delays) | 7 | 7 / 0 | 7 / 0 | |
| LUT fid (copies, sampler, resolver, runt / meta) | 7 | 51 | 51 / 0 | 51 / 0 | |
| MUXF7 / F8 (SELMUX2_1) | 2 | 12 | 11 / 1 | 11 / 1 | selmux xsel: 26945 ps n8 vvp z, gensim x (bug 4) |
| CARRY4 (52 arcs, chain) | 3 | 18 | 18 / 0 | 18 / 0 | |
| FF (FDRE / FDSE / FDCE / FDPE; SDF and default windows) | 8 | 48 | 48 / 0 | 48 / 0 | |
| latch (LDCE / LDPE) | 2 | 10 | 10 / 0 | 10 / 0 | |
| RAMB18E1 port A (+ PORTB=1: refused) | 1 | 4 | 4 / 0 | 4 / 0 | |
| DSP48E1 combinational (+ ZMUX=3, PREG=1: refused) | 1 | 3 | 3 / 0 | 3 / 0 | |
| BUFG / OBUF / pads / constants | 1 | 3 | 3 / 0 | 3 / 0 | |
| mixed (all of them: random, storm, storm + x) | 6 | 30 | 30 / 0 | 30 / 0 | |
| zpins (unconnected data pins) | 2 | 2 | 0 / 2 | 0 / 2 | 3445 ps n7 z / x; 1446 ps n16 z / none (bug 4) |
| order (RAM tie in a netlist) | 2 | 2 | 0 / 2 | 2 / 0 | 56724 ps: vvp SETUP ADDR, gensim HOLD ADDR (bug 1) |
| **total** | 36 | 190 | **185 / 5** | **187 / 3** | |

With bug 5's fix as well (plut3b, run/second/res_plut3b.jsonl): 187 / 3, the same three DIFFs. Minimal netlists with plut3b
(run/second/min_plut3b.log, min2_plut3b.log): only mux_zz_xsel (bug 4) and, in the default mode only, the two collapse
cases (bug 3) still differ; every one is SAME in -faithful except mux_zz_xsel.

Ordering probes (first column: committed generator; second column: plut2 / fixes):
| probe set | committed | fixed: plut2 (bugs 1-2); plut3b (+ bug 5) | |
|---|---|---|---|
| `addr` matrix (8 x 8 kinds x 2 orders) | 32 DIFF of the 50 rows recorded | 126 / 126 SAME with the RAM fix alone | bug 1 |
| `en` matrix (126) | 8 DIFF (latch vs mux / CARRY4) | 126 / 126 SAME; plut3b 126 / 126 | bug 2 |
| probes2: CARRY4 depth 5 / 2 against every kind (72) | matrix not run; 4 / 4 c4d-vs-lat0 DIFF (nc2.log) | 72 / 72 SAME; plut3b 72 / 72 | bug 2 |
| probes4: LUT A1 / A3 / A6 and against every kind (36) | 8 / 8 DIFF (pfunc, committed LUT code) | 36 / 36 SAME; plut3b 36 / 36 | bug 2 |
| probes3: other ICBUF / arc split, copy delay 0 (32) | (pfunc) 16 DIFF default, 0 DIFF -faithful | plut2 the same: 16 DIFF default, 32 / 32 -faithful = with fix_collapse_default_off; plut3b identical to plut2 | bug 3 |
| run_nc4: one net to CLK and EN, rises at changes 2 and 4 (6) | 6 DIFF | plut2 6 DIFF; plut3b 6 / 6 SAME | bug 5 |
| run_wake_parity: the same, rises at changes 2 and 5 (4) | 4 DIFF | plut3b 4 / 4 SAME | bug 5 |
| nc2 lat0 probes (32) | 16 DIFF (lat0 vs mux / CARRY4 / CO3 / latch) | | bugs 2, 3 |

## Routes (other helpers' routes, used as sim inputs only; no new routing)
- bs1: binary_search_bench_gen draw_1, /tmp/bot/speed/gen/routes/bs1. nextpnr $SHARED/npnr/tc/a18; its build.log
  shows the patch checks ok; provenance.txt says toolchain UNSTAMPED. Against draw_1/vvp_ref.log (88 lines), the
  committed generator and pfunc / plut / plut2, in default and -faithful, are all byte-identical. CPU on one run each
  (two repeats, load ~95; run/second/bs1_timing.txt):
  - committed default: 3.94 s;
  - plut default: 4.0 s;
  - plut -faithful (= both fixes): 4.31 s, +9 %.
  - Events go from 56.5 M to 67.9 M default and 72.2 M -faithful.
  - plut2 (functor fixes, no collapse change): default 4.08 s, also byte-identical in -faithful
    (run/second/chain7.log).
  - plut3b (plut2 + wake order): byte-identical in default (4.20 s) and in -faithful (4.37 s).
- d1: quadrec s4 x8 ship, the generator README's route (nextpnr 8eb763d9512916cd; 787 muxes, 108 CARRY4, 9356 LUTs),
  against /tmp/bot/speed/gen/d1/env/vvp_full_ref_run.log (the full judge, 10 calls). plut and plut2 are both
  byte-identical in default and in -faithful. CPU:
  - plut2: 221.9 s default, 308.7 s -faithful;
  - plut: 227.2 s / 310.2 s;
  - committed default under the same load: 201.6 s (run/second/chain7.log).

  The collapse-off fix costs about +39 % on d1 against +8 % on bs1; the functor fixes cost about +10 % (221.9 against 201.6 s).
  These are single runs on a node at load ~95, so read them as rough.
- plut3b (plut2 + wake order) on d1 is byte-identical in default (245.2 s) and in -faithful (323.0 s)
  (run/second/chain8.log). The 10 % over plut2 is more than a per-net bit flip should cost; I read it as load, but
  it was not repeated.

## Negative controls (keep/harness.py NC: a patched copy of rt.c built next to the clean one)
A control counts as caught on a stimulus when the clean binary is SAME as vvp there and the control's binary is not.
Sources (run/second/): nc1.jsonl (11 cases and 63 `en` probes), nc2.jsonl (32 lat0 probes), nc3.jsonl (20 probes,
judged on -faithful only, because the default mode's collapse already differs there).
| control | caught on | notes |
|---|---|---|
| nc_lut_a3_1ps: LUT pin A3 copy +1 ps | 25 (lut 10, mux 5, mixed 10) | |
| nc_lat_1ps: latch copy +1 ps | 42 (latch 5, mixed 10, probes 27) | |
| nc_ff_lq_1ps: FF node -> Q -1 ps | 41 (ff 12, mixed 10, probes 19) | |
| nc_c4_1ps: CARRY4 arc copies +1 ps | 29 (carry4 6, mixed 10, probes 13) | |
| nc_samp_inact: FID_SAMPLE's #1 in the INACTIVE region (12-21: nothing caught it) | 12 / 12 lat0 probes (-faithful) | 0 elsewhere |
| nc_fanout_rev: a net's ICBUF threads in reverse order | 1 (probe lat / lat) | it matched vvp on run_nc4, where the committed order does not; run_wake_parity shows that no fixed order is right (bug 5) |
| nc_ff_sr_order: FF `@(sr)` and `@(d or ce or sr)` swapped | 0 | an equivalent mutant, see below |

- nc_samp_inact needs a sampler's #1 and another ACTIVE #1 of the same ps armed in the other order. Only a latch
  whose copy delay is 0 (`d <= #0 D`, a second NBA round) arms after a sampler; a LUT source hides it, because its
  FID_RESOLVE adds a hop after the sampler. So it can be caught, but only with TCKQ = 1 latches, and no route has
  one (real TCKQ is about 280).
- nc_ff_sr_order cannot be caught. In prims.v's SLICE_FFX, `@(sr)` acts only when ASYNC && sr === 1, and then touches
  st / gen / cancelv / tok; in that case `@(d or ce or sr)` does nothing but t_in and the *_last shift. When
  sr !== 1, `@(sr)` does nothing. The two touch disjoint state either way, so it does not count as a control.

## What is NOT shown
- Configurations not exercised:
  - RAMB18 port B and DSP48E1 ZMUX=3 / PREG=1 (refused by gen_sim.py);
  - the runt and memory-port monitors;
  - Dynamatic's host bench (bench_dyn.c);
  - MEMDIR / MEMOUT.
- DSP48E1 has 3 stimuli and RAMB18 has 4, plus the probes.
- Order-sensitive readers: only the RAMB18 detector was probed. FF CK / D ties were covered by random and walk
  stimuli, not by a probe matrix.
- The exact vvp functor graphs were read from one compiled run.vvp (LUT tree, fe chain, CARRY4) and from small vvp
  tests, not from vvp's source. The fanout order chosen for fe's inputs matched all 38 probes that have a C-element source (30 in `en`, 8 in probes4) but was not
  derived.
- Bug 5's rule (the first change in netlist order, then alternate) was checked on 10 two-ICBUF cases (run_nc4,
  run_wake_parity) and on t6's three instances. Not checked:
  - nets that also feed non-ICBUF waits (bench monitors);
  - that gensim's netlist order is vvp's instance order on gen.py's netlists. Holds for mknet.py's; bs1 / d1 identical.
- The values compared are end-of-step values only (as in the VCD): zero-width glitches inside a step are invisible to
  both sides.
- The fixes were checked only on this harness and on bs1 / d1 (one draw each). No other route, draw or kernel.
