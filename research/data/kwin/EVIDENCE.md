# kwin: evidence (helper kwin, 2026-12-22/23, times UTC from date -u)

Toolchain: TC=$SHARED/research_tc/npnr_a18, cells/verify/toolchain.sh passed (nextpnr 8eb763d9512916cd). No route was
placed or routed for sections 1-2: they are trace38's recorded rungs (its hw dirs, routed by npnr_a18 8eb763d9512916cd),
copied to /tmp/bot/tmp/kwin/hw/. The start-tests (section 3) rebuild their route (toolchain.sh first; task.txt names
8eb763d9512916cd; the rebuild ran $SHARED/npnr/tc/a18's binary, sha256 8eb763d9512916cd, the same file contents).
Bench: margin_gate.sh meas (band 0.2305), NRUNS 2, TBATCH 60000 (trace38's), the kernel's vec.hex.
Trees:
- wt3 = origin/claude/research 50388a0c84 (switch chain 1-7 landed, switch_land = ea374ddf62) + kwin.patch: THE landing
  tree. Rows marked [wt3].
- wt2 = 15c5b6ee12 + the held chain + switch_land DRAFT3 + kwin (3-net monitor, run-1 rule; no kwin= / kwtail= tokens
  yet). The generator, monitor, kwin_sum.py and bench_gate.sh hunks are the same as wt3's (only the result-line tokens and
  docs moved on); the rows' run.log equal wt3's (landing test below). Rows marked [wt2].
- wt = 63e68a084c + chain + kwin's first cut (2-net monitor, min-over-runs rule). Rows marked [2-net].

## 1. Both simulators print the same request / done / ack edge times
| check | route | result | file (evidence/) |
|---|---|---|---|
| [wt3] LANDING TEST: switch_land forced shadow (GENSIM_SHADOW=force): generator run.log vs vvp of the same image + kwin_mon.v byte for byte, verdict, benchres, [0, 3 us] net trace | quadrec s1 d1 | PASS 10/10 EQUIVALENT; sim=gensim@f614bcd6/faithful/ea374ddf62+dirty shadow=SAME(log,verdict,benchres,trace[0,3000000]:IDENTICAL); kwin.txt ends `kwin=2176813 kwtail=383427/40550`; run.log = wt2's but the checkout path in 2 lines | landing/test_* |
| [wt3] LANDING NEG: the same + GENSIM_SHADOW_NEG=1 (switch_land's own NEG: +1 ps on the busiest ICBUF net of the generator's run) | quadrec s1 d1 | shadow=DIFFERS(trace[0,3000000]:2_nets_differ,first_t=861_w9470), sim=vvp/shadow(...NEGCTL(ICBUF_#2609_(->_w9470):_D_441_->_442_ps)); run.log and kwin.txt are then vvp's: `kwin=2176813 kwtail=383427/40550`, PASS 10/10. The +1 ps net is off the monitor's paths (generator log = vvp log, KW lines = the test's): the trace caught it | landing/neg_* (neg_summary.txt) |
| [wt3] NEG, window and tail: the landing tree's generator binary (structure 2f93264d37cf6b4d, the test's), the NEG's clean table vs +7 ps on the 9 ICBUFs the request net drives / on the 1 ICBUF the ack net drives | quadrec s1 d1 | clean = the test's run.log; req: KWIN 20/20 differ (+7 ps x 10, +14 ps x 10; kwin=2176918), KWTAIL 20/20 (tail -7/-14, rtz same); ack: KWIN 0/20, KWTAIL 20/20 (rtz, tail +7; kwtail=383497/40620) | landing/kwin_NEG_wt3.txt |
| [wt2] switch_land forced shadow, as above | quadrec s1 d1 | SAME(log,verdict,benchres,trace[0,3000000]:IDENTICAL); run.log md5 1d349d1f, 40 KW lines (20 KWIN + 20 KWTAIL) | shadow3/quadrec_s1_d1_* ({gen,vvp}.log both kept) |
| [wt2] the same | varshift s1 d3 | SAME(...:IDENTICAL); run.log md5 56a9f06b, 40 KW lines | shadow3/varshift_s1_d3_* |
| [wt2] the same | fold64 s1 d4 | SAME(...:IDENTICAL); run.log md5 ede50c27, 40 KW lines | shadow3/fold64_s1_d4_* |
| [2-net] generator run.log vs vvp run.log (iverilog -gspecify, same netlist_split.v + kwin_mon.v + tb, plusargs) | quadrec s1 d1 / varshift s1 d3 | byte-identical (md5 e76a830a / 721a4ad1; 20 KWIN each) | qr_d1_gen_vs_vvp.txt, vs_d3_gen_vs_vvp.txt |
| [2-net] generator KWIN lines vs trace38's vvp-dump calltrace (ctnets.py's nets, from a VCD of a vvp run) | quadrec s1 d1 / varshift s1 d3 | 20/20 calls EXACT each (req, done, window) | quadrec_s1_d1_gen_vs_dump.txt, varshift_s1_d3_gen_vs_dump.txt |
| KWIN lines, 3-net [wt2] vs 2-net monitor | quadrec s1 d1 | identical (the ack net and KWTAIL lines move no rise time) | shadow3/quadrec_s1_d1_run.log vs qr_d1_vvp_run.log |
| run-1 sums vs windows38.py (dump-derived, run 1) | quadrec d1 / varshift d3 / fold64 d4 | 2176.813 / 2699.948 / 3666.259 ns vs 2176.8 / 2699.9 / 3666.3 | shadow3/*_kwin.txt |
| NEG, window [2-net]: +7 ps on the 9 ICBUFs the request net fans out to | quadrec s1 d1 | 20/20 DIFF vs the dump (windows +14 ps) | quadrec_s1_d1_NEG_plus7ps_vs_dump.txt |
| NEG, tail [wt2]: +7 ps on the one ICBUF the ack net drives | quadrec s1 d1 | KWIN 0/20 differ, KWTAIL 20/20 differ (donef, tail, rtz +7 ps each) | quadrec_s1_d1_NEG_ack_plus7ps.txt |
| no perturbation [2-net]: same netlist without kwin_mon.v | quadrec s1 d1 | structure hash bc33e7d3c5203f57 = the chain-only generator's, delays.bin identical; run.log = monitored run.log minus its KWIN lines | quadrec_s1_d1_nomon_vs_mon.txt |
| no perturbation [wt2]: 3-net monitored generator vs no monitor | quadrec s1 d1 | same time steps (2862465) and sim time; +123 events (the monitor's own) | (gensim.err; numbers here) |

## 2. The figures on those routes (trace38 rungs, edge rungs, NOT ship: the method only)
Call-set sums over 10 vectors, ns; run 1 per vector; "per call" = one call's range.
| route | kernel window | with the bench's handshake | bench share | tail (done rise -> fall) | rtz (ack rise -> done fall) |
|---|---|---|---|---|---|
| quadrec s1 d1 | 2176.813 | 2640 | 463.2 (17.5 %) | 383.427 (32.9-47.9 per call) | 40.550 (4.05 per call) |
| varshift s1 d3 | 2699.948 | 3144 | 444.1 (14.1 %) | 365.184 (30.7-42.1 per call) | 41.132 (4.06-4.13 per call) |
| fold64 s1 d4 | 3666.259 | 4128 | 461.7 (11.2 %) | 359.031 (29.7-45.3 per call) | 16.980 (1.70 per call) |

## 3. Start-tests of the request body (task 177 = crcu8 s1 u4, validation; farm-like, JOBS=1, local; route rebuilt)
| tree | status | meas: kwin / bench-incl. / tail / rtz (ns) | SLOW_MAX: kwin / bench-incl. / tail / rtz (ns) | checks | wall / CPU |
|---|---|---|---|---|---|
| [wt3] | OK | 271.763 / 864 / 489.817 / 41.580 | 510.266 / 1008 / 436.750 / 83.016 | PASS 12/12 both corners, gs=SAME, lat_repro=same; KW lines = wt2's; result line `... gs=SAME kw_task=v2 kwin=271763 kwtail=489817/41580 sim=gensim gen=50388a0c84 ... nextpnr=8eb763d9512916cd sim_smax=gensim@f614bcd6/faithful/ea374ddf62+dirty shadow_smax=-` | 28.1 min / 13.0 CPU-min (busier node) |
| [wt2] | OK | 271.763 / 864 / 489.817 / 41.580 | 510.266 / 1008 / 436.750 / 83.016 | PASS 12/12 both corners, gs=SAME, lat_repro=same (864 = the record) | 18.2 min / 12.0 CPU-min |
| [2-net] | OK | 271.763 / 864 / - / - | 510.266 / 1008 / - / - | gs=SAME | 35.8 min / 14.7 CPU-min |
Files: starttest_177_wt3/ (result, task, kwin_*), starttest_177_wt2/, starttest_177_wt_2net/.

## 4. Consumers and the table maker
- ab_pair_ctl.py on two real finished A/Bs (divack_ab, so_ab; pre-kwin results): 28 + 16 pairs, every ratio and
  per-kernel geomean identical to the unpatched script, each pair labelled "bench" (ab_pair_ctl_regression.txt).
- suite_one.sh's lat block on real logs (quadrec's two shadow logs as two draws): = kwin_sum.py; prints
  `kwin=2176813 kwtail=383427/40550` after `|`; a draw without KWTAIL -> kwtail=NA(..), window ok; without KW lines or
  with one KWIN line cut -> kwin=NA(reason) (suite_one_lat_test.txt).
- edge_task.sh's kws(): the ship run's kwin.txt -> `kwin= kwtail=` tokens; missing file -> NA(no-kwin.txt).
- table38.py: rows without kwin -> the same numbers as before (headline 0.830, diagnostic 0.763) plus the new column;
  a mock with kwin = 0.7 x lat -> 0.581 (= 0.830 x 0.7).
- table_kw.py on 211 MOCK result.txt files (made-up numbers; NO-CHECK / NOT-SAME / NOT-TASKED / FALLBACK / shadow rows
  on purpose): per-kernel means checked by awk (binary_search 9561.4; fold64 2323.6 over 3 seeds; digitdiv + digitsum one
  row per seed 11137.7 over 4); tail and rtz per call = the mock's 0.3x / 0.1x. MOCK_table_kw.md, MOCK_ours_kw.tsv --
  NOT a measurement.
- kwin_sum.py: HANG batch, no monitor, req=none, KWIN after the last BENCHRES -> non-ok kwin_status and kwin=NA(why)
  each; no KWTAIL -> kwin_tail_status names the batches, kwtail=NA(why).
- pin38 after a local commit of kwin.patch on 50388a0c84: pin38_commit still finds ea374ddf62 (pin38_after_kwin.txt).

## NOT shown
- M11 stays inside the window: in looping calls the bench's request fall (+20.4 ns per call quadrec, +28.5 ns varshift
  remainder calls; trace38) is part of the kernel window. It makes ours slower; nothing subtracts it.
- The tail is this bench's: tail includes the bench's ack latency (~29-44 ns per call here); rtz is only the kernel's
  OUTPUT return to zero after the ack. The input side's return to zero is in the next window (M11), not in either.
  Neither is "done rise to the next call's possible start" for an environment that acks at once; rtz is the nearest.
- The bench-inclusive column is latmin x 12 (BENCHRES has no per-run latency): on a vector whose latmin != latmax it may
  be run 2's while the window is run 1's (lat_runs_differ counts them; 0 on every route here).
- No ship figure beyond the start-test's one task: the request (211 tasks) is a DRAFT, not filed; its time/mem are from
  the same routes' farm history, not from this path.
- share_test_2 (4 tasks): the generator refuses it; its kwin comes from switch_land's vvp fallback compiling kwin_mon.v.
  The vvp side's KW lines are shown (the shadows), the fallback path on that route is NOT (the start-test was stopped).
- No route ran under the generator's natural 1-in-20 shadow choice: every shadow here was forced.
- Dynamatic's host (HOST_DYN38): KW_ON 0 by construction; no Dynamatic run was repeated.
- collect38.sh / assemble_val.sh: key lists only; not run on real results. ffmem ab_judge / fof_judge / pm_judge /
  board_vs_pred / suite_table: run on mock lines only.
- trim / shrink tool result lines (trim_shrink) carry no kwin= token.
