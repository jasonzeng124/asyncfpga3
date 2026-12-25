# h13c: the logic floor, both sides (PROGRAM 13 (c)) -- REPORT v3 (2026-12-25T06:30:43Z)

Question (owner ~19:45Z 12-24): "how far are we from the logic limit (and how far is dynamatic)?"
Prediction first: keep/PREDICTION.txt (stamped 2026-12-24T20:18:27Z, before any floor number existed). This replaces
v2 (23:47Z, 105 routes): same model, now 20 kernels x 4 seeds x 2 sides. v1 (21:10Z) had 4 model bugs (below).

## Answer: 160 routes (ours 80 over 20 kernels, Dynamatic 80 over 20; 20 kernels on both sides)

F = sum over loops of (that side's routed loop-carried DATA path per iteration: logic cells + the routed wires
between them, prjxray SLOW_MAX, every storage element cut, no clk->Q / setup / latch / delay element / C-element /
handshake / clock) x (header executions over the suite call set, from that side's own fixture). time: ours = the
table's sign-off kernel window (kwin_smax, kernel_table v34.1b); Dynamatic = pick cycles x the route's
sta_so_crpr_u (gapbreak). Per kernel: mean over its 4 seeds (range); suite: geomean of the per-kernel means.


| | ours / F_ours | Dyn / F_dyn | F_ours / F_dyn | ours / Dyn |
|---|---|---|---|---|
| all kernels with that side (20 ours, 20 Dyn) | **5.79** (1.83-23.7, median 6.09) | **2.73** (1.18-11.7, median 2.05) | | |
| the 20 kernels on both sides | **5.79** | **2.73** | **0.95** (0.63-1.60) | 2.01 |
| with branch conditions in the floor (F_cond), all | 3.77 (1.69-15.8) | 2.17 (1.04-9.4) | | |
| with branch conditions, the 20 paired | 3.77 | 2.17 | | |


- **We sit 5.8x above our own routed data floor; Dynamatic sits 2.7x above its own.** The two floors are about the
  same logic (F_ours / F_dyn 0.95 geomean, 16/20 kernels within 0.7-1.5): the gap between the two circuits is
  overhead above the floor, not different logic.
- Counting the branch condition as part of the recurrence (what a circuit that does not speculate must wait for):
  3.8x vs 2.2x. The difference between the two rows is mostly three exit-test-bound loops (single_loop, nested_loop,
  loop_path): their exit test reads memory (a[i] + b[i], a[i] * b[i]) and the next index waits for it, so the data
  floor there is only the index increment. Their C asks for speculation (`#pragma DYN speculate`), but the Dynamatic
  builds measured here contain no speculator unit (the export keeps only the attribute).
- Suite rule (PREDICTION.txt): ours/F_ours 5.79 >= 1.5 x Dyn/F_dyn = 4.10, so our overhead above the floor is the
  larger part of the gap; with conditions in the floor too (3.77 >= 1.5 x 2.17 = 3.25).

### Per kernel (mean over 4 seeds, range in brackets; gapbreak columns beside)

| kernel | ours form / Dyn pick | n o/d | F_ours ns | ours / F_ours | F_dyn ns | Dyn / F_dyn | F_ours / F_dyn | ours / Dyn (gapbreak) | cycles / period ratio (gapbreak) | ours / F_ours_cond | Dyn / F_dyn_cond |
|---|---|---|---|---|---|---|---|---|---|---|---|
| collatz | p8 / p8:front_p8__fpga20_100 | 4/4 | 8640 (8200-9124) | **1.83** (1.80-1.86) | 9466 (9143-9804) | **1.18** (1.16-1.20) | 0.91 | 1.41 | 0.93 / 0.89 | 1.69 | 1.18 |
| crc32buf | x2 / x2:front_val__fpga20_16 | 4/4 | 14705 (14110-15440) | **3.90** (3.65-4.51) | 14022 (13693-14344) | **1.22** (1.17-1.25) | 1.05 | 3.37 | 0.50 / 0.71 | 3.14 | 1.22 |
| digitdiv | x2 / x2:front__fpl22_2 | 4/4 | 19890 (19626-20114) | **2.01** (1.98-2.09) | 27685 (27322-27872) | **2.58** (2.25-2.90) | 0.72 | 0.56 | 0.99 / 0.75 | 1.86 | 2.47 |
| dot2 | x2 / x2:front__fpga20_32 | 4/4 | 1098 (1063-1114) | **6.03** (5.88-6.23) | 1658 (1631-1676) | **1.60** (1.58-1.61) | 0.66 | 2.50 | 0.20 / 1.01 | 3.28 | 1.04 |
| fir | x2 / x2:front_v22__fpl22_4 | 4/4 | 8640 (8397-9191) | **6.89** (6.47-7.19) | 8651 (8351-8963) | **1.89** (1.82-1.96) | 1.00 | 3.64 | 0.29 / 0.65 | 6.07 | 1.89 |
| gather | x2 / x2:front__fpga20_8 | 4/4 | 1478 (1382-1539) | **8.85** (8.23-9.46) | 1945 (1851-2010) | **1.66** (1.60-1.74) | 0.76 | 4.05 | 0.17 / 0.92 | 4.92 | 1.66 |
| if_loop_2 | x2 / x2:front__fpga20_5 | 4/4 | 3958 (3653-4306) | **4.10** (3.81-4.28) | 5134 (4846-5425) | **1.54** (1.48-1.62) | 0.77 | 2.05 | 0.51 / 1.05 | 2.39 | 1.54 |
| loop_path | x2 / x2:front__fpga20_16+portb | 4/4 | 1209 (1164-1278) | **6.94** (6.59-7.35) | 962 (816-1053) | **4.10** (3.46-4.80) | 1.26 | 2.15 | 0.50 / 1.05 | 2.42 | 1.12 |
| memsum | x2 / x2:front__fpga20_6 | 4/4 | 620 (568-664) | **6.02** (5.48-6.59) | 849 (799-884) | **1.71** (1.62-1.75) | 0.73 | 2.56 | 0.21 / 0.95 | 3.38 | 1.71 |
| nested_loop | x2 / x2:front__fpga20_6 | 4/4 | 2652 (2588-2728) | **9.68** (9.47-10.02) | 2285 (2186-2464) | **10.31** (9.10-11.22) | 1.16 | 1.09 | 0.83 / 1.10 | 2.37 | 2.71 |
| quadrec | u8 / x4:front_u4 | 4/4 | 1961 (1919-1990) | **2.22** (2.14-2.26) | 1843 (1769-1897) | **1.64** (1.61-1.67) | 1.06 | 1.44 | 1.00 / 1.00 | 2.19 | 1.64 |
| share_test_1 | x2 / x2:front__fpl22_100 | 4/4 | 15200 (14542-15603) | **5.61** (5.46-5.83) | 13918 (12879-14737) | **1.72** (1.56-1.89) | 1.09 | 3.58 | 0.17 / 0.87 | 4.29 | 1.72 |
| share_test_2 | x2 / x2:front__fpl22_16 | 4/4 | 1458 (1358-1572) | **6.14** (5.19-7.68) | 2101 (1934-2418) | **2.22** (1.95-2.46) | 0.69 | 1.92 | 0.12 / 0.88 | 6.11 | 2.22 |
| single_loop | x2 / x2:front__fpga20_2+portb | 4/4 | 3740 (3450-4149) | **8.79** (7.89-9.57) | 2334 (2031-2924) | **11.68** (8.81-13.02) | 1.60 | 1.22 | 1.00 / 0.87 | 2.43 | 2.53 |
| sumi3_mem | x2 / x2:front_v22__fpl22_6 | 4/4 | 12920 (12116-13557) | **6.84** (6.46-7.30) | 10400 (9267-11080) | **2.81** (2.71-2.97) | 1.24 | 3.02 | 0.18 / 0.69 | 5.92 | 2.81 |
| test_memory_10 | x2 / x2:front_val__fpl22_100 | 4/4 | 67.8 (62.6-70.3) | **16.84** (15.97-18.05) | 108 (105-110) | **4.38** (4.24-4.51) | 0.63 | 2.41 | 0.73 / 1.01 | 9.31 | 4.38 |
| test_memory_12 | x2 / x2:front_val__fpl22_32 | 4/4 | 21.7 (20.0-23.9) | **21.64** (19.64-24.20) | 19.3 (13.4-26.5) | **9.38** (6.09-13.00) | 1.12 | 2.78 | 0.86 / 1.01 | 12.50 | 9.38 |
| test_memory_18 | x2 / x2:front_val__fpl22_64 | 4/4 | 63.1 (59.6-67.6) | **23.67** (22.13-25.29) | 50.5 (45.7-56.9) | **7.01** (6.28-7.65) | 1.25 | 4.23 | 0.45 / 1.01 | 15.80 | 7.01 |
| varshift | u4 / x4:front_u4__fpga20_32 | 4/4 | 2661 (2565-2765) | **2.11** (1.99-2.19) | 2680 (2564-2856) | **1.27** (1.24-1.30) | 0.99 | 1.65 | 0.76 / 1.14 | 2.10 | 1.27 |
| while_loop_3 | p8 / p8:front_p8__fpl22_2.5 | 4/4 | 396 (387-407) | **2.44** (2.35-2.48) | 484 (453-503) | **3.55** (3.53-3.56) | 0.82 | 0.56 | 1.67 / 0.47 | 2.33 | 3.55 |

"ours / Dyn (gapbreak)" is gapbreak.tsv's ours_over_dyn42 (the same times; it equals this table's time ratio).
"_cond": the floor with the branch-condition arcs added (side report; the data floor is the table's F). Seeds: ours =
the table's ours_seeds (rcache routes, or local board_rebuild "OK -- sdf <the table's>"); Dynamatic = the pick's
held-out seeds 2-5, rebuilt locally from the farm request bodies, every one FASM-EQUAL to the farm.

### Our critical cycle, split as the event graph splits it, beside our own floor (meas band, ps, mean over seeds)

| kernel | event-graph P | delay chain | data the chain covers | chain / its data | inter-wire | other | dominant loop F_iter | P / F_iter | P / F_iter_cond |
|---|---|---|---|---|---|---|---|---|---|
| collatz p8 | 37604 | 28834 (77 %) | 23014 | 1.25 | 5852 (16 %) | 2918 (8 %) | 22518 | 1.67 | 1.55 |
| crc32buf x2 | 33526 | 10735 (32 %) | 6347 | 1.69 | 11331 (34 %) | 11460 (34 %) | 5747 | 5.84 | 4.57 |
| digitdiv x2 | 121140 | 112123 (93 %) | 71412 | 1.57 | 7604 (6 %) | 1412 (1 %) | 66565 | 1.82 | 1.69 |
| dot2 x2 | 21004 | 6771 (32 %) | 4182 | 1.62 | 7562 (36 %) | 6670 (32 %) | 3569 | 5.89 | 3.18 |
| fir x2 | 62102 | 20700 (33 %) | 14780 | 1.40 | 14060 (23 %) | 27342 (44 %) | 4565 | 13.64 | 11.95 |
| gather x2 | 34175 | 2179 (6 %) | 1170 | 1.86 | 8252 (24 %) | 23744 (69 %) | 4045 | 8.45 | 4.78 |
| if_loop_2 x2 | 33390 | 12928 (39 %) | 10276 | 1.26 | 10904 (33 %) | 9559 (29 %) | 4216 | 7.94 | 4.65 |
| loop_path x2 | 25926 | 10185 (39 %) | 8411 | 1.21 | 7505 (29 %) | 8236 (32 %) | 3812 | 6.80 | 2.40 |
| memsum x2 | 38441 | 16606 (43 %) | 11299 | 1.47 | 12210 (32 %) | 9625 (25 %) | 3771 | 10.19 | 5.65 |
| nested_loop x2 | 33062 | 15952 (48 %) | 12431 | 1.28 | 8612 (26 %) | 8498 (26 %) | 3516 | 9.41 | 2.21 |
| quadrec u8 | 34534 | 24603 (71 %) | 21275 | 1.16 | 6544 (19 %) | 3386 (10 %) | 22584 | 1.53 | 1.53 |
| share_test_1 x2 | 38179 | 15626 (41 %) | 11778 | 1.33 | 10588 (28 %) | 11964 (31 %) | 4115 | 9.30 | 7.52 |
| share_test_2 x2 | 30082 | 18610 (62 %) | 15411 | 1.21 | 6186 (21 %) | 5286 (18 %) | 5065 | 5.98 | 5.97 |
| single_loop x2 | 33736 | 16682 (49 %) | 12542 | 1.33 | 8793 (26 %) | 8260 (24 %) | 4104 | 8.30 | 2.25 |
| sumi3_mem x2 | 60976 | 23548 (39 %) | 14775 | 1.59 | 12959 (21 %) | 24469 (40 %) | 4539 | 13.47 | 11.87 |
| varshift u4 | 26663 | 15101 (57 %) | 13370 | 1.13 | 8180 (31 %) | 3383 (13 %) | 14751 | 1.81 | 1.81 |

"Data the chain covers" = the longest storage-to-storage path through the chained unit's own logic cells, same SDF and
band as the event graph (LUT/routing 0.2305, CARRY4 0.365, F7 0.32, RAMB 0.30, FF 0.40). Event graphs exist for 28 of
the 36 table kernels (none for p8 / su routes: while_loop_3, test_memory_10/12). Over all 28 farm graphs
(keep/evsplit_all.tsv): chain 48.5 %, inter-wire 26.0 %, other 23.7 % of the cycle (medians). countloop s4 x4 (the
brief's example) is 7.1 / 7.7 / 2.7 of 17.5 ns.

## Reading (decision rule of PREDICTION.txt, per kernel)

- **(a) the floor far below both sides, 13 (d): single_loop, nested_loop, loop_path, test_memory_10/12/18,
  sumi3_mem.** single_loop / nested_loop / loop_path are exit-test bound (above): with the condition in the floor
  single_loop and nested_loop sit at 2.4-2.7x on both sides (loop_path: ours 2.42, Dyn 1.12), and ours / Dyn is
  1.1-1.2 on the first two. The lever is speculation on the exit test, for both sides. test_memory_10/12/18 run 2-3
  iterations per call: their time is per-call latency (entry, memory, exit), which a loop-carried floor does not
  contain; ours 17-24x, Dyn 4-9x. Lever: overlapped calls / latency, 13 (d). sumi3_mem: ours 6.8x, Dyn 2.8x (a
  1500-iteration accumulate whose cycle is 40 % "other" on our side).
- **(b) we sit far above our own floor, overheads 2 / 11 / 14 first: crc32buf, dot2, fir, gather, if_loop_2, memsum,
  share_test_1, share_test_2** (ours 3.9-8.8x, Dynamatic 1.2-2.2x), **and collatz, varshift** (below). The first
  eight are short recurrences (an index increment, an accumulate, a table step: 3.6-5.7 ns of data per iteration at
  the measured band) inside a 21-62 ns event-graph cycle. Inter-wire + other are 38-94 % of that cycle (gather 94 %,
  share_test_2 38 %) and the chain is 1.21-1.86x the data it covers. So the distance is the handshake (control
  routing, control cells: item 14, the decoupled controller) plus delay-line margin (item 2). collatz and varshift
  are long recurrences (22.5 / 14.8 ns per iteration) where we are only 1.8x / 2.1x our floor, but Dynamatic is at
  1.18x / 1.27x; there the chain is 77 % / 57 % of our cycle at 1.25x / 1.13x its data: the chained path IS the
  floor, so item 11 (synthesis depth) lowers the floor itself.
- **(c) neither: digitdiv, quadrec, while_loop_3.** Long data recurrences (divide step, quadratic recurrence,
  i * i): both sides within 1.6-3.6x of their floors, F_ours / F_dyn 0.72-1.06, and ours beats Dynamatic on two
  (digitdiv, while_loop_3: ours / Dyn 0.56). Ours is 2.0-2.4x its floor; the chain is 71-93 % of our cycle at
  1.16-1.57x its data (digitdiv, quadrec; while_loop_3 has no event graph).
- So: we are closest to our floor (1.8-2.4x) on long recurrences (collatz, varshift, digitdiv, quadrec,
  while_loop_3) and farthest (3.9-8.8x, leaving out the per-call-latency kernels) on short ones, where a fixed
  handshake cost per iteration dominates. Dynamatic's distance does not grow on short recurrences (1.2-2.2x): a
  clocked pipeline's per-iteration cost is one period, which its picks set near the recurrence.

## Predictions scored (keep/PREDICTION.txt; written before any number)

- P1 geomean ours/F_ours 3.0-6.0 (central 4.0): 5.79 (20 kernels): inside, near the top.
- P2 Dyn/F_dyn 1.5-3.0 (central 2.2): 2.73: inside (single_loop 11.7, nested_loop 10.3, test_memory_12 9.4 pull it
  up; with conditions in the floor 2.17).
- P3 data 25-45 % of our event-graph cycle: median 14 % (16 kernels with a graph, 7-65 %): OUTSIDE, low. Only the
  long recurrences are inside or above (quadrec 65 %, collatz 60 %, varshift 55 %, digitdiv 55 %); the short ones
  are 7-17 %. Chain 1.3-2.0x the data it covers: median 1.33 (1.13-1.86), 9 of 16 inside.
- P4 F_ours/F_dyn per kernel 0.7-1.5: 16 of 20 (dot2 0.66, share_test_2 0.69, test_memory_10 0.63, single_loop
  1.60 out); geomean 0.8-1.25: 0.95, inside.
- P5 Dynamatic's floor 40-80 % of its time: 9 of 20 inside (dot2, fir, gather, if_loop_2, memsum, quadrec,
  share_test_1, share_test_2, varshift: 45-79 %); collatz and crc32buf above (85 %, 82 %); digitdiv 39 %, sumi3_mem
  36 %, while_loop_3 28 %, and the exit-test-bound loops and test_memory_* 9-24 % below. The misses below are what a
  data floor cannot see (conditions, per-call latency).

## The model, and what changed since v1

One tool (keep/scripts/floor.py) runs on both sides' routed JSON + SDF; its docstring is the full model. Since v1:
1. **Dynamatic's clocked DSPs were dead ends** (my bug, not prjxray's: the SDF launch / setup keys of a DSP whose
   name carries '\' and '/' were not normalised). Every path through a multiplier was lost. Fixed: while_loop_3's
   Dynamatic floor 303 -> 484 ns (v1's Dyn/F_dyn 5.68 -> 3.55); nested_loop's inner loop gained its multiply.
   prjxray's CLK->P (434 ps with PREG, 4.0-4.2 ns without) is fine. DSP sinks are its data pins only; a clocked
   DSP counts CLK->P less the design's smallest DSP clock-to-out.
2. **RAM reads were not in any loop**, so loaded recurrences (table lookups, loaded exit tests) were lost. Fixed:
   RAMs and memory-controller registers are transits, composed into arcs between the loop's own groups (tokens add,
   each transit once); a RAM's sinks are its address pins only (a write never closes a recurrence here).
3. **Dynamatic TEHB data registers were stages**; unstalled, data passes the bypass mux, so they double-counted
   wire. Fixed: transparent (crc32buf 12988 -> 10925 ps per iteration; its F had exceeded its time on 2 of 3 seeds).
4. **Branch conditions leaked into Dynamatic's data floor**: yosys absorbs condition -> control_merge index -> mux
   select into LUTs, so loop_path's "recurrence" chained a load -> exit test -> next address three times (73.3 ns
   per iteration against a 23.7 ns period: check B caught it). Fixed: on Dynamatic, an arc that no DATA-only MLIR
   path connects (none through a cond_br condition or a mux select) is a condition path, reported in F_cond, not F
   (loop_path 73.3 -> 5.8 ns data, 22.2 ns with the condition = its 23.0 ns sta_smax; nested_loop inner loop 21.0 ->
   5.4 / 21.0). Ours needs no such test: the netlist cuts the condition at the steer's select.
