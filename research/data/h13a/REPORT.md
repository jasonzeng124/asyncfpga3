# h13a: where Dynamatic's 1.88 goes (PROGRAM 13 a) -- helper h13a, first report 2026-12-24T20:36:49Z

**Question** (owner, PROGRAM 13 a): per kernel and loop, which cycles Dynamatic's MILP buffers remove relative to its
on-merges (om) baseline, and what ours must hold. Scope: the 36 kernels of the 4.2 geomean (gapbreak.tsv, ours_over_dyn42
present and CLEAN), each with its om front and its 4.2 pick (table_all.tsv md5 b564dbedb26f), cycles summed over the
staged call set. Nothing was routed, so no nextpnr was used. All numbers are cycles from dynamatic_est.py's cycle model
(with research/data/dynbuf/dynamatic_est_fifo.patch). Every per-loop count was then checked on Dynamatic's own exported
Verilog (see Checks).

## Method (keep/tools, `run_all.sh` reproduces everything in 81 s on 3 CPUs)
`loops.py` runs a staged design's export.mlir through the estimator's model. It adds a recorder that logs every channel
transfer, then measures, per call:
- An exact split of the call's cycles. A cycle belongs to the innermost loop one of whose back-edge intervals (the
  cycles between two firings of the header's control_merge) contains it. Otherwise it is out-of-loop: entry, exit, or
  code between loops.
