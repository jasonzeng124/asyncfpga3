# Weekly review 2026-12-24, item 1k: three checks on Dynamatic's 4.2 figures (main, 2026-12-24)

The review (research/PROGRAM-HISTORY.md, section "2026-12-24 16:20", part 1 k) listed three things it had not checked:
"whether the wrapper's I/O rather than the kernel sets dyn_sta's period on fir / edn_fir / sumi3_mem (8-10 ns); how many
pins dyn_sta leaves out as combinational loops on the 4.2 routes; whether every MILP pick's cycle count is checked
against the C beyond the one-route simulation sample."

Inputs: research/data/dynbuf/table_all.tsv (md5 b564dbedb26f, the crpr_u picks of 27c0473c0da), cols_p2.tsv
(18331b66286f), cols_p2_pb.tsv (3de33a376fbc), cols_p1.tsv (b28513ce606e); the routes' own files on origin/claude/cluster
(results/<request>/<task>/{result.txt, sta_so_crpr.txt, sta_so_slow.txt}, 71 Dynamatic requests + dynbuf_pick2a,
extracted with git archive at 2026-12-24T19:1xZ); staged fronts under $SHARED/dyn38.

## (iii) Cycle counts: checked on every route, not only the sample

- The chain: pick.py's figure = cycles x P, cycles = placements.tsv's (the MILP body's `cycles_sum`, stage2.py). Every
  route of every placement, not only the GLS sample, runs build38.sh step 3: the zero-delay RTL run of wrapper + export
  + host, judged by judge38.py, which fails a call whose result differs from the C's (exp38.py) **or whose cycle count
  differs from est.txt's** for that call (judge38.py docstring and line 116). A failed judge stops build38.sh, and
  dynsta_route.sh then writes status NO-CHECK reason=REBUILD-FAILED (dynsta_route.sh:54), never OK. The farm's
  build.log shows the line, e.g. dynbuf_pick2a task 1: `rtl: JUDGE ... right=5 wrong_result=0 wrong_cycles=0 ... VERDICT PASS`.
- The missing link was placements.tsv's cycles vs est.txt. **cyc_check.py** sums est.txt's per-call cycles (judge38's own
  regex) in each pick's staged placement and in its on-merges front and compares with table_all.tsv's pick_cycles /
  om_cycles: **53 / 53 picks equal, on-merges equal on every pick that has one** (cyc_check.tsv). NEG: `--neg matrix`
  adds 1 cycle to one pick: exit 1.
- Not shown: the routed netlist's cycle count except on the GLS sample. For a synchronous circuit that meets its clock
  (the figure is its static sign-off period) the routed cycle count equals the RTL's; the GLS sample checks that.

## (ii) Combinational loops: dyn_sta leaves out 0 pins on every route

- dyn_sta.py sorts the timing graph topologically and leaves out every pin it cannot sort (on a loop or downstream of
  one; nextpnr's --ignore-loops rule) and prints the count ("unsorted pins N") in each route's sta_so_crpr.txt.
- **loops.py**: over the 4.2 picks' held-out routes (seeds 2-5; cols_p2 / cols_p2_pb / cols_p1 rows matched to their
  results by fasm_md5): **165 routes of 42 picks, unsorted pins 0 on every one** (loops.tsv). Over all 4970 Dynamatic
  routes with a sta_so_crpr.txt in these 72 requests: 0 on every one. The 11 picks with no held-out row yet (the 8
  WAITING kernels, countnegative, iterative_sqrt, prime, video_filter's moved picks) are not covered.
- NEG (test_dynsta_loop.sh): dyn_sta.py on a 4-cell SDF with a planted loop reports `capture analysed 1 of 2  unsorted
  pins 5`, and `2 of 2 ... 0` without the loop arc: PASS. So the count can be nonzero; on these routes it is not.
- What dyn_sta does not analyse: capture pins that no launching flop reaches (median 8.5 %, max 27.4 % of capture pins
  per route; the largest are the two port-B picks, single_loop 27.4 % and loop_path 24.6 %). These pins have no timed
  path at all (constant-driven or PS7-fed inputs), so they cannot set a period; which nets they are is not shown here.

## (i) Wrapper or kernel on fir / edn_fir / sumi3_mem

Method: local rebuilds of the picks' held-out routes (dynbuf_pickb rows, the farm's request file run in a fresh worktree
at bf1a342fa23 with KEEP_BUILD=1 so the routed JSON stays; nextpnr e5015ac1c00ecc25, patches 902edb1d502b), each checked
byte-equal to the farm's route by fasm_md5; then **crit_src.py** maps every element of the route's sign-off critical
path (sta_so_crpr.txt, the path the 4.2 figure's period comes from) to its RTL source through the routed JSON's src
attributes: the wrapper (dynsil_top.v: wrap38.py's RAMB18 memories, start / done / argument registers) or the kernel
(the Dynamatic export, v/*.v). An ABC LUT keeps only yosys's lut_map.v, so it is classified by the named net on the pin
the path uses (not its side inputs); dyn_sta.py prints only the tail of a long instance name, resolved by suffix and
connectivity where unique.

Seed 2 (crit_<kernel>_s2.txt; fasm equal to the farm's: fir 8d78580b3646, edn_fir 9d3475785ecb, sumi3_mem cad21725f092):
- fir s2 (sta_so_slow 8075 ps): launch an elastic FIFO register, three LUTs (elastic_fifo_inner, muli, tehb nets),
  capture a TEHB's CE: **kernel to kernel**. One LUT on the path also reads the wrapper's `bvalid` on a side input (A4);
  the path enters it at A1.
- edn_fir s2 (9718 ps): launch a dataless TEHB, LUTs, an adder's CARRY4 (addi.v), LUTs (edn_fir.v, tehb), capture
  **the wrapper's RAMB18 mem_array1_0** input pin: the kernel's own load-address path into its array's block RAM; no
  wrapper logic on the path (the last LUT's output is an edn_fir.v net driving the RAM pin).
- sumi3_mem s2 (9296 ps): launch a dataless TEHB, LUTs, an adder (addi.v), a wide LUT / MUXF7 tree (sumi3_mem.v nets),
  capture a TEHB register: **kernel to kernel**; 3 mux cells in the middle not resolved (their truncated names match
  several cells), between kernel-classified elements.

Seeds 3-5 (crit_<kernel>_s<seed>.txt; 9 more rebuilds, every fasm equal to the farm's cols_p2.tsv row: 12 / 12):

| kernel | seed | sta_so_slow ps | launch | capture | wrapper elements on the path |
|---|---|---|---|---|---|
| fir | 2 | 8075 | kernel (elastic FIFO) | kernel (TEHB CE) | 0 |
| fir | 3 | 7983 | kernel | kernel | 0 |
| fir | 4 | 8024 | array RAMB18 mem_idx_0 (DOADO) | kernel DSP48E1 (muli) | the RAM only |
| fir | 5 | 8076 | array RAMB18 mem_idx_0 (DOADO) | kernel DSP48E1 (muli) | the RAM only |
| edn_fir | 2 | 9718 | kernel (TEHB) | array RAMB18 mem_array1_0 | the RAM only |
| edn_fir | 3 | 9141 | kernel | kernel | 0 |
| edn_fir | 4 | 8790 | kernel (OEHB) | array RAMB18 mem_array1_0 | the RAM only |
| edn_fir | 5 | 8942 | kernel | kernel | 0 |
| sumi3_mem | 2 | 9296 | kernel | kernel | 0 |
| sumi3_mem | 3 | 9972 | kernel | kernel | 0 |
| sumi3_mem | 4 | 9800 | kernel | kernel | 0 |
| sumi3_mem | 5 | 8937 | kernel | kernel | 0 |

**Answer:** on 12 / 12 routes every logic element of the sign-off critical path is the kernel's; **no path goes through
the wrapper's start / done / argument logic.** 4 / 12 start or end at an array's RAMB18: the block RAM wrap38.py maps
the kernel's memory to (one-cycle read, DOA_REG 0 / DOB_REG 0, checked in the routed JSON: Dynamatic's memory interface
takes the load data one cycle after the address, so an output register would add a cycle). Those are the kernel's own
load-data (fir s4 / s5: RAM out -> 2 LUTs -> the multiplier) and load-address (edn_fir s2 / s4) paths; they include the
RAM's unregistered clock-to-out (fir s4: the path starts at 4354 ps at the RAM's DOADO10, against 2277 ps at fir s2's
slice-flop Q; both include their clock network's arrival, so the difference is not the RAM's clock-to-out alone).
They do not stand out: fir's RAM-launched seeds sign off at 8024 / 8076 ps, its kernel-to-kernel seeds at 8075 / 7983;
edn_fir's RAM-captured seeds at 9718 / 8790, its kernel ones at 9141 / 8942. So the wrapper's I/O does not set these
kernels' 8-10 ns periods; the RAM mapping is the one any FPGA build of these arrays would use, and whether Dynamatic's
own flow would map a 50-100-word array to distributed RAM instead is not tested here.
The classifier can report the wrapper (it does, for the 4 RAM endpoints, from dynsil_top.v's src), so its 0 on the
other elements is not a blind spot. Not shown: the second-worst paths (how far the next kernel-only path is on fir s4 / s5); other kernels' paths.
