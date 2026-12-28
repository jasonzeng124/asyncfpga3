# The held switch chain at HEAD d8b4c087c4 (helper genbar, 2026-12-22 22:0x UTC): applies unchanged, no re-cut needed

Chain = research/data/speed/held/CHAIN_recut.md's six re-cut patches (re-cut at 58f809b309, re-checked at ce1dacd0f9 16:52Z).
HEAD has moved 26 commits since ce1dacd0f9 (storeonly landing de379f3545, A111 003638fb16, frontend samecond 261599b51f,
journal / requests / data). Worktree /tmp/bot/tmp/genbar/wtc (detached d8b4c087c4), nothing committed.

## Apply (git apply --index, in order; the same on a scratch index): every step OK
| # | patch | md5 (= re-cut) | sha256 (16) | files | tree after it, at d8b4c087c4 |
|---|---|---|---|---|---|
| 1 | switch/gensim_switch.patch | 5b2ed403445e90984fb045a4b4e800c7 | ff3dfec5f4699a43 | 15 | d689ef8ee92110459beceadd2f837293af51e850 |
| 2 | switch/repin/repin.patch | 2c83a8b40e70c72143c00fef39e23411 | 114f534794140cc4 | 11 | 06003740a62d89e0df2256aa548478a1e9818e60 |
| 3 | gen_vcd.patch | b83abb30260a4917c85a31a13deac814 | 32b6e1839db6f505 | 119 | 932ba8562801fd83af59ebc50f2bd8ec0e2625d0 |
| 4 | gen_annot/gen_annot.patch | 9b76eebf1afb868aa1d401493b667145 | 8707ce0b21062bd4 | 30 | d52bdc6b51628b2e4ee4a3c543425eea44653026 |
| 5 | gen_annot/gen_annot_repin.patch | 600a3245542f9f1b613f8f586650cfb6 | e1c65dd8b373b6cb | 1 | 9891bb312c4bebd471589c4a4b599715e830d2dc |
| 6 | earlystop/earlystop.patch | 53f6e7c4f214c049b919a25fcd2a2788 | c4eaeeebfa3a2cfd | 10 | **b62e264d7ea03912c75c4a82a1894b922d6656dd** |
(gen_annot.patch prints git's trailing-whitespace warnings on its evidence text, as before; it applies.) switch/patches.sha256 and
repin/repin.sha256 at HEAD already carry the re-cut sha256s (ff3dfec5..., 114f5347...).
- **No re-cut needed, and none made.** No commit since ce1dacd0f9 touches any of the chain's 175 files: for each of the
  942 files changed ce1dacd0f9..HEAD, its blob after the chain at HEAD = its blob at HEAD, and after the chain at
  ce1dacd0f9 = its blob at ce1dacd0f9 (0 exceptions). So the chain's result at HEAD = the re-cut's result + HEAD's own
  commits, file for file.
- Memo-key subtrees after the chain at HEAD = CHAIN_recut.md's: research/tools/eventgraph 0395071571, cells/gls 57c2c91a99,
  research/tools/dyn38 b2786ad715, research/tools/suite c270d8499c, research/tools/ouredge aec744ca0e, research/tools/corner
  672f40818d, research/tools/dyn38c 4b26a48b. research/data/speed/gen 163e00cf (re-cut's b5f704c3 + HEAD's suite/ data:
  routes_x2.tsv, ref2/, x2/). Nothing under research/tools, cells or the generator's own files changed ce1dacd0f9..HEAD.
- Generator after the chain: gs-style gen_md5 aadbb125 (= chaincut's e2e), dg-style 81c0ba4c; HEAD's is 195dfdd5 /
  48771fde (the bar campaign's). The chain adds 448 / removes 25 lines in bench.c, bench_dyn.c, gen_sim.py, rt.c, rt_ext.c
  (gen_vcd + earlystop).

## The chain's own checks, re-run on the HEAD-based chain tree (outputs keep/evidence/chain/)
- Syntax: bash -n on all 55 touched .sh, compile() on all 13 touched .py: 0 failures (= chaincut's 55 / 13 / 0).
- gs_task.sh v2 negative controls (chaincut/scripts/negctl_v2.sh -> x2/tools/cmpstep_v2.sh on the chain's gs_task.sh,
  verdict code cut from the chain's bench_gate.sh; inputs /tmp/bot/tmp/gsx/cl/results): 38 / 38 as-expected, summary.tsv
  BYTE-IDENTICAL to research/data/speed/gen/suite/x2/evidence/negctl_v2/summary.tsv (4 min 26 s).
- dg_task.sh v2 negative controls (chaincut/scripts/negctl_dg.sh, v1 and v2 columns): 16 as-expected + 1 documented limit,
  summary.tsv BYTE-IDENTICAL to suite/dyn/v2/negctl_dg/summary.tsv and to chaincut's evidence/negctl_dg/summary.tsv.
- pin38 (tools/chain/pin_checks_head.sh = chaincut's with the HEAD-based trees): each stage's pin38.sh accepts its own tree
  only and refuses 8acc13adfc, d8b4c087c4 and the other stages; on N6 the three one-value-off negatives are REFUSED. The
  pin values are the re-cut's: N2 PIN38_DYN38 2744ccba93 / GEN c30c6bdca5ebe829 / TAG g47e4e62e; N5 60592854c5 /
  35dfb3e139c80512 / gdb6ba9fb; **N6 (landing): PIN38_DYN38=b2786ad715ffbebdc71920098851a8f302e3764d
  PIN38_GLS=57c2c91a99d3f5a46f7b4cfb76dcba3710b39343 PIN38_GEN=ec32884a1133f3f5 PIN38_NEXTPNR=6e5d224472232d5d
  PIN38_TAG=g481dfbbf**. The ok / REFUSED pattern equals chaincut's pin_checks.txt line for line.
- gen_annot's 30 injected defects (copies of /tmp/bot/tmp/gen_annot/{neg,negs}, the chain's annot_gate.py): output
  IDENTICAL to chaincut's annot_negfinal_recut.txt (generator gate FAIL 30 / 30; stored iverilog gate lines as recorded).
- earlystop, Dynamatic (xbingcd s1 x2, 8035 ps, META 0; binary rebuilt by the chain's gensim.sh, key
  ad643b5f5ea688e4_353a6a762e2c): N1 "VERDICT GENSIM-FAILED stop rule" (judge38 rc 2), N1b VERDICT FAIL, N2 PASS 13/13
  with the log == the recorded run's after path normalisation: output IDENTICAL to chaincut's es_neg_dyn (paths normalised).
- earlystop, ours (quadrec s4 x8 d6 META 0, copies of the earlystop helper's rung; binary rebuilt by the chain's gensim.sh,
  structure badfccbdd334cbdd): N1 (a wrong stop table) "GENSIM-FAILED stop rule" bench_gate verdict rc 3; N1b (guard out)
  "FAIL 1/10 cycles 22"; N2 (the real table) "PASS 10/10 cycles 512" with run.log == the recorded run's after path
  normalisation. Output identical to chaincut's es_neg_ours except cmp's byte offset of the first (path) difference
  (11 vs 61: the checkout path's length). 5 min 34 s CPU.
- End to end, Dynamatic (tools/chain/job_dg_head.sh; keep/evidence/e2e/dg_a136*): dg_task.sh v2 part a 136 = lfsrfind s1 x2
  (ref dynedge38_v20s_c/5) on the chain tree at HEAD (b62e264d), nextpnr 6e5d224472232d5d (toolchain.sh rc 0), JOBS=1:
  status=SAME rows 30/30 rowset same, edge same, flip same, fresh vvp 2/2 (image compiled by the switch's block: note
  present), trace IDENTICAL over 8064 nets (515591 changes a side), GENANNOT DONE 0 refused; gen_md5 81c0ba4c (= chaincut's);
  237 s wall, maxrss 1.8 GB. Same status line as chaincut's at 58f809b309 except gen=.
- End to end, ours (tools/chain/job_gs_head.sh; keep/evidence/e2e/gs_mul1*): gs_task.sh v2 on mul_example s1 x2
  (ref ref2/mul_example_s1_x2.ref) on the chain tree at HEAD (b62e264d), nextpnr 8eb763d9512916cd (npnr_a18), J 1:
  status=SAME level=full runs=5/5 differ=0 refused=0 failed=0 toolfail=0, edge_same=yes (EDGE ke, first_fail ke1,
  lat_ship 3348 / lat_edge 3132, as the reference), traces 2/2 IDENTICAL (ship and ke1 [0, 3 us]), gen_md5 aadbb125
  (gs_task.sh's definition = chaincut's e2e), faithful, -O1. 3493 s wall (rebuild 1279 s), maxrss 1.16 GB.

## NOT shown
- No commit, so pin38_commit / pin38_show (they walk commits) were not run; the re-pinned Dynamatic bodies' resume path
  (vdynr.sh / job_dyn.sh) by syntax only, as chaincut.
- The checks are the chain's own; none runs the 137 + 77 bar routes on the chain's generator aadbb125.