- Per loop: the back edges; the cycles per iteration II; the ring registers RR (opaque slots, muli 4, div 35, BRAM read
  1 on the loop-carried cycle, counted over the blocks each iteration actually ran); and the static registers per
  iteration D = max(longest register path through the loop's every-iteration blocks, RR).

`table.py` splits each kernel's ln(om/pick) over its loops by cycles removed. For a loop, II = D x s / Fu exactly, with
Fu = max(1, D/II) (iterations in flight) and s = max(1, II/D) (cycles per iteration beyond D). That gives three classes:
- (i) fewer registers per iteration: ln(D_om/D_pick), of which on the ring alone: ln(RR_om/RR_pick).
- (ii) more iterations in flight: ln(Fu_pick/Fu_om).
- (iii) fewer stalls: ln(s_om/s_pick).
- (iv) out-of-loop cycles, plus the own cycles of outer loops whose time is mostly their inner loops.

Shares are log shares over the 36 kernels, as in gapbreak.

## Result (n = 36 kernels; sum of ln(om/pick) = 22.762; geomean 1.882)

| class | share of the 1.882 (log) | factor | range (depth convention -1 / +1) |
|---|---|---|---|
| (ii) more iterations in flight | **57.9 %** | 1.442 | 50.6 - 68.7 % |
| (i) fewer registers per iteration | 24.4 % (on the ring alone 11.6 %) | 1.166 | 15.1 - 24.4 % |
| (iv) out-of-loop (call entry / exit: 2-3 cycles cut per call) | 16.0 % | 1.106 | 16.2 % |
| (iii) fewer stalls | 1.5 % | 1.010 | 0.0 - 11.9 % |
| (iv) outer loops' own cycles | 0.2 % | 1.001 | |

- **All of (ii) is in census-YES kernels.** These are pipe phase 1's kernels with loads or multiplies off the
  recurrence; 12 of their loops are overlapped, and those carry (ii) = 13.12 of 13.18. The 19 census-YES kernels carry
  75.6 % of the log. Within that: (ii) 57.9 %, (i) 10.2 %, out-of-loop 5.5 %, stalls 1.7 %.
- **The 17 census-no kernels carry 24.4 %, and none of it comes from overlap.** It splits into:
  - fewer registers per iteration, 14.1 %: lfsrfind (ring 5 to 1), binary_search (3 to 1) and branchloop (3.6 to 1.2
    through the if-arm), minus while_loop_3, whose pick doubles its ring.
  - per-call entry and exit, 10.5 %: bit_count, fibcall, sqrtsub, varshift, iterative_division, xorshift, usqrt,
    xbingcd and collatz. Their om loops already run at II = 1, so the pick cuts only entry and exit cycles.
- **Om does not overlap iterations on the 8 memory loops with the big cuts** (Fu_om 1.00-1.12: dot2, memsum, gather,
  share_test_1/2, sumi3_mem, fir, edn_fir; crc32buf, loop_path and test_memory_18 are at 1.5-2.0; Little's-law
  occupancy of about 1.86 there is the control running ahead). The pick holds 2-10 iterations in flight there. On dot2, memsum, gather and share_test_1, Fu
  equals what the C predicts from the BRAM read (1) plus the muli chain (4) at II 1: 5, 5, 6 and 5.
- **What holds those iterations is the MILP's slack FIFOs** (causal counterfactual, `cf.py`).
  - Removing the picks' 48 FIFO_BREAK_NONE buffers (1-7 slots each) gives back 44.5 % of the log. Cutting them to one
    slot gives back 21.3 %.
  - Per loop, Fu falls from 5 to 1.7 without the FIFOs and to 2.5 with one slot (dot2; memsum, share_test_1 and
    sumi3_mem behave the same). On gather, Fu goes 6 to 1.7; on share_test_2, 10 to 2.2.

Per kernel (|share| >= 0.1 %; columns are % of the 36-kernel log; full table keep/data/kernels.tsv, per loop
keep/data/loops.tsv):

| kernel | om -> pick cycles | ratio | share | (i) | (ii) | (iii) | (iv) | census |
|---|---|---|---|---|---|---|---|---|
| share_test_2 | 2706 -> 330 | 0.122 | 9.2 | 0.0 | 9.2 | 0.0 | 0.1 | YES |
| share_test_1 | 11997 -> 2005 | 0.167 | 7.9 | 0.8 | 7.1 | 0.0 | 0.0 | YES |
| gather | 1371 -> 239 | 0.174 | 7.7 | 0.6 | 6.7 | 0.0 | 0.4 | YES |
| sumi3_mem | 16506 -> 3030 | 0.184 | 7.4 | 0.0 | 7.0 | 0.4 | 0.0 | YES |
| dot2 | 978 -> 194 | 0.198 | 7.1 | 0.7 | 6.1 | 0.0 | 0.4 | YES |
| memsum | 521 -> 107 | 0.205 | 7.0 | 0.7 | 5.9 | 0.0 | 0.4 | YES |
| lfsrfind | 587 -> 129 | 0.220 | 6.7 | 6.3 | 0.0 | 0.0 | 0.3 | no |
| fir | 7004 -> 2012 | 0.287 | 5.5 | -1.3 | 6.1 | 0.7 | 0.0 | YES |
| edn_fir | 70032 -> 20880 | 0.298 | 5.3 | -1.2 | 5.7 | 0.6 | 0.2 | YES |
| branchloop | 601 -> 207 | 0.344 | 4.7 | 4.3 | 0.0 | 0.0 | 0.4 | no |
| binary_search | 1653 -> 572 | 0.346 | 4.7 | 4.6 | 0.0 | -0.1 | 0.2 | no |
| test_memory_18 | 80 -> 36 | 0.450 | 3.5 | 0.2 | 1.4 | 0.0 | 1.9 | YES |
| loop_path | 337 -> 169 | 0.501 | 3.0 | 1.8 | 1.2 | 0.0 | 0.0 | YES |
| crc32buf | 2662 -> 1337 | 0.502 | 3.0 | 1.7 | 1.2 | 0.0 | 0.1 | YES |
| if_loop_2 | 1018 -> 516 | 0.507 | 3.0 | 2.9 | -0.0 | 0.0 | 0.1 | YES |
| if_loop_1 | 918 -> 466 | 0.508 | 3.0 | 2.9 | -0.0 | 0.0 | 0.1 | YES |
| bit_count | 68 -> 41 | 0.603 | 2.2 | 0.0 | 0.0 | 0.0 | 2.2 | no |
| fibcall | 132 -> 88 | 0.667 | 1.8 | 0.0 | 0.0 | 0.0 | 1.8 | no |
| sqrtsub | 84 -> 61 | 0.726 | 1.4 | 0.0 | 0.0 | 0.0 | 1.4 | no |
| test_memory_10 | 44 -> 32 | 0.727 | 1.4 | 0.0 | 0.0 | 0.0 | 1.4 | YES |
| varshift | 152 -> 116 | 0.763 | 1.2 | 0.0 | 0.0 | 0.0 | 1.2 | no |
| iterative_division | 195 -> 152 | 0.779 | 1.1 | 0.0 | 0.0 | 0.0 | 1.1 | no |
| xorshift | 330 -> 261 | 0.791 | 1.0 | 0.0 | 0.0 | 0.0 | 1.0 | no |
| usqrt | 140 -> 112 | 0.800 | 1.0 | 0.0 | 0.0 | 0.0 | 1.0 | no |
| nested_loop | 2419 -> 2013 | 0.832 | 0.8 | 0.7 | 0.1 | 0.0 | 0.0 | YES |
| test_memory_12 | 21 -> 18 | 0.857 | 0.7 | 0.0 | 0.0 | 0.0 | 0.7 | YES |
| xbingcd | 134 -> 121 | 0.903 | 0.4 | 0.0 | 0.0 | 0.0 | 0.4 | no |
| collatz | 243 -> 226 | 0.930 | 0.3 | 0.0 | 0.0 | 0.0 | 0.3 | no |
| collatz64 | 559 -> 541 | 0.968 | 0.1 | 0.0 | 0.0 | 0.0 | 0.1 | no |
| while_loop_3 | 86 -> 144 | 1.674 | -2.3 | -1.2 | 0.0 | 0.0 | -1.1 | no |

## Supplementary scope: the 17 other OK picks of table_all (not in the geomean; keep/data/supp)
These are rolled forms (fill, horner, image_resize, ipow, iterative_sqrt, mul_example, vector_rescale, video_filter),
validation kernels and WAITING kernels (countloop, countnegative, crcu8, digitsum, fold64, iir, matrix, ns_search,
prime). Sum ln = 11.676 (geomean 1.987).
- **Split:** (ii) 73.5 % (73.0-77.6 % over the depth convention), (i) 9.7 % (ring 7.3 %), out-of-loop 11.7 %, outer
  loops 5.2 %, stalls -0.1 %. C1-C7 PASS.
- **RTL:** 34/34 designs, 428 (call, loop) pairs, 0 differ.
- **Slack FIFOs:** removing them gives back 64.6 % of the log; cutting them to one slot gives back 38.7 %.
- **Iterations in flight:** Fu_pick on 6 loops is 4-10: matrix 8, mul_example 10, video_filter 7, vector_rescale 6,
  image_resize 4, iir 1.5. It falls to 1.0-2.6 without the FIFOs (mul_example 1.01, video_filter 1.17).
- **The same pattern as the 36, and stronger:** the overlap sits in the memory loops; ns_search (6.3 %) and
  countnegative (5.4 %) are registers per iteration; crcu8, countloop and fold64 are per-call entry and exit.

## What ours must hold (keep/data/hold.tsv; loops with Fu_pick >= 1.2)

| loop | iterations | II om -> pick | registers per iteration D_pick | **iterations in flight Fu_pick** | without FIFOs / 1-slot | pick's slots on the loop |
|---|---|---|---|---|---|---|
| share_test_2 h1 | 297 | 8.92 -> 1 | 10 | **10** | 2.2 / 3.4 | oehb7 tehb3 tfifo15 |
| gather h1 | 186 | 6.81 -> 1 | 6 | **6** | 1.7 / 2.6 | oehb5 tehb3 tfifo11 |
| test_memory_18 h1 | 8 | 3.50 -> 1 | 6 | **6** | 2.0 / 6.0 | oehb3 tehb2 tfifo7 |
| dot2 / memsum h1 | 154 / 81 | 5.8 -> 1 | 5 | **5** | 1.7 / 2.5 | oehb4-5 tehb3 tfifo8 |
| share_test_1 h1, h2 | 999 each | 6.0 -> 1 | 5 | **5** | 1.7 / 2.5 | oehb3-4 tehb3 tfifo7-8 |
| sumi3_mem h1 | 1497 | 10.98 -> 2 | 10 | **5** | 1.7 / 2.5 | oehb5 tehb6 tfifo11 |
| fir h1 | 998 | 6.99 -> 2 | 8 | **4** | 2.3 / 3.4 | oehb11 tehb9 tfifo5 |
| edn_fir inner h2 | 9600 | 6.91 -> 2 | 8 | **4** | 1.7 / 2.5 | oehb10 tehb14 tfifo8 |
| crc32buf h1, loop_path h1 | 1302, 166 | 2 -> 1 | 2 | **2** | 1.3, 1.0 / 2.0 | tfifo1 |

Today ours runs one iteration at a time: ring_min 3, one token per ring (phase 1). Ours / om = 0.952 (gapbreak).
- **(ii), factor 1.44 of the 1.88.** To take it, ours must keep Fu_pick iterations of the off-recurrence work (loads,
  muli chains) in flight on these 12 loops. That needs storage on the feed-forward paths about Fu_pick tokens deep,
  decoupled from the ring. This is 13 d's "slack on the work off the recurrence" and "loops that hold more than one
  iteration": in these loops they are one mechanism.
- **(i), 1.17.** Dynamatic removes clocked registers from an iteration (om's buffers on merges and paths). Ours has no
  such registers, so storage cannot take this part; it is our ring's own time (13 b / 13 c / 14).
- **Out-of-loop, 1.11.** This is per-call entry and exit latency, not storage.

## Checks (all can fail; each shown failing)
- **C1:** on all 72 designs, every call's cycles equal the staged est.txt.
  - N1: est figure +1 gives exit 1.
- **C2:** the sums equal table_all's om_cycles and pick_cycles.
- **C3:** the per-call split is exact.
- **C4:** om and pick have the same loops and, per call, the same header executions and back edges on all 36 kernels.
  - N2: a planted extra back edge makes C4 FAIL.
  - N3: two loops' records swapped makes C4 FAIL.
- **C5 and C7:** the class logs sum to each kernel's ln and to each loop's ln(II ratio).
- **C6:** innermost loops own exactly their intervals.
- **RTL:** `rtl_ii.py` is dyn_vsim.py plus a control_merge monitor, run on all 72 staged exports. Per call and per
  loop, header executions, back edges and interval cycles equal the model: 872 pairs, 0 differ. Three picks ran on the
  always_comb copy, as front_milp.sh does.
  - N4: model interval +1 gives exit 1.
- **Known case (`plant.py`):** one opaque register planted on collatz om's mux1 back edge. Cycles go up 193, which is
  exactly 1 per back edge (193 back edges). RR goes 1 to 2, D 1 to 2, and Fu stays 1.03. The PREDICTION's occupancy
  measure (Little's law timed from the header control_merge) reads 1.00 to 1.52 here, because the control runs ahead.
  So that measure misattributes, and the split above uses Fu = D/II instead.

## PREDICTION (keep/PREDICTION.txt, 20:09:10Z) outcomes
- **(ii) 50-70 %:** **MISSED by the stated method.** With Little's law from the header firing, (ii) is 33.9 %, (iii)
  38.3 % and (i) 11.6 %; the known case shows that measure is biased. It HELD by the identity split (57.9 %), but that
  split was chosen after the data.
- **(i) 20-40 %:** HELD (24.4 %).
- **(iii) 0-20 %:** HELD (1.5 %).
- **Out-of-loop 0-8 %:** MISSED (16.0 %).
- **F_pick 3-8 on memory loops:** PARTLY (9 of 12 loops; crc32buf and loop_path are 2, share_test_2 is 10).
- **Recurrence loops F 1.0-1.3:** HELD.
- **Kernels named for (i):** 7 of 11 wrong. fibcall, bit_count, varshift, sqrtsub, iterative_division, xorshift and
  usqrt gain only out-of-loop cycles; their om loops are already at II 1.
- **Decision rule:** (ii) >= 50 % fires the lever "loops holding more than one iteration plus slack off the recurrence".
  Under the stated method no rule fires; instead (iii) >= 30 % fires the slack-FIFO-first rule. The FIFO counterfactual
  shows these are the same storage here.

## Does NOT show
- **Model and RTL cycles, not silicon:** nothing synthesised or routed. The 1.043 period factor is not split here.
- **The (i)/(ii) boundary depends on the static depth's convention:** a ±1 register shift gives the ranges in the
  table.
- **Fu counts clocked iterations.** Ours' equivalent depth is (off-recurrence latency / our ring time), which needs our
  routed delays (13 c). It is not measured here.
- **One placement per kernel (the 4.2 pick).** The 8 WAITING kernels and iir / ns_search are not in the 36.
- **The counterfactuals are not Dynamatic placements:** the MILP was not re-run without FIFOs.
- **Out-of-loop includes the overlapped loops' drain after their last header firing.**
- **Side finding:** dynamatic_est.block_loops does not see one-block loops when a MILP buffer sits on the back edge. 7
  picks print "loops: {}" and no per-loop line in est.txt; cycles are unaffected. loops.py walks through buffers
  instead.

## Files (keep/, MANIFEST.txt)
- `h13a_tools.patch`: the new research/tools/h13a/, applies on origin/claude/research 6bf6cfc7608 (and d08458e9895).
  It needs research/data/dynbuf/dynamatic_est_fifo.patch applied to dynamatic_est.py; loops.py checks for it.
- `tools/` holds the same files.
- `data/` holds designs.tsv, loops.tsv, kernels.tsv, summary.txt, hold.tsv, cf.tsv, sensitivity.txt, rtl_check.txt,
  neg.txt, planted.txt, and json.tar.xz (all 72 + 72 counterfactual + known-case per-call JSONs).
- `data/supp/` holds the same tables for the supplementary 17 kernels.
- `tools/run_all.sh OUT` reproduces the 36 in 81 s; `OTHERS=1 run_all.sh OUT` reproduces the supplementary scope.
- PREDICTION.txt and PROGRESS.txt.

## For the main session
- Land the patch and data where you want them, e.g. research/tools/h13a and research/data/h13a. None of it touches a
  memo-key file.
- For 13 d, the per-loop storage targets are in hold.tsv. 58 % of the 1.88 is iterations in flight on 12 memory loops
  (Fu 2-10), held by slack FIFOs on their off-recurrence paths. The other 42 % is not storage: registers per iteration
  (24 %) and per-call entry and exit (16 %).
