# T269 ecount: rule-E rows of flow v30's shipped routes under skew.py's GUARD_LO / GUARD_HI (audit.md item 6)

Helper report for the auditor, 2026-12-22 (final 16:53 UTC). Question: how many of flow v30's shipped routes have
rule-E rows negative under skew.py's GUARD_LO / GUARD_HI (0.772 / 1.155) at FAST_MIN, meas and SLOW_MAX, under the
flow's 0.90 / 1.10, and under the owner's corner-check derates (0.95 / 1.05, 1.0 / 1.10)? Is it flow-wide?

## Answer

1. **Yes, under skew.py's GUARD_LO / GUARD_HI it is flow-wide, and it follows from how the flow sizes rule E.**
   - Farm records (part A, no builds): of 231 shipped v30 routes with a build record carrying the spec's SDF and
     a lines file of the shipped state, **190 have a delay line bound by rule E, 188 have one at its shipped
     length**. The smallest such margin per route (flow guard 0.90 / 1.10, at its band) has a median of 42 ps.
     A row with margin m under 0.90 / 1.10 has 1.05 m - 0.173 R under 0.772 / 1.155 (R = t_req - t_c), so it is
     negative once R > 6.07 m. Taking R >= the line's own delay D_ps (the farm record holds no R), **175 of the 231
     routes have an E-bound row that is negative under 0.772 / 1.155 at its band**. This is an upper bound on
     that margin, so the true count can only be higher.
   - Measured (part B, 17 seed-1 routes rebuilt byte for byte, corner_audit report-only as run2.sh runs it):
     **15 of 17 routes have negative kernel E rows under 0.772 / 1.155 at FAST_MIN, 15 at meas and
     16 at SLOW_MAX.** The worst row is prime's ucond_br12 (behind UCMPI4's 512-element line) at -6592 ps at
     FAST_MIN and -10382 at SLOW_MAX. The census predictor (a route has a row with 1.05 m - 0.173 D_ps < 0) agreed
     with the FAST_MIN measurement on every rebuilt route.
2. **Under the flow's own 0.90 / 1.10, and under the owner's 0.95 / 1.05 and 1.0 / 1.10: 0 negative rows on every
   rebuilt route at all three corners. Raw (1.0 / 1.0): also 0.** Every guard was run as its own corner_audit run
   at FAST_MIN on every route; at meas and SLOW_MAX, prime has all five guards run and the other routes have
   0.90 / 1.10, 0.95 / 1.05 and 1.0 / 1.10 computed from the raw rows. Where both exist, the run and the arithmetic
   agree to the ps on every row (b_check.tsv).
3. **Smallest raw headroom: the largest S/R = (t_sel - t_c) / (t_req - t_c) over all measured rows is 0.8114**
   (prime_s1, fastmin, bridge_i.udut.ucond_br10.u\$LUT5/A4; t_req 9500, t_sel 7708, t_c 0). That row has +1792 ps raw and +71 under 0.90 / 1.10. With no guard it fails only if the
   select leg runs 23.2 % slow relative to the request leg against their modelled delays (request x 0.896 /
   select x 1.104 split evenly). Thresholds: S/R <= 0.818 passes 0.90 / 1.10, <= 0.668 passes 0.772 / 1.155,
   <= 0.905 passes 0.95 / 1.05, <= 0.909 passes 1.0 / 1.10. **Every measured row has S/R <= 0.8114 < 0.818.**
   The rows that fail 0.772 / 1.155 all sit in (0.668, 0.818], so whether the routes are clean depends only on
   which guard is taken as the decided one.
4. Which lines: **198 of the 223 (on the 17 routes whose walks were dumped: binary_search_s1, countnegative_s1, crc32buf_s1, dot2_s1, fibcall_u4_s1, fir_s1, horner_s1, if_convert_s1, if_loop_1_s1, if_loop_3_s1, ipow_s1, lfsrfind_s1, ns_search_s1, prime_s1, share_test_1_s1, xbingcd_s1, xorshift_s1) rows that are negative under 0.772 / 1.155 at FAST_MIN have a delay line
   on their request leg that the flow's shipped lines files call E-bound** (attribution from skew.py's own
   recorded request walks; b_lines_of.tsv). The rest sit behind lines that the shipped lines files bind by another
   rule, hold at their floor or keep ("trim: kept"): 11 bd_mux join rows, plus horner's 14 ucond_br21-27 rows
   behind UCMPI3 at "floor 1", which fail 0.772 / 1.155 with the line at one element. Most negatives are the
   sizer's own E targets, not a side effect.


## What was done