- Unchanged: tokens by header-mux pin crossings; where a Dynamatic header mux has no pins, the MLIR decides
  (forward-impossible -> crossed; ambiguous -> crossed in loops with a pinless mux, to stay a lower bound).

## Checks (all pass on all 160 routes) and negative controls (each fails when it should)

- A: every arc of each critical cycle (each leg of a composed arc) <= the longest routed path between the same pins
  (steers passable). B: F <= time on every route (0 failures of 160). C: every header mux with pins is crossed by a
  1-token path. D (Dynamatic): every cycle arc / leg <= the route's dyn_sta sta_smax. Tokens = 1.
- Planted +1000 ps on the heaviest arc: A FAILS on both sides (ours varshift s2 23672 > 22672; Dyn 27938 > 26938).
- Dropped group (ours ulink_n57 / Dyn buffer2_outs): C FAILS, F 25448 -> 8108 / 26938 -> 15987.
- Header executions x10 / x20 / x50: B FAILS on 139 / 153 / 160 of 160 routes.
- Sensitivity, ambiguous paths forward (--amb-fwd): only collatz moves (Dynamatic F 9466 -> 18697 ns), and then F
  exceeds the time on all 4 seeds (0.59-0.61): the default is the one that stays a lower bound (run on the 105
  routes of v2; the model has not changed since).
