# am_scan: where rule A'm binds, and where formal A103's divider-ack shape sizes a line (helper amscan, 2026-12-22)

Written by the research agent from the helper's final message (the helper's harness refused a REPORT file; its STATE
file said FINISHED 03:58 UTC). Every build read is nextpnr 8eb763d9512916cd (npnr_a18). A measurement of where a proven
false path WOULD matter; nothing here shortens a delay.

## Scanned
235 shipped routes: 125 headline routes (the farm's own builds), 27 local p8 routes read through their x2 proxies
(tripcut_a), 23 u8m, 60 validation. The farm's lines_* files equal the final sizer round's lines.tsv on the 5 routes
checked. The farm records only the binding rule per line, not which link an A'm row launches from. 35 routes have no
recorded critical cycle (test_memory_*, fibcall, bit_count, crcu8, usqrt, ns_search, ipow, iterative_sqrt, some
proxies): only their line delays are used.

## Where A'm rows launch
- 1652 lines are A'm-bound; only 4 are >= 10 ns: if_loop_3's UMUX3, seeds 1-4 (111-122 ns). The next longest is 3.8 ns.
- Full rule reports on 6 routes (5 rebuilt earlier by other helpers + branchloop s3 rebuilt here, sdf f85c9d49 = spec,
  sizer rounds = the farm's): all 122 binding A'm rows start at a data input's own link and cross one latch, 0.8-2.5 ns:
  real data paths, not laps.

## Formal A103's shape (a link's ack reaching its own latch through a divider's uhold, no storage between)
Only two links over every scanned kernel (uack_lines.tsv):
- if_loop_3 n30 -> mux3: rule A'm, line UMUX3.
- **prime n46 -> muli1 / subi0 / cmpi4 -> the cond_br selects: rule E, line UCMPI4** (new). prime s1 rebuilt here (round
  1 identical to the farm's): rule E at cond_br12-15 launches at ulink_n46, select 106377 ps vs request 13462 ps (the D
  screen at the same gate puts the select at 12534 ps); round 1 pads UCMPI4 31 -> 926 elements; shipped UCMPI4 is
  493-525 elements (128-135 ns), 50 % of the period on all 4 seeds (launch read on s1 only; s2-s4 by structure and size).
- digitdiv, digitsum: the divider feeds fork7, whose outputs are links: the ack crosses storage, (M) holds automatically.
- So an exception in the A'm / A' walk alone would not reach prime: rule E's walk needs the same cut.

## What A'm adds (true figure from CA_MUX_PEERS=0 reruns; the scan-wide figure is an upper bound)
| route | A'm adds (true) | upper bound | on the critical cycle |
|---|---|---|---|
| binary_search s1 | 14 elements | 17 | - |
| branchloop s3 | 20 elements | 21 | 3676 ps, 14.1 % of the period (bound 16.1 %) |
| test_memory_12 s1, test_memory_18 s1 | 0 | 0 | - |
The control reruns reproduced each round's lines.tsv exactly (binary_search s1, test_memory_12 / 18 s1). A mux's worst
and second-worst inputs differ by only 30-360 ps.

Upper bound of A'm's share of the period, by kernel: the 37: branchloop 16.1 % (x2 proxies 13.3 %), image_resize
proxy 10.1 %, xorshift 7.1 %, fill 6.6 %, twoloops 6.2 %, fold64 5.6 %, mean 3.0 %; u8m at most 3.8 %; validation:
if_loop_3 94.2 %, modul64 15.6 %, xbingcd 14.8 %, crc32buf 8.9 %, the rest at most 1.2 %.

## ESTIMATES (event-graph arithmetic; other cycles not modelled)
- if_loop_3 with UMUX3 at 1 element: the old cycle shrinks to 10.9-18.7 ns, but on s1 the control ring then binds at
  37441 ps (~6.5x per trip): ours / Dynamatic 7.19 -> ~1.18.
- prime s1 with UCMPI4 at ~30-75 elements: period 258355 ps -> ~145-155 ns.
- The validation gap: with if_loop_3 at ~1.18 the set's geomean 1.742 -> ~1.52 (about 0.22 of the 0.91 gap, one kernel,
  only if the path is proven false and the fix lands). prime has no Dynamatic row yet. The rest of the gap is
  test_memory_10 / 12 / 18 (2.7-3.6x) and fibcall (1.92x): no recorded cycle, tiny A'm lines.

## Lines each fix would change (time only these kernels)
- Dropping the divider-ack branch: if_loop_3 UMUX3 and prime UCMPI4, seeds 1-4, nothing else (uack_lines.tsv).
- Any change to how A'm sizes a mux: the kernels whose A'm-bound lines sit on a recorded cycle (fix_lines.tsv,
  am_cycle_lines).
- Fast fall on memory kernels' links: every link of the 31 memory kernel / set entries; recorded cycles cross link /
  mux lines on both edges: if_loop_3 96.9 %, image_resize 13-32 %, dot2 20.5 %, share_test_1 16.8 %, video_filter
  15.2 %, sumi3_mem 12.6 %, fir and memsum 11.8 %.

## NOT shown
That either path is false (formal's job; A103 covers if_loop_3 only); what UCMPI4 needs without the lap; any GLS,
re-route, other corner or board run; the p8 headline routes themselves (x2 proxies only).
Files: MANIFEST.txt (scripts and tables; am_lines.tsv and the large rerun logs are gzipped). Kept outside git:
$SHARED/helpers/amscan/bq/sizer/bq_branchloop_3/r4 (final round) and bq_prime_1/r1 (round 1, routed.json + sdf).