**Part A (census.py, census_sum.py).** Population: every row of research/data/speed/gen/suite/routes.tsv (235) and
research/data/validation/specs/routes.tsv (91), deduplicated by spec, gives 267 rows. 8 are validation builds that
did not ship (no spec). The build record is the farm dir named in the spec's header ("farm results REQ/TASK";
part_F/val_build_sN_T is val_build_sN/T; unroll8's local/farm records are kept in research/data/unroll8/; the x4
forms' loop is in REQ/TASK/u4/auto, found as the auto dir whose log names the spec's SDF). The shipped iteration is
the result's it= (cross-checked with the log's "final it I ... SDF"). The lines file is lines_I_C.txt for an
untrimmed route, and for a trimmed one the highest-k lines_ItK_C.txt whose size column equals sizes_I.vh plus the
spec's TRIMS on every line. C = 0.20 and 0.31. The "ps left" of "bound by E SITE (N ps left)" belongs to the
PROPOSED length, so it is the shipped margin only when proposed = size. Otherwise the shipped margin is estimated
as N + 0.90 (D_ps - D_new_ps).

**Part B.** Builder build.sh is adapted from audit/t205/build.sh. It needs no git: the source is a tar copy of the
read-only checkout /tmp/bot/w/research (4c3a1e07df). The in-place sizer is passed as board_rebuild.sh / lane2.sh pass
it, and validation kernels get their FORM fixture as vedge.sh supplies it. TC = $SHARED/research_tc/npnr_a18:
nextpnr sha256 8eb763d9512916cd, cells/verify/toolchain.sh passes (logs/*.toolchain.txt kept in scratch). The trims
are applied with trim_lines.py --partial, and xray.sdf comes from the untrimmed route, as the flow's trim-step rule
reads it. Corner runs (ca_run.sh) are research/tools/corner_audit.py, UNPATCHED, from a private copy of the same tree.
It runs with run2.sh's exact knobs (BD_SKEW_MUXN=1, BD_SKEW_E_JOIN= empty, BD_SKEW_E_JOIN_DEPTH=1, PYTHONHASHSEED=1,
CA_FAST=1, BD_RAM_GUARD_PS=400, BD_SKEW_STEER_SELF=1, CA_JOINAWARE=1, BD_SKEW_AND_JOIN=1, CA_SIZERULE=1,
CA_BENCHCAP=1, CA_JOBS=1) and `--prefix bridge_i.udut. --no-size`. The corners are `--fast-min`; meas =
`--band 0.2305 --cell CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.2305,RAMB18E1_RAMB18E1=0.2305`; SLOW_MAX =
`--band 1 --cell CARRY4=1,SELMUX2_1=1,SLICE_FFX=1,RAMB18E1_RAMB18E1=1`. The sizes.vh is the route's own sizes:
the last in-place sizer round of my build plus the spec's trims, equal to the farm's sizes_I.vh plus trims on every
macro of every route (logs/post.txt). report.txt's "every constraint" section lists every E row with t_req, t_sel
and t_c. One raw run (1.0 / 1.0) plus skew.py's own expression, int(GLO (t_req - t_c) - GHI (t_sel - t_c)), gives
every guard. Rows are counted as corner_audit reports them: a bd_steer has a LUT5 and a LUT6 row, a bd_mux one row
per join LUT, a bdc_muxn one row per decode LUT. "rows / instances" counts distinct mux / steer instances. Kernel
rows have their request pin under bridge_i.udut.; no harness E row occurred.

## Rebuilt routes: provenance (provenance.sh)

```
route	spec	sdf_ours	sdf_spec	sdf	fasm_trimmed_ours	fasm_spec	edge_task	fasm_edge_rebuild	fasm_vs_edge
prime_s1	research/data/validation/specs/x2/prime_s1.spec	8a83762f	8a83762f	MATCH	f9e62f00	00000000	val_edge_a1/1	f9e62f00	same
if_loop_3_s1	research/data/validation/specs/x2/if_loop_3_s1.spec	b00a7679	b00a7679	MATCH	fc39e18d	00000000	val_edge_a2/18	fc39e18d	same
ns_search_s1	research/data/validation/specs/x2/ns_search_s1.spec	e1f9d8ae	e1f9d8ae	MATCH	32098e06	00000000	val_edge_a1/8	32098e06	same
fir_s1	research/data/tripfuse/board_cutall/fir_s1.spec	8f4b034d	8f4b034d	MATCH	4ac0503e	4ac0503e	tfedge_cut2/10	4ac0503e	same
countnegative_s1	research/data/validation/specs/x2/countnegative_s1.spec	c8d6cb40	c8d6cb40	MATCH	35a52505	00000000	val_edge_a1/11	35a52505	same
binary_search_s1	research/data/tripfuse/board_cutall/binary_search_s1.spec	46615871	46615871	MATCH	6f7a4c07	6f7a4c07	tfedge_cut1/1	6f7a4c07	same
xbingcd_s1	research/data/validation/specs/x2/xbingcd_s1.spec	a1167e7f	a1167e7f	MATCH	ef5dd91e	00000000	val_edge_b2/54	ef5dd91e	same
horner_s1	research/data/tripfuse/board_comp/horner_s1.spec	ad21f4db	ad21f4db	MATCH	41b62281	41b62281	tfedge_comp3/4	41b62281	same
if_convert_s1	research/data/tripfuse/board_cutall/if_convert_s1.spec	c1d5f8eb	c1d5f8eb	MATCH	49e5b04d	49e5b04d	tfedge_cut1/26	49e5b04d	same
fibcall_u4_s1	research/data/validation/specs/u4/fibcall_s1.spec	48b7d9e7	48b7d9e7	MATCH	c48c9fb0	00000000	val_edge_b1/30	c48c9fb0	same
ipow_s1	research/data/tripfuse/board_cutall/ipow_s1.spec	cddf2ab0	cddf2ab0	MATCH	ffc4e017	ffc4e017	tfedge_cut1/37	ffc4e017	same
xorshift_s1	research/data/tripfuse/board_cutall/xorshift_s1.spec	7f421218	7f421218	MATCH	ad85a79a	ad85a79a	tfedge_cut2/73	ad85a79a	same
lfsrfind_s1	research/data/tripfuse/board_cutall/lfsrfind_s1.spec	8043dca9	8043dca9	MATCH	077282d6	077282d6	tfedge_cut1/47	077282d6	same
dot2_s1	research/data/tripfuse/board_cutall/dot2_s1.spec	64fd5242	64fd5242	MATCH	01373803	01373803	tfedge_cut1/12	01373803	same
crc32buf_s1	research/data/validation/specs/x2/crc32buf_s1.spec	f105b66c	f105b66c	MATCH	a8dade88	00000000	val_edge_a2/15	a8dade88	same
if_loop_1_s1	research/data/tripfuse/board_cutall/if_loop_1_s1.spec	aa37ef50	aa37ef50	MATCH	2c853876	2c853876	tfedge_cut1/30	2c853876	same
share_test_1_s1	research/data/tripfuse/board_cutall/share_test_1_s1.spec	b6e53dd1	b6e53dd1	MATCH	ab915034	ab915034	tfedge_cut2/41	ab915034	same
```

## Part B tables (b_report.py, from b_sum.tsv / b_rows.tsv)

Per route: negative kernel E rows / distinct mux-steer instances, at each corner (FAST_MIN | meas | SLOW_MAX).

| route | E rows | raw 1.0/1.0 | 0.90/1.10 | **0.772/1.155** | 0.95/1.05 | 1.0/1.10 |
|---|---|---|---|---|---|---|
| prime_s1 | 33 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 | 28/15 \| 28/15 \| 19/10 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 |
| if_loop_3_s1 | 40 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 | 4/4 \| 4/4 \| 3/3 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 |
| ns_search_s1 | 110 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 | 24/14 \| 24/14 \| 12/9 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 |
| fir_s1 | 10 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 1/1 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 |
| countnegative_s1 | 82 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 | 21/13 \| 21/13 \| 15/10 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 |
| binary_search_s1 | 50 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 | 17/10 \| 17/10 \| 16/10 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 |
| xbingcd_s1 | 58 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 | 17/11 \| 16/10 \| 9/6 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 |
| horner_s1 | 93 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 | 33/18 \| 39/21 \| 38/20 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 |
| if_convert_s1 | 10 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 |
| fibcall_u4_s1 | 79 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 | 25/14 \| 25/14 \| 14/8 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 |
| ipow_s1 | 24 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 | 3/2 \| 2/1 \| 2/1 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 |
| xorshift_s1 | 67 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 | 22/14 \| 19/12 \| 17/11 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 |
| lfsrfind_s1 | 37 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 | 7/4 \| 8/5 \| 8/5 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 |
| dot2_s1 | 22 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 | 8/5 \| 7/4 \| 7/4 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 |
| crc32buf_s1 | 24 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 | 8/4 \| 9/5 \| 9/5 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 |
| if_loop_1_s1 | 22 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 | 4/2 \| 5/3 \| 5/3 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 |
| share_test_1_s1 | 22 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 | 2/2 \| 2/2 \| 3/3 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 |

Routes (of 17 measured) with >= 1 negative kernel E row:

| corner | raw 1.0/1.0 | 0.90/1.10 | **0.772/1.155** | 0.95/1.05 | 1.0/1.10 |
|---|---|---|---|---|---|
| fastmin | 0 | 0 | 15 | 0 | 0 |
| meas | 0 | 0 | 15 | 0 | 0 |
| slowmax | 0 | 0 | 16 | 0 | 0 |

Worst row per route and corner under 0.772/1.155 (t in ps; m = guarded margin; flow lines = the line E-bound at that request pin in the shipped lines files, band:ps_left(size->proposed)):

| route | corner | request pin | t_req | t_sel | t_c | S/R | raw | 0.90/1.10 | 0.772/1.155 | 0.95/1.05 | 1.0/1.10 | flow lines |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| prime_s1 | fastmin | ucond_br12.u\$LUT5/A5 | 95232 | 69361 | 0 | 0.7283 | 25871 | 9411 | -6592 | 17641 | 18934 | 0.31:385(512->512) |
| prime_s1 | meas | ucond_br12.u\$LUT5/A5 | 135387 | 97069 | 0 | 0.7170 | 38318 | 15072 | -7595 | 26695 | 28611 | 0.31:385(512->512) |
| prime_s1 | slowmax | ucond_br12.u\$LUT5/A5 | 269836 | 189347 | 0 | 0.7017 | 80489 | 34570 | -10382 | 57529 | 61554 | 0.31:385(512->512) |
| if_loop_3_s1 | fastmin | umux4.uj0/A5 | 1103 | 784 | 0 | 0.7108 | 319 | 130 | -54 | 224 | 240 | 0.20:222(4->4);0.31:112(4->4) |
| if_loop_3_s1 | meas | umux3.uj0/A3 | 1380 | 976 | 0 | 0.7072 | 404 | 168 | -61 | 286 | 306 | 0.20:161(4->4);0.20:161(2->2);0.31:42(4->4);0.31:42(2->2) |
| if_loop_3_s1 | slowmax | umux5.uj0/A5 | 2288 | 1634 | 0 | 0.7142 | 654 | 261 | -120 | 457 | 490 | 0.20:133(2->2);0.31:59(2->2) |
| ns_search_s1 | fastmin | ucond_br10.u\$LUT5/A5 | 4590 | 3524 | 0 | 0.7678 | 1066 | 254 | -526 | 660 | 713 | 0.20:93(17->15);0.31:149(17->17) |
| ns_search_s1 | meas | ucond_br10.u\$LUT5/A5 | 6501 | 4728 | 0 | 0.7273 | 1773 | 650 | -442 | 1211 | 1300 | 0.20:93(17->15);0.31:149(17->17) |
| ns_search_s1 | slowmax | umux19.uj0/A2 | 2280 | 1698 | 0 | 0.7447 | 582 | 184 | -201 | 383 | 412 | 0.20:104(2->2);0.31:48(2->2) |
| fir_s1 | fastmin | umux1.uj0/A5 | 1079 | 694 | 0 | 0.6432 | 385 | 207 | 31 | 296 | 315 | 0.20:38(4->3);0.31:163(4->4) |
| fir_s1 | meas | umux1.uj0/A5 | 1519 | 987 | 0 | 0.6498 | 532 | 281 | 32 | 406 | 433 | 0.20:38(4->3);0.31:163(4->4) |
| fir_s1 | slowmax | umux0.uj0/A5 | 2548 | 1706 | 0 | 0.6695 | 842 | 416 | -3 | 629 | 671 | 0.20:43(3->2);0.31:197(3->3) |
| countnegative_s1 | fastmin | ucond_br4.u\$LUT5/A5 | 4383 | 3164 | 0 | 0.7219 | 1219 | 464 | -270 | 841 | 902 | - |
| countnegative_s1 | meas | ucond_br4.u\$LUT5/A5 | 6162 | 4406 | 0 | 0.7150 | 1756 | 699 | -331 | 1227 | 1315 | - |
| countnegative_s1 | slowmax | umux8.uj0/A3 | 6191 | 4562 | 0 | 0.7369 | 1629 | 553 | -489 | 1091 | 1172 | 0.20:215(5->5);0.31:117(5->5) |
| binary_search_s1 | fastmin | ucond_br12.u\$LUT5/A5 | 3677 | 2738 | 0 | 0.7446 | 939 | 297 | -323 | 618 | 665 | 0.20:131(11->9);0.31:94(11->11) |
| binary_search_s1 | meas | ucond_br12.u\$LUT5/A5 | 5131 | 3769 | 0 | 0.7346 | 1362 | 472 | -392 | 916 | 985 | 0.20:131(11->9);0.31:94(11->11) |
| binary_search_s1 | slowmax | ucond_br12.u\$LUT5/A5 | 10002 | 7121 | 0 | 0.7120 | 2881 | 1168 | -503 | 2024 | 2168 | 0.20:131(11->9);0.31:94(11->11) |
| xbingcd_s1 | fastmin | ucond_br3.u\$LUT5/A5 | 4528 | 3355 | 0 | 0.7409 | 1173 | 384 | -379 | 778 | 837 | 0.20:150(16->15);0.31:115(16->16) |
| xbingcd_s1 | meas | ucond_br3.u\$LUT5/A5 | 6398 | 4672 | 0 | 0.7302 | 1726 | 618 | -456 | 1172 | 1258 | 0.20:150(16->15);0.31:115(16->16) |
| xbingcd_s1 | slowmax | ucond_br3.u\$LUT5/A5 | 12654 | 8897 | 0 | 0.7031 | 3757 | 1601 | -507 | 2679 | 2867 | 0.20:150(16->15);0.31:115(16->16) |
| horner_s1 | fastmin | umux3.uj0/A5 | 2423 | 1894 | 0 | 0.7817 | 529 | 97 | -317 | 313 | 339 | 0.20:152(5->5);0.20:152(2->2);0.31:36(5->5);0.31:36(2->2) |
| horner_s1 | meas | ucond_br10.u\$LUT5/A1 | 6378 | 4636 | 0 | 0.7269 | 1742 | 640 | -430 | 1191 | 1278 | 0.20:70(15->13);0.31:105(15->15) |
| horner_s1 | slowmax | umux3.uj0/A5 | 6651 | 5104 | 0 | 0.7674 | 1547 | 371 | -760 | 959 | 1036 | 0.20:152(5->5);0.20:152(2->2);0.31:36(5->5);0.31:36(2->2) |
| if_convert_s1 | fastmin | ucond_br1.u\$LUT5/A5 | 968 | 569 | 0 | 0.5878 | 399 | 245 | 90 | 322 | 342 | 0.31:305(2->2) |
| if_convert_s1 | meas | umux0.uj0/A3 | 1487 | 921 | 0 | 0.6194 | 566 | 325 | 84 | 445 | 473 | 0.20:62(3->2);0.31:232(3->3) |
| if_convert_s1 | slowmax | umux0.uj0/A3 | 2783 | 1816 | 0 | 0.6525 | 967 | 507 | 50 | 737 | 785 | 0.20:62(3->2);0.31:232(3->3) |
| fibcall_u4_s1 | fastmin | ucond_br10.u\$LUT5/A5 | 6426 | 4720 | 0 | 0.7345 | 1706 | 591 | -490 | 1148 | 1234 | 0.20:101(25->22);0.31:198(25->25) |
| fibcall_u4_s1 | meas | ucond_br10.u\$LUT5/A5 | 9087 | 6521 | 0 | 0.7176 | 2566 | 1005 | -516 | 1785 | 1913 | 0.20:101(25->22);0.31:198(25->25) |
| fibcall_u4_s1 | slowmax | ucond_br23.u\$LUT5/A5 | 3904 | 2892 | 0 | 0.7408 | 1012 | 332 | -326 | 672 | 722 | 0.20:121(2->2);0.31:82(2->2) |
| ipow_s1 | fastmin | ucond_br3.u\$LUT5/A5 | 3623 | 2458 | 0 | 0.6784 | 1165 | 556 | -42 | 860 | 919 | 0.20:4(15->12);0.31:61(15->14) |
| ipow_s1 | meas | ucond_br3.u\$LUT5/A5 | 5084 | 3504 | 0 | 0.6892 | 1580 | 721 | -122 | 1150 | 1229 | 0.20:4(15->12);0.31:61(15->14) |
| ipow_s1 | slowmax | ucond_br3.u\$LUT5/A5 | 9975 | 6728 | 0 | 0.6745 | 3247 | 1576 | -70 | 2411 | 2574 | 0.20:4(15->12);0.31:61(15->14) |
| xorshift_s1 | fastmin | ucond_br11.u\$LUT5/A4 | 5549 | 3835 | 0 | 0.6911 | 1714 | 775 | -145 | 1244 | 1330 | 0.20:237(18->16);0.31:211(18->18) |
| xorshift_s1 | meas | ucond_br11.u\$LUT5/A4 | 7552 | 5414 | 0 | 0.7169 | 2138 | 841 | -423 | 1489 | 1596 | 0.20:237(18->16);0.31:211(18->18) |
| xorshift_s1 | slowmax | ucond_br11.u\$LUT5/A4 | 14272 | 10067 | 0 | 0.7054 | 4205 | 1771 | -609 | 2988 | 3198 | 0.20:237(18->16);0.31:211(18->18) |
| lfsrfind_s1 | fastmin | ucond_br6.u\$LUT5/A4 | 3488 | 2521 | 0 | 0.7228 | 967 | 366 | -219 | 666 | 714 | 0.20:120(12->12);0.31:168(12->12) |
| lfsrfind_s1 | meas | ucond_br6.u\$LUT5/A4 | 4872 | 3521 | 0 | 0.7227 | 1351 | 511 | -305 | 931 | 998 | 0.20:120(12->12);0.31:168(12->12) |
| lfsrfind_s1 | slowmax | ucond_br6.u\$LUT5/A4 | 9512 | 6705 | 0 | 0.7049 | 2807 | 1185 | -401 | 1996 | 2136 | 0.20:120(12->12);0.31:168(12->12) |
| dot2_s1 | fastmin | ucond_br2.u\$LUT5/A2 | 3113 | 2242 | 0 | 0.7202 | 871 | 335 | -186 | 603 | 646 | 0.20:20(10->10) |
| dot2_s1 | meas | ucond_br2.u\$LUT5/A2 | 4361 | 3168 | 0 | 0.7264 | 1193 | 440 | -292 | 816 | 876 | 0.20:20(10->10) |
| dot2_s1 | slowmax | ucond_br2.u\$LUT5/A2 | 8537 | 6075 | 0 | 0.7116 | 2462 | 1000 | -426 | 1731 | 1854 | 0.20:20(10->10) |
| crc32buf_s1 | fastmin | ucond_br2.u\$LUT5/A5 | 4279 | 3064 | 0 | 0.7161 | 1215 | 480 | -235 | 847 | 908 | 0.20:13(15->15);0.31:182(15->15) |
| crc32buf_s1 | meas | ucond_br2.u\$LUT5/A5 | 5939 | 4270 | 0 | 0.7190 | 1669 | 648 | -346 | 1158 | 1242 | 0.20:13(15->15);0.31:182(15->15) |
| crc32buf_s1 | slowmax | ucond_br2.u\$LUT5/A5 | 11506 | 8118 | 0 | 0.7055 | 3388 | 1425 | -493 | 2406 | 2576 | 0.20:13(15->15);0.31:182(15->15) |
| if_loop_1_s1 | fastmin | ucond_br3.u\$LUT5/A5 | 3395 | 2517 | 0 | 0.7414 | 878 | 286 | -286 | 582 | 626 | 0.20:101(10->9);0.31:64(10->10) |
| if_loop_1_s1 | meas | ucond_br3.u\$LUT5/A5 | 4706 | 3495 | 0 | 0.7427 | 1211 | 390 | -403 | 800 | 861 | 0.20:101(10->9);0.31:64(10->10) |
| if_loop_1_s1 | slowmax | ucond_br3.u\$LUT5/A5 | 9097 | 6562 | 0 | 0.7213 | 2535 | 969 | -556 | 1752 | 1878 | 0.20:101(10->9);0.31:64(10->10) |
| share_test_1_s1 | fastmin | umux3.uj0/A3 | 882 | 629 | 0 | 0.7132 | 253 | 101 | -45 | 177 | 190 | 0.20:151(4->4);0.31:69(4->4) |
| share_test_1_s1 | meas | umux3.uj0/A3 | 1250 | 880 | 0 | 0.7040 | 370 | 156 | -51 | 263 | 281 | 0.20:151(4->4);0.31:69(4->4) |
| share_test_1_s1 | slowmax | umux3.uj0/A3 | 2488 | 1720 | 0 | 0.6913 | 768 | 347 | -65 | 557 | 595 | 0.20:151(4->4);0.31:69(4->4) |

Largest S/R (least headroom) per route over the three corners:

| route | corner | request pin | t_req | t_sel | S/R | raw | 0.90/1.10 | 0.95/1.05 | 1.0/1.10 | flow lines |
|---|---|---|---|---|---|---|---|---|---|---|
| prime_s1 | fastmin | ucond_br10.u\$LUT5/A4 | 9500 | 7708 | 0.8114 | 1792 | 71 | 931 | 1021 | 0.20:133(39->35);0.31:89(39->39) |
| if_loop_3_s1 | fastmin | umux3.uj0/A3 | 955 | 683 | 0.7152 | 272 | 108 | 190 | 203 | 0.20:161(4->4);0.20:161(2->2);0.31:42(4->4);0.31:42(2->2) |
| ns_search_s1 | fastmin | ucond_br10.u\$LUT5/A5 | 4590 | 3524 | 0.7678 | 1066 | 254 | 660 | 713 | 0.20:93(17->15);0.31:149(17->17) |
| fir_s1 | slowmax | umux0.uj0/A5 | 2548 | 1706 | 0.6695 | 842 | 416 | 629 | 671 | 0.20:43(3->2);0.31:197(3->3) |
| countnegative_s1 | fastmin | umux8.uj0/A3 | 2274 | 1743 | 0.7665 | 531 | 129 | 330 | 356 | 0.20:215(5->5);0.31:117(5->5) |
| binary_search_s1 | fastmin | ucond_br12.u\$LUT5/A5 | 3677 | 2738 | 0.7446 | 939 | 297 | 618 | 665 | 0.20:131(11->9);0.31:94(11->11) |
| xbingcd_s1 | fastmin | umux5.uj0/A5 | 1554 | 1177 | 0.7574 | 377 | 103 | 240 | 259 | 0.20:248(6->5);0.31:100(6->5) |
| horner_s1 | slowmax | ucond_br23.u\$LUT5/A5 | 3969 | 3148 | 0.7931 | 821 | 109 | 465 | 506 | - |
| if_convert_s1 | slowmax | umux0.uj0/A3 | 2783 | 1816 | 0.6525 | 967 | 507 | 737 | 785 | 0.20:62(3->2);0.31:232(3->3) |
| fibcall_u4_s1 | fastmin | ucond_br20.u\$LUT5/A4 | 1442 | 1129 | 0.7829 | 313 | 55 | 184 | 200 | - |
| ipow_s1 | meas | ucond_br3.u\$LUT5/A5 | 5084 | 3504 | 0.6892 | 1580 | 721 | 1150 | 1229 | 0.20:4(15->12);0.31:61(15->14) |
| xorshift_s1 | fastmin | umux5.uj1/A3 | 778 | 601 | 0.7725 | 177 | 39 | 108 | 116 | 0.20:91(3->3);0.31:20(3->3) |
| lfsrfind_s1 | slowmax | umux1.uj0/A5 | 2321 | 1703 | 0.7337 | 618 | 215 | 416 | 447 | 0.20:192(2->2);0.31:88(2->2) |
| dot2_s1 | fastmin | umux0.uj0/A3 | 818 | 627 | 0.7665 | 191 | 46 | 118 | 128 | - |
| crc32buf_s1 | meas | ucond_br2.u\$LUT5/A5 | 5939 | 4270 | 0.7190 | 1669 | 648 | 1158 | 1242 | 0.20:13(15->15);0.31:182(15->15) |
| if_loop_1_s1 | meas | ucond_br3.u\$LUT5/A5 | 4706 | 3495 | 0.7427 | 1211 | 390 | 800 | 861 | 0.20:101(10->9);0.31:64(10->10) |
| share_test_1_s1 | fastmin | umux3.uj0/A3 | 882 | 629 | 0.7132 | 253 | 101 | 177 | 190 | 0.20:151(4->4);0.31:69(4->4) |

Overall largest S/R: 0.8114 (prime_s1, fastmin, bridge_i.udut.ucond_br10.u$LUT5/A4). With no guard the row fails when the select leg runs 23.2 % slower than the request leg relative to their modelled delays (1/ratio = 1.232), e.g. request x 0.811 with select x 1.0, or a symmetric split request x 0.896 / select x 1.104.


## Census prediction against measurement (cmp_census.py)

| route | census: E-bound lines | census: smallest E-bound ps left (either band) | census: rows with ub < 0 | measured 0.772/1.155 FAST_MIN \| meas \| SLOW_MAX (rows/instances) |
|---|---|---|---|---|
| prime_s1 | 6 | 74 | 7 | 28/15 \| 28/15 \| 19/10 |
| if_loop_3_s1 | 10 | 1 | 4 | 4/4 \| 4/4 \| 3/3 |
| ns_search_s1 | 26 | 6 | 6 | 24/14 \| 24/14 \| 12/9 |
| fir_s1 | 3 | 38 | 0 | 0/0 \| 0/0 \| 1/1 |
| countnegative_s1 | 22 | 6 | 11 | 21/13 \| 21/13 \| 15/10 |
| binary_search_s1 | 2 | 94 | 4 | 17/10 \| 17/10 \| 16/10 |
| xbingcd_s1 | 9 | 5 | 7 | 17/11 \| 16/10 \| 9/6 |
| horner_s1 | 23 | 0 | 11 | 33/18 \| 39/21 \| 38/20 |
| if_convert_s1 | 3 | 62 | 0 | 0/0 \| 0/0 \| 0/0 |
| fibcall_u4_s1 | 20 | 2 | 8 | 25/14 \| 25/14 \| 14/8 |
| ipow_s1 | 6 | 4 | 1 | 3/2 \| 2/1 \| 2/1 |
| xorshift_s1 | 15 | 0 | 8 | 22/14 \| 19/12 \| 17/11 |
| lfsrfind_s1 | 4 | 21 | 3 | 7/4 \| 8/5 \| 8/5 |
| dot2_s1 | 1 | 20 | 2 | 8/5 \| 7/4 \| 7/4 |
| crc32buf_s1 | 1 | 13 | 2 | 8/4 \| 9/5 \| 9/5 |
| if_loop_1_s1 | 6 | 12 | 2 | 4/2 \| 5/3 \| 5/3 |
| share_test_1_s1 | 6 | 31 | 1 | 2/2 \| 2/2 \| 3/3 |


## Cross-checks

- **Arithmetic against guarded runs:** b_check.tsv. Every guarded run's rows equal the raw rows' arithmetic, ps for
  ps, on every route, corner and guard run (max |diff| 0, no row missing). b_sum.tsv's measured_* columns, i.e. the
  counts of the guarded runs themselves (bdc_muxn's worst pair is re-chosen per guard there), equal the computed
  counts in every cell that has a run.
- **SDF arc sums (xcheck.py; xcheck_prime.txt, xcheck_ns_search.txt).** An instrumented COPY of skew.py
  (catree_x: only a dump line added in divergence()) wrote the request / select walks skew.py's own predecessor
  pointers record. I summed the arcs of the route's xray.sdf along them at FAST_MIN (first value of each triple),
  with the C-element half convention of tighten.py re-implemented. Every hop of both legs is one SDF arc, and the
  sums equal the report exactly:
  - prime ucond_br12 (worst): t_req 95232 = 1029 hops (through UCMPI4's chain), t_sel 69361 = 543 hops.
  - prime ucond_br10 (largest S/R): t_req 9500 = 85 hops (UCMPI3's 39-element chain); t_sel 7708 = 19 hops, of
    which a DSP48E1 multiply is 3850 ps and a CARRY4 compare follows. This is the owner's "data path of carries /
    DSPs matched by a LUT delay line".
  - ns_search ucond_br10 (worst): t_req 4590, t_sel 3524 (LUTs and wires only).
  - Not independent: that t_req is the EARLIEST request arrival. A plain Dijkstra over all arcs reaches the
    request pins far sooner (prime br10: 1830 ps). It does so by entering the delay chain through its fast-fall
    side input (each chain element is AND(previous stage, side input), INIT 1000, so the side input only speeds
    the falling edge), and, with those arcs pruned (5623 ps), through acknowledge lines, other C-elements and
    another steer's select -> output arc. skew.py's storage-crossing walk excludes these, and I did not
    re-implement it. The arrival values are confirmed; that they are the minima rests on skew.py.
- **Comparison with research's divack numbers:** on v30's own prime route, ucond_br9 / 10 / 11 are -1326 / -1568 /
  -1385 ps at FAST_MIN under GUARD_LO / HI. research/data/divack/corners/prime_s1_fastmin.txt, on its own rebuild
  "without the change" (its sizes.vh disagrees with the chains: "UCMPI3 = 41 in sizes.vh but its chain(s) have
  [40] links"), had -1376 / -1393 / -1542. Same sign and size; not the same route.

## Not done / limits

- **Not rebuilt:** 17 of the 64 seed-1 shipped routes (both tables, specs present) were rebuilt and measured; not rebuilt (time): varshift x4, if_loop_2 x2, quadrec x4, iterative_sqrt x4, twoloops x4, single_loop x2, nested_loop x2, loop_path x2, sumi3_mem x2, countloop x4, twoloops u8, countloop u8, quadrec u8, varshift u8, xorshift u8, fold64 x4, digitdiv x2, branchloop p8, collatz p8, collatz64 p8, iterative_division p8, sqrtsub p8, while_loop_3 p8, edn_fir u4, modul64 x2, usqrt u4, bit_count p8, test_memory_12 x2, crcu8 u4, test_memory_18 x2, test_memory_10 x2, digitsum x2, video_filter x2, image_resize x2, iir x2, share_test_2 x2, vector_rescale x2, gather x2, fill x2, memsum x2, mul_example x2, bit_count x2, crcu8 x2, edn_fir x2, fibcall x2, test_memory_12 u4, usqrt x2.
- Part A covers 231 routes. 24 shipped routes (the p8 routes built in local parts pred8_v29 / pred8c128) have no
  build record on this disk. For 3 local reruns (share_test_2 s1 / s2, image_resize s4) the farm original's sdf is
  not the spec's. video_filter s2's shipped state's lines files were overwritten by a later trim round that was
  reverted.
- Part A's 0.772 / 1.155 count is a bound, not a measurement: R is replaced by D_ps (R >= D_ps assumed). It agreed
  with every rebuilt route, but it can miss rows (higher true count) and assumes the sized line is on the
  request leg past t_c. That held for every attributed row in part B, and t_c was 0 on all of its rows.
- meas and SLOW_MAX for 0.90 / 1.10, 0.95 / 1.05 and 1.0 / 1.10 are computed (prime: run). The computation is exact
  for every row corner_audit lists. It could differ only if bdc_muxn's per-guard choice of worst (request, index)
  pair picked a pair the raw run does not list. That never happened where a run exists (87 cells, all equal).
- The source tree is research HEAD 4c3a1e07df, not v30's 00e44cfee. The only build-relevant difference is
  bdc/emit.py's 12-22 memtree change (tree_tl, test_memory_10 / 18-type chains). No measured route is such a
  kernel, and every sdf matched.
- Rule E's definition is corner_audit / skew.py as shipped (the thing under test). I did not re-derive which
  launches and gates rule E must check. I only checked the arithmetic and the arc sums of the rows it lists.
- Nothing here says whether silicon fails. The flow's draws (4 / 4 PASS on every shipped route's record) and
  research's FAST_MIN GLS of prime (12 / 12) are research's evidence and were not re-run here.

## Files (this directory)

- README.md (this), census_summary.txt, census_routes.tsv (one row per route: record, it, lines files, E-bound
  counts), census_lines.tsv (every E-bound line x band: ps left, D_ps, the 0.772 / 1.155 upper bound).
- b_sum.tsv (route x corner: E rows, negatives per guard computed and measured, worst row, largest S/R),
  b_rows.tsv (every E row: t_req, t_sel, t_c, S/R, the five guarded margins, E-bound site in the flow lines),
  b_check.tsv (guarded runs against the arithmetic), b_lines_of.tsv (the sized lines on each E row's request leg
  and their E binding in the flow lines, FAST_MIN), b_report.md, provenance.tsv, xcheck_*.txt.
- Scripts: census.py, census_sum.py, build.sh (+ build_t205_orig.sh, the copied original), queue.sh / queue2.sh,
  post.sh, mk_sizes.py, ca_run.sh, extra_queue.sh, parse_ca.py, parse_all.sh, b_report.py, cmp_census.py,
  provenance.sh, xc_all.sh, xc_queue.sh, lines_of.py, xcheck.py, catree_x_skew.patch (the dump line).
- Scratch (not copied): /tmp/bot/t269/ecount/{bld,out,ca,cax,xc,logs}.