- A from-scratch re-floor of all 160 routes at the end (2026-12-25 06:29Z) gave the same F, F_cond, time and checks
  on every route as the incremental runs; only the listed order of the arcs of tied condition cycles (arcs_cond in the
  JSON) changes from run to run (Python set order), never a number.

## Provenance

- Ours: nextpnr m11 2dc4edc13efbf58f (collatz, quadrec, varshift, while_loop_3, test_memory_12; 1 of 4 fir; share_test_2 s2)
  and a21 e5015ac1c00ecc25 (the rest), per route in keep/floor_routes.tsv (column nextpnr = the farm route's).
  Routes from $SHARED/rcache (the farm's table routes, rebuilt and cached by board_rebuild, which refuses any sdf
  but the table's) or rebuilt here: 36 local board_rebuild runs, every one "OK -- sdf <the table's sdf>"
  (keep/logs/ours_rebuild_lanes.log).
- Dynamatic: a21 e5015ac1c00ecc25 on every route; toolchain.sh a21 rc 0 (keep/logs/toolchain_a21.txt); 80 of 80
  local rebuilds FASM-EQUAL to the farm's fasm_md5 (keep/logs/dyn_rebuild.log).
- Header executions: ours = mkfreq.py on our fixture at analysis checkout fa0ea550805 (identical to milp_in on 30 of
  33 kernels; binary_search, share_test_2, xbingcd differ, each side uses its own); Dynamatic = its milp_in
  freq_vec.csv.

## What it does not show

- Memory-carried recurrences (a store read back by a later load) are not in F; F is a lower bound there.
- Per-call latency (entry, memory, exit, pipeline fill) is not in F: kernels with few iterations per call
  (test_memory_10/12; partly nested_loop, single_loop) read far above any loop floor.
- Each side's own form (quadrec: ours u8, Dynamatic x4); F_ours / F_dyn compares two forms' logic, not one form.
- One corner (SLOW_MAX) for F; the split is at the measured band. No board measurement, no GLS here.
- TEHB transparency and latch cuts are the unstalled approximation; Dynamatic's F_cond counts the condition up to
  the cond_br pin (a lower bound of condition -> register enable).
- 20 of the 36 table kernels (chosen by what the farm and rcache had, then completed to 4 seeds a side): not a
  random sample; the 16 others (binary_search, bit_count, branchloop, collatz64, edn_fir, fibcall, if_convert,
  if_loop_1, if_loop_3, iterative_division, lfsrfind, sqrtsub, twoloops, usqrt, xbingcd, xorshift: most p8 / u4 /
  u8 forms) are in the farm drafts.

## Files ($SHARED/helpers/h13c/keep/)

floor_table.tsv (per kernel, all columns incl. gapbreak's), floor_routes.tsv (per route: F, time, checks, loops,
nextpnr, md5), floor_loops.tsv (per loop), reading.txt, evsplit_all.tsv (farm split, 28 kernels), out/ (every
floor.py dump), neg/ (negative controls), sens/ (--amb-fwd), scripts/ (floor.py = the tool, its docstring = the
model; agg.py, collect.py, reading.py, mdtable.py, runfloors.py, refresh.sh, run_all.sh, addroutes.py, mkroutes.py, mkspec.sh,
rebuild.sh, lanes.sh, dynrb.sh, mkfreq_all.sh, mkpatch.sh), draft/ (floor13c_o.sh, floor13c_d.sh: NOT filed),
h13c_repo.patch (research/tools/h13c/: floor, agg, collect, reading, mdtable; research/data/h13c/: the drafts' inputs and the result tables; git apply
--check OK at origin/claude/research 977874b0bf2), logs/, PREDICTION.txt, PROGRESS.txt, MANIFEST.txt.

## What the main session must do

1. Commit keep/h13c_repo.patch (new files only: research/tools/h13c/, research/data/h13c/).
2. For the suite-wide number: file keep/draft/floor13c_o.sh as two requests (rows 1-52 at 16G / 240 min; u8 rows
   53-64 at 32G / 720 min) and floor13c_d.sh as two (rows 1-60 at 16G / 100 min; dynbuf_picka rows 61-64
   at 32G). Each start-tested locally on one row (above); the rebuild steps inside them ran locally on every route
   here. Collect with research/tools/h13c/collect.py then agg.py (collect.py's docstring; tested end to end on
   those rows: it reproduces h13c's local numbers).
3. The finding for items 2 / 11 / 14: on short recurrences we pay 3.9-8.8x our floor and the cycle is mostly handshake
   (inter-wire + other); on long ones 1.8-2.4x, mostly chain. On exit-test-bound loops both sides need speculation,
   and the Dynamatic builds here have none.
