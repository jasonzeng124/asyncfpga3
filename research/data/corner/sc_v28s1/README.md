# sc_v28s1: the corner sanity check on flow v28's 38 seed-1 routes (research/cluster/requests/sc_v28s1.sh)

splitcorner.sh on research/data/suite/board/v28/*_s1.spec (sc_v28s1_list.txt), filed at 1edae174e0, nextpnr npnr_a18
8eb763d9512916cd, points slow (x 1.0, lines 0.854) and fast (x 0.046, lines 0.0). rows.tsv: one row per route, in task
order (the farm's rows as they are).

**Result: 38 / 38 rebuilt to their spec's sdf; 37 / 38 PASS at both points on the farm; share_test_1 s1's slow point
FAILs in gsplit and PASSES on the whole netlist** (below). Runts 0 / 0 / 0 on all 76 points. The rebuilds' trimmed fasm
md5s equal bp_v28s1's on every kernel (two independent rebuilds per route), and are the specs' FASM= values.

| prediction (header, written before filing) | result |
|---|---|
| 38 / 38 rebuilt to their spec's sdf | 38 / 38 |
| PASS at both points, EQUIVALENT, on all 38 | 37 / 38 on the farm's gsplit verdict; **38 / 38 with share_test_1 s1's slow point judged on the whole netlist** |
| runts 0 / 0 / 0 on all but at most 2 memory routes | 0 on all 76 points |

- **share_test_1 s1, slow:** gsplit FAIL 0/1, cycles 14094, "o_req transient (hold_fallback)": both calls completed,
  odata ff0c25b4 = the C's, memories EQUIVALENT, mism_st 6 (bit 2 = hold_fallback, the bench caught an o_req edge and
  never its level). Reproduced locally to the cycle (task 28 at 1edae174e0). research/tools/corner/whole_rejudge.sh on
  the same point (env/netlist_baked.v, same band, vectors, runt monitor): **PASS 1/1 at 12 ns** (6788 cycles per call)
  **and at 24 ns** (3396), mism_st 2, runts 0. The third slow-point gsplit divergence (ipow s1 under back-pressure,
  image_resize s1 in sc_v26s1). Audit T261 Q5 CONFIRMED it by a trace (gsplit's bench_o_ack set in a state its RTL
  never reaches; the kernel's latency identical to the ps) and a negative control the whole netlist catches. All 38
  slow points re-judged on the whole netlist: research/data/corner/sc_v28s1w (38 / 38 PASS).
- **video_filter s1, fast:** PASS 1/1, but x on 2 of 1577 nets (chan, ulink_n86__11.uack.chain.g[1]): a constant
  source's link (n86), the same net family as v22's video_filter s1 start-up x's (research/data/corner/sc_v22s1r_vf:
  x before ps7_bench raises aresetn). Not timed here.

What it does not show: seeds 2-4 at the corners (seed 1 only, as every sc); within-die scatter (the 10 % derate stands
in for it); silicon (BOARD-QUEUE item 73).
