# benchclk3: audit T273 B3-4 and B3-10 closed (B3-2b on the new pins only; B3-5 documented)

Helper benchclk3, 2026-12-23. One patch, `benchclk3.patch`, against **claude/research 0ffb8934490**
(`git apply --check` clean on a fresh index of that commit). It lands inside v34.1; I did not land it.
Audit: origin/claude/audit 8b82c9e939, audit/REPORT.md "B3: benchclk", evidence audit/t273/b3/.
Toolchain of every routed number here: `$SHARED/research_tc/npnr_a18`, nextpnr sha256 **8eb763d9512916cd**
(`cells/verify/toolchain.sh` with BD_NPNR_REQUIRE=a18: all ok). Every route is a rebuild from its spec through the
rcache (key-ours), with the spec's trims. SDF and trimmed-fasm md5s equal research's records
(research/data/benchclk/sta/*_status.txt, which the audit matched too) on 14 / 14, and HEAD's bench_sta.py gives
research's committed BENCHSTA line at SLOW_MAX and FAST_MIN on 14 / 14 (tests/routes/routes_vs_research.tsv).
This is a correctness change, not a speed measurement: no placer seeds, one route per spec, n stated per check.

## 1. B3-4: every place a bench period of 12 ns was assumed

Found with `grep -nE "12000|\* ?12\b|12 ns|FCLK"` over cells/gls, cells/hw and research/tools (the audit's site list,
audit/t273/b3/grep/sites_agent.md, was the start; the extra sites I found are marked NEW). Rule applied: take the period
the way bench_gate.sh does (bench_sta.py's BENCHSTA period_ps, or the BENCHRES line's own fclk_ps); where the site
cannot know it, refuse on a corner where the bench may miss 12 ns. At meas every bench meets 12 ns (14 / 14, audit
B3-3b), so every changed site gives the same numbers there (p_corner's P line gains `bench_p=12000`; fullstack_bands /
fullstack_dump leave a bench_sta.txt in their work dir).

| site | before | after | test (HEAD FAIL -> patched PASS) |
|---|---|---|---|
| research/tools/corner/fullstack_bands.sh (p_corner.sh; suite_one SUITE_CORNERS slowmax, corner_routes.sh) | gsplit at the default 12000, `+FCLK_PS=12000` for the split run and whole_dump.sh, `echo 12000 > dump_split.flag` | runs bench_sta.py on its env; GSPLIT_PERIOD, both +FCLK_PS and the flag = BENCH_P; refuses (exit 3) with no period, a split not checked at BENCH_P, or a BENCHRES line at another period (run.log moved aside) | t_fullstack: bands15, bandsfail, bandsbadp; real route below |
| research/tools/corner/p_corner.sh | P line has no period | P line ends `bench_p=<ps>` (first token unchanged: suite_one / corner_routes read `^P=\K\S+`) | t_fullstack: pcorner |
| research/tools/eventgraph/fullstack_dump.sh (lane2's dump; eval_task, storage_pass, dumpval, dump_split_ab) NEW | gsplit default + `+FCLK_PS=12000`, any corner (DUMP_FIELD=max had no guard) | runs bench_sta.py; if the bench needs more than 12000 at its corner: `BENCHCLK-REFUSED`, exit 3, no dump. Its readers (suite_table lat x 12 and host-clock test, farm_pair x 12, results_to_rows -> corner_table) take 12 ns, so a refusal, not a new period. At the flow's `worst` column the bench needs <= 8627 ps on 14 / 14 routes: never fires there | t_fullstack: dump15, dump12 (control) |
| research/tools/ouredge/edge_task.sh latsum (OE_CORNER=smax: smax_ours) | `latmin * 12` | `latmin * fclk_ps // 1000` of that line; a line with no fclk_ps at smax: NA | t_latsum |
| research/tools/{single_loop,unroll_collatz,twophase}/gls.sh lat (GLS_CORNER=max) | `latmin * 12` | the same; NA without fclk_ps off meas | t_latsum |
| research/tools/corner/whole_rejudge.sh | `F=${3:-12000}` | default = env/bench_sta.txt's period; a given FCLK_PS shorter than it, or no bench_sta.txt: refused (exit 2); BENCHRES at another period: refused | t_rerun |
| research/tools/corner/splitcorner.sh | label "gsplit 12 ns"; 24000 never checked | label "gsplit at the bench period N ps"; whole_rejudge.sh now refuses 24 ns if the point needs more | label only: no test |
| research/tools/corner/corner_table.py:96 (the `worst` host-clock test) | `P % 12000` | `P %` the worst run's own fclk_ps (pc/K_S_worst.out beside the rows file); 12000 without one (every pre-patch worst run, and lane2's, which now refuses any other) | t_tables |
| research/tools/suite/suite_table.py:241 | `P % (fclk or 12000)`, fclk = the DRAWS' fclk_ps | `P % 12000`: P is lane2's (12 ns, guarded above), not the draws' clock | t_tables |
| research/tools/suite/board_lat_cmp.py | `sum(latmin) * 12` (also for GLS BENCHRES files) | per line latmin x fclk_ps (board lines without one: 12000) | t_tables |
| research/tools/suite/board_vs_gls_suite.py (--items: smax_ns, b/smax, calls-slower-than-smax) | `latmin * 12` for the smax edge rows; slower-call test compared cycles at two periods | calls() keeps fclk_ps, ns() = latmin x fclk_ps; sums and slower tests in ns | t_tables (function level: --items reads the farm branches) |
| research/tools/gsplit/run_env.sh NEW-fix (audit: latent) | `+FCLK_PS=12000` on a bench_gate env | env's bench_sta.txt period; none: refused | t_rerun |
| research/tools/itercost/lengthen.sh NEW | `+FCLK_PS=12000` | WORK's bench_sta.txt period (fullstack_dump writes it); none: refused | t_rerun |
| cells/gls/ps/build_ps.sh run path (no PS_NO_RUN; caller signoff/ixrow vertex_gls.sh) NEW | gsplit at 12000, caller runs at its own +FCLK_PS | runs bench_sta.py; bench needs more than 12000: `BENCHCLK-REFUSED`, exit 3 (the PS_NO_RUN path bench_gate uses is unchanged) | t_build_ps (real route) |
| research/tools/static/static_table.py docstring | "latmin x 12 ns" | says what --corner smax now holds (default label text left as it was) | doc only |

Left as they are (each checked): gs_task.sh / gs_task_keep.sh / meas_dump.sh / edge_from.py / judge.py / shipref.sh /
vvpfull.sh (meas only, band hard-wired); kw_task.sh (smax goes through bench_gate); ke_rule.sh and corner_audit.py's
BENCHCAP 19000 (a 10 ns clock: conservative; corner_audit.py is a memo key); suite_one.sh (already fclk_ps);
dyn38 / dynsil / dg_task / host38 (Dynamatic: FCLK is the kernel clock); memport_gate.sh (another host); rtl_bench.sh
(RTL); board-side x 12 / 83.33 MHz; the frozen pre-benchclk bench_gate copies under research/data (historical);
signoff/ixrow/tools/vertex_gls.sh and bandfit/run1.sh (records; now guarded by build_ps.sh's refusal);
margin_gate.sh's 60 us TBATCH (its comment sizes collatz64 at ~41 us a batch at 12 ns; scaled whole to 16 ns that is
~55 us, still inside; a longer one shows as HANG, not as a silent mis-time); board_vs_gls_suite.py's draws k-only column (36 ns fixed handshake; the judge rows it
reads carry no fclk_ps: NOT fixed, named here).

**Real route, end to end (n = 1, twoloops s1 x8, sdf 74c3cb5c).** p_corner.sh slowmax, same HW dir, HEAD vs patched
(tests/p_corner_tl1/). HEAD: gsplit at GSPLIT_PERIOD 12000 with 9 failing flop pins kept at gate level (220 cells), all 11
BENCHRES at fclk_ps=12000, batch 2 latmin / latmax 54 / 118, batch 5 31 / 96 (its BENCHRES lines byte-identical to
the audit's pc_tl1_slowmax run). Patched: `P=34590 ... bench_p=15000`, bench_sta 15000, gsplit at 15000 with 0 failing
pins, all 11 BENCHRES at fclk_ps=15000, batch 2 95 / 95, batch 5 77 / 77 (byte-identical to the audit's hand-made 15 ns
copy, pc_tl1_slowmax15). P = 34590 in both: the change is in the BENCHRES latencies, not P. Both arms PASS 11 / 11
(aud_verdict.py, my C oracle).

## 2. B3-10: bench_sta.py times what it skipped

What it skipped and what it does now (cells/gls/ps/bench_sta.py):
- **Pins whose cone also reaches an asynchronous source** (latch, kernel cell, harness comb loop, async-reset-from-async
  flop): before, counted and not timed. Now a second arrival pass leaves out each combinational cell's asynchronous
  inputs, and such a pin is timed on its synchronous part (setup and hold), as the audit's own STA did. Kinds FFa / PS7a.
  A pin with no bench-clock path at all is still only counted (synchroniser inputs).
- **Flops reset from an asynchronous source** (qasync): their D / CE were not endpoints; now they are (FFa).
- **Asynchronous-reset release** (FDCE / FDPE SR driven by bench logic): recovery / removal on the synchronous part,
  TSU / THD standing in for RECREM (the SDF bakes none). Kind REC.
- **RAMB18 / DSP48 clocked by the bench clock** with a bench-clock path in: refused (no period) rather than skipped.
  It fires on none of the 14 routes (no RAMB18 / DSP48 is on the bench clock there); its own plant is nM below.
- **B3-2b, for the new PS7a pins only:** their RDATA / RID address-side class is found by function (the flop's D cone
  reaches PS7 ARADDR / ARID: the name-matched axi_araddr / axi_rid flops plus yosys's copies under auto names). With
  the name class, quadrec s4's tainted RDATA9 read a false 12538 ps (an auto-named copy of axi_araddr counted as a
  1-cycle source) and its period moved 12000 -> 14000. The pins timed before keep the name class (an over-report on the
  safe side: prime / sqrtsub stay at 15000 where the audit says 14000 is enough), so no shipped period moves.

The BENCHSTA line's format is unchanged (bench_gate.sh parses it); SUMMARY gains the new classes and "worst need of the
async-tainted part".

**Negative controls (`tests/t_plants.sh`; tests/neg/*/plant.diff; nB / nF / nR on the tl1 SLOW_MAX env, nM on tm12's):**

| plant (one ICBUF D) | class | HEAD bench_sta | patched bench_sta | GLS |
|---|---|---|---|---|
| the audit's own: ic_000059 into PS7 RDATA9, 983 -> 20983 ps (audit/t273/b3/neg/nB_sta/plant.diff, cmp-identical) | PS7a | period 15000 (unchanged) | **period 31000**, req 27977 ps = the audit's aud_sta.py figure for this pin, to the ps | at 15000: aud_verdict `FAIL 4/11` (7 of 11 batches bad; verdict part byte-identical to the audit's nB_sta/result.txt); at 31000: **PASS 11/11**, split 0 failing pins; at 34000 (an earlier draft's period): PASS 11/11 |
| ic_008890 into result_hold[29] D, 109 -> 20109 ps | FFa | 15000 | 28000 (req 24650) | not run |
| ic_010380 into lat_final[11] async SR, 2618 -> 22618 ps | REC | 15000 | 32000 (req 28920) | not run |
| tm12 (x2 test_memory_12 s3): RAMB18 c_000008's CLKARDCLK ICBUF fed from the bench clock, its ADDR0 ICBUF from a bench flop | RAMB | 15000 (unchanged) | **REFUSED** (exit 1) | not run |

Verdicts: the audit's aud_verdict.py against my own C oracle (kernels/twoloops/twoloops.c compiled with a driver over
vec.hex; 11 distinct values; equal to the audit's twoloops.exp and to kernels/twoloops/vec.exp).

**No real period changes (n = 14 routes, all of the audit's):** HEAD vs patched BENCHSTA line, byte for byte, SLOW_MAX:
**SAME on 14 / 14** (periods 12000 x 2, 14000 x 6, 15000 x 5, 16000 x 1; tests/routes/final_smax.tsv). Newly timed per
route: 8-71 FF pins, 5 PS7 pins, 814-1038 releases; pins left untimed (no bench-clock path at all) 73-107 -> 33-35
(11 -> 2 on prime, 42 -> 2 on tm12). Worst need of the newly timed part: FF 5299-7084 ps, PS7 8451-10294 ps,
release 6570-9085 ps. The release needs equal the audit's SRasync column (sta/own_summary.tsv) on 14 / 14; my FF
needs are higher than its 4193-6316 because I also time the qasync flops' D / CE. On tl1's planted env the 5 tainted
PS7 pins' needs equal the audit's aud_ps7req.tsv req_final to the ps (tests/neg/nB/ps7a_vs_audit.txt).
Other corners (tests/routes/final_corners.tsv): `worst` (lane2's dump corner) SAME on 14 / 14, every period 12000
(req 7156-8627 ps), so fullstack_dump.sh's new refusal fires on none; FAST_MIN SAME on 14 / 14, hold_fail and worst
hold unchanged (no new hold failure from the new checks; tl3's 2 fails, -9 ps on o_req_l_s / i_ack_l_s, are HEAD's,
audit B3-3); meas on tl1 SAME.

## 3. B3-5: the tail moves with the bench clock (documentation; no code)

The bench period changes the bench's own handshake time, so every column that includes it moves; the kernel's own
window does not. From the audit's A/B on the same netlists (BENCH_P vs forced 12000; not re-measured here):
- **Do not move:** per-call KWIN `win=` and `rtz=`, so `kwin_*_ps`, `rtz_*_ps` (tl1 5237111, xs2 14132609, tm12 475071
  in both arms); P of the timed event graph (tl1 p_corner slowmax 34590 ps at 12 and at 15 ns; also here).
- **Move:** the tail sum T (`kwin_tail_sum_ps`; kw_task.sh's **tail_smax_ps**, kwtail = T / Z): tl1 538977 -> 631977,
  xs2 853920 -> 1069920, tm12 136461 -> 145461, vs1 471617 -> 525617; the bench-inclusive latencies (kw_task
  **lat_smax_ns**: tl1 4248 -> 5895 ns, xs2 15036 -> 15296, tm12 612 -> 630; lat_runs_differ).
- **Move with this patch (v34.1), SLOW_MAX / max columns only:** edge_task.sh's lat_ship / lat_edge / rows.tsv lat at
  OE_CORNER=smax (now x fclk_ps; before, understated by 12 / BENCH_P), the gls.sh lat_call_sum_ns at GLS_CORNER=max,
  p_corner slowmax's BENCHRES (latmin / latmax / cycles at BENCH_P: tl1 batch 2 54/118 -> 95/95), corner_table --fit
  slopes from them, board_vs_gls_suite's smax_ns / b/smax.
- **Rule:** rows measured before and after a bench-clock change must not be mixed in one table or ratio: before / after
  v34's landing for tail_smax_ps and lat_smax_ns (kw_task; kwin_ship_x8r ran at f2c1e29f89, before it: LANDING.md
sec. 7); before / after
  v34.1 for the edge / p_corner / gls.sh SLOW_MAX latency columns. meas columns are unaffected (12 ns either way).

## 4. Memo keys and rule code touched (for v34.1)

- **rule_code (research/tools/static/rule_code.sh RULE_PATHS): NOT touched.** `rule_code.sh` on the patched worktree:
  rule_code=8775aff33888 code_dirty=0 (= HEAD's).
- **rck_key (auto_size.sh rule runs): NOT touched** (corner_audit.py, station_row.py, ca_fast.py, merge_rules.py,
  cells/verify, signoff_*.py, cells/gls/fid/xray_delay.py, rule()).
- **stk_key (auto_size.sh l2run / cycd): MOVES**: research/tools/eventgraph (fullstack_dump.sh) and cells/gls
  (ps/bench_sta.py, ps/build_ps.sh) are in its key.
- **vck_key (suite_one.sh vtx): MOVES** for the same two trees.
- The keys are committed tree ids, so they move at the v34.1 commit: an AUTO_CKPT resume or repeat filed after it
  misses its l2run / cycd / vtx memos (re-simulates); rule_memo hits stay. Any other v34.1 part touching cells/gls or
  eventgraph moves the same two keys, so landing this with them adds no further move.
- Not memo keys but behaviour of farm task bodies: edge_task.sh (smax latency columns), p_corner / fullstack_bands
  (SUITE_CORNERS slowmax runs at BENCH_P; pc_*.txt P line gains bench_p=), fullstack_dump.sh (lane2: identical where
  the bench meets 12 ns at worst, which is every route checked). Untouched: research/tools/dyn38c, research/tools/dyn38,
  the Dynamatic pin, cells/rtl, dynamatic/, circt/, every delay.

## 5. What this does NOT show

- Silicon. Recovery timing uses TSU / THD as stand-ins (no RECREM in the SDF; the GLS model does not check recovery).
- The new hold checks at FAST_MIN beyond these 14 routes (on them: no new failure).
- That the functional ARADDR class is right on every future bench: it is the audit's definition (B3-2b), checked by
  the audit on 14 routes, used here only for the newly timed pins.
- The FFa and REC plants were not run in GLS; the GLS models no recovery check, so a REC plant need not fail there.
- B3-2b for the old PS7 pins: not done (it would lower prime / sqrtsub from 15 to 14 ns).
- p_corner slowmax end to end on one route only (tl1); the other sites by plumbing tests with stubs.

## 6. Tests (tests/; outputs in tests/out, tests/routes, tests/neg, tests/p_corner_tl1)

"HEAD" = `git archive 0ffb8934490` of cells/gls, cells/hw, research/tools, research/data/speed/gen,
research/data/suite/dynamatic, bdc, kernels; "patched" = that tree after `git apply benchclk3.patch` (its 18 files
cmp-equal to my worktree's). Every test names its want; each HEAD-FAIL case is a defect larger than anything the harness
hides (a 3 ns or 20 ns difference, a refusal vs a run).
- `run_all.sh TREE` (t_latsum, t_fullstack, t_rerun, t_tables; fake trees with logging stubs and two real BENCHRES
  fixtures, tests/fx: the audit's nA_sta at 16000 and research's ident/s2_base at 12000): **HEAD 24 FAIL / 8 PASS** (the 8
  are controls that must pass on both: 12 ns inputs, or an explicit FCLK_PS above the bench's), **patched 32 PASS / 0 FAIL** (out/head_run_all.txt,
  out/patched_run_all.txt).
- `t_build_ps.sh` (real route tl1, real fasm2net / gen.py / bench_sta / gsplit, iverilog shimmed): HEAD smax FAIL (builds at
  12000), meas PASS; patched smax PASS (exit 3 BENCHCLK-REFUSED, bench_sta 15000), meas PASS (out/t_build_ps_*.txt; the
  patched arm ran on my worktree, cmp-equal files).
- `t_bench_sta.sh` (the audit's plant): HEAD FAIL (15000), patched PASS (31000). `t_plants.sh` (nB, nF, nR, nM): HEAD
  4 FAIL, patched 4 PASS (out/t_plants_*.txt).
- p_corner slowmax on tl1, HEAD vs patched, and the plant GLS runs (tools/prun.sh): section 1 and 2 above.
- Rebuild / compare tools: tools/build_env.sh, build_all.sh, build_more.sh, cmp_route.sh, final_cmp.sh. Verdicts:
  aud/aud_verdict.py (the audit's, copied) with oracle/tl.c's output twoloops_c.exp.
