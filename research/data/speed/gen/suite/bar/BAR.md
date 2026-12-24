# The generator's bar (owner 2026-12-21 21:20 / 22:37): status per side (helper genbar)

Bar: the same verdict, per-call lines and edges as vvp (today's path) on every suite kernel, our side and Dynamatic's,
before the generator replaces vvp. Judge = the one the research agent used for gensuite_a / b / c / v: each task's own
result.txt `status=` (gs_task.sh v2 / dg_task.sh v2 precedence DIFFERS > FAILED > TOOL-FAILED > REF-CUT-SHORT >
NO-CHECK > SAME), read from origin/claude/cluster results/<req>/<task>/; a task with no result.txt and no exit code in
status.txt = FAILED (preempted). No new criterion; where a status hides nothing vvp judged, that is said beside it.

## VERDICT (FINAL, helper genbar stopped 00:22Z 2026-12-23): **NOT MET. No DIFFERS on either side.** PENDING at the stop:
x2c task 8 (quadrec s1 u8 split B) and task 15 (fold64 s1 x4), RUNNING 6 h 59 min of 720 at 00:22Z; x2c task 7 (quadrec s1 u8
split A, PREEMPTED: keep/rerun/gensuite_x2c_r7.sh, the research agent files it) and gendyn_a2 task 109 (countloop s2 x4,
PREEMPTED: keep/rerun/gendyn_a2_r109.sh, NOT filed). Nobody watches these after genbar: read results/gensuite_x2c/{8,15}
and merge 7 + 8 with x2/gs_merge.py. "No DIFFERS" is per route, latest part: gensuite_c's 4 DIFFERS (gen 184db0e5,
against references that kept no exp.txt / were cut short) are horner s2 u8 and digitdiv s1 x2 (x2c: REF-CUT-SHORT,
every other run SAME) and quadrec s1 u8 and fold64 s1 x4, which are exactly the PENDING x2c tasks 7 + 8 and 15: until
they finish, those two routes' last finished word is gensuite_c's DIFFERS. Open items, in order of weight:
1. **share_test_2 x2 (ours) s2 / s3 / s4 (x2r 12 / 20 / 19): the generator REFUSES at generate time "DSP48E1 c_0000NN:
   DPORT=1 is a configuration no checked route uses"** (USE_DPORT=TRUE, the pre-adder AD = D + A: prims.v models it
   since S8, g_dport; ext.py's DSP_OK has 'DPORT': {0} since before stage 6, and no generator stage modelled it).
   census_s6.py PREDICTED these 4 routes OK (it only removed the PORTB refusal it knew of; the census evidence column
   lists ZMUX / ACASC, not DPORT). s1 (x2r 14) finished the same way (c_000012). Without a fallback every flow on these
   routes would end GENSIM-REFUSED; switch_land's (a) (LANDED as ea374ddf62, 2026-12-23) runs vvp on them instead: s2's ship
   rung PASS 3/3 byte-identical to the farm reference's row, stamped sim=vvp/fallback(...DPORT=1...). So with switch_land
   these routes keep today's vvp path, but the generator still has not been checked on them. Needs a generator stage (DSP48E1 DPORT=1, i.e. the D port / pre-adder)
   checked against vvp, then these 4 routes again. Dynamatic's share_test_2 netlists are accepted (gendyn_a1 64 / 70).
2. Still on the farm: ours x2c 2 tasks (quadrec s1 u8 split B = task 8, fold64 s1 x4 = task 15); x2c task 7 (quadrec
   s1 u8 split A) and gendyn_a2 task 109 (countloop s2 x4) were PREEMPTED: rerun drafts keep/rerun/gensuite_x2c_r7.sh,
   keep/rerun/gendyn_a2_r109.sh (NOT filed). Done since 21:56: x2r (32 SAME incl. video_filter s1-s4, 4 NO-CHECK = the
   DPORT refusal), x2c xorshift s3 u8 SAME, gendyn_a1 (68 SAME, 7 NO-CHECK as predicted), gendyn_a2 (73 SAME, 2 NO-CHECK
   share_test_2 reference-result-line-only as predicted, 1 preempted), gendyn_v (67 SAME, 8 NO-CHECK = every edn_fir route,
   item 2b).
2b. **edn_fir s1-s4 x2 / x4 (Dynamatic, all 8): the generator REFUSES at generate time "DSP48E1 c_000003: MREG=1 is a
   configuration no checked route uses"**, a second DSP refusal class besides DPORT. switch_land's fallback covers it:
   edn_fir s1 x2 rebuilt (nextpnr 6e5d224472232d5d), gls38 built the vvp image, sweep38 at the reference EDGE 4795 ps:
   PASS, columns 3-12 = val_dyn_s1m/10's row. The generator has not been checked on these routes.
3. **137 of our SAME routes were checked on the OLDER generator 184db0e5** (gensuite_a 73, b 9, v 55); the x2 parts
   reran only the non-SAME ones on HEAD's 195dfdd5 (the journal 15:09 entry: "HEAD's generator still needs these
   runs"). Code reading (keep/gen_delta.md): on a netlist 184db0e5 accepted, 184db0e5 -> 195dfdd5 changes nothing a
   run prints except through new REFUSALS (z sources, undriven nets, open DSP operand pins) -> a NO-CHECK, never a silent
   DIFFERS. Not shown on any farm run. Decide: accept the reading + stage 6's regression, or rerun the 137 (their
   gensuite tasks took 67.6 h of task wall = ~135 core-h at 2 cores: a 60.6, b 29.4, v 45.3; longest 170 min, b x8).
4. The switch chain ships a THIRD generator: gen_vcd + earlystop change bench.c / bench_dyn.c / rt.c / rt_ext.c
   (chaincut's e2e: gen_md5 aadbb125). Its equality with 195dfdd5 on the bar's routes rests on earlystop's / gen_vcd's
   own checks and one e2e route per side, not on this campaign.
5. By name, no vvp reference possible in a farm task (REF-CUT-SHORT, predicted): horner s2 u8 d8_m0 (vvp ~715 h) --
   edge d7 / first fail d8 SAME as the stored search; the generator's first 3 BENCHRES lines equal the stopped vvp
   replica's 3 byte for byte (my check, keep/evidence/horner_s2_d8_prefix.txt); digitdiv s1 x2 d6_m0 (~51 h) -- above
   the first failing rung d5, edge SAME, verdict word FAIL both. Per-call lines of those two runs: NOT compared.
6. Harness NO-CHECKs that hide nothing vvp judged (every judged run SAME, edge SAME, traces 2/2 IDENTICAL; the one
   unchecked item is a rung the reference search itself never judged: "STOPPED below X", no trims in the reference,
   gs_task.sh v2 builds a rung for every reference run line incl. skipped ones): x2a 18 prime s3 x2, 19 usqrt s3 u4,
   20 usqrt s1 u4, x2c 1 iterative_sqrt s2 u8. Needs a ruling (count as SAME-on-everything-judged) or a gs_task fix.
7. Dynamatic reference artefacts (predicted in gendyn_a1's header): 5 K = 8 resumed references (collatz64 s1-s4,
   iterative_division s1: every reference row SAME, edge / flip SAME, fresh vvp 2/2 byte-identical, trace IDENTICAL;
   the reference search's J is not replayable) and share_test_2 s1-s4 (reference = a result line only: edge SAME, vvp
   2/2, trace IDENTICAL, no rows to compare).
8. No route / reference at all: ours quadrec s4 u8, digitsum s1 x2 (MISSING in the headline); Dynamatic nested_loop s3
   and 21 validation (kernel, seed, form) with no route (prime s1-s4 x2 NO-RESULT at the campaign's cut -- val_dyn_pr*
   are making them now; expint BUILD-FAILED; modul64 / matrix NOT-FILED; test_memory_18 s2 BUILD-FAILED).

Counts at 2026-12-23T00:22:32Z, origin/claude/cluster 8422d589c5 2026-12-22T19:21:51-05:00 (keep/tally/*.tsv = one line per farm task, tools/tally.sh / tally_dyn.sh):

## Ours (routes.tsv: 235 rows) -- final status per route
| part | routes | REF-CUT-SHORT | NO-CHECK | SAME | pending | MISSING |
|---|---|---|---|---|---|---|
| a | 89 |  |  | 16 + 73 old-gen |  |  |
| b | 10 |  | 1 | 9 old-gen |  |  |
| c | 38 | 2 |  | 34 | 2 |  |
| v | 60 |  | 3 | 2 + 55 old-gen |  |  |
| R | 36 |  | 4 | 32 |  |  |
| - | 2 |  |  |  |  | 2 |
| all | 235 | 2 | 8 | 221 | 2 | 2 |

(old-gen = SAME at full level on generator 184db0e5, gensuite_a/b/v, not rerun on HEAD's 195dfdd5)

Not SAME (ours):
- b iterative_sqrt s2 u8: NO-CHECK [195dfdd5] x2c/1 rung_ke1_NO-CHECK:_trims_of_ke1_not_in_the_reference;run_ke1_m0_skipped:_the_reference_search_never_judged_it_('STOPPED_below_ke,_which_failed');
- c horner s2 u8: REF-CUT-SHORT [195dfdd5] x2c/6 the_reference_kept_no_exp.txt:_expected_values_not_compared_with_it_(a_fresh_vvp_judges_with_this_exp.txt);run_d8_m0:_the_fresh_vvp_reference_is_cut_s
- c quadrec s1 u8: pending [195dfdd5] x2c/7,x2c/8
- c fold64 s1 x4: pending [195dfdd5] x2c/15
- c digitdiv s1 x2: REF-CUT-SHORT [195dfdd5] x2c/16 the_reference_kept_no_exp.txt:_expected_values_not_compared_with_it_(a_fresh_vvp_judges_with_this_exp.txt);run_d6_m0:_the_fresh_vvp_reference_is_cut_s
- v prime s3 x2: NO-CHECK [195dfdd5] x2a/18 rung_d6_NO-CHECK:_trims_of_d6_not_in_the_reference;run_d6_m0_skipped:_the_reference_search_never_judged_it_('STOPPED_below_d5,_which_failed');
- v usqrt s3 u4: NO-CHECK [195dfdd5] x2a/19 rung_d18_NO-CHECK:_trims_of_d18_not_in_the_reference;run_d18_m0_skipped:_the_reference_search_never_judged_it_('STOPPED_below_d17,_which_failed');
- v usqrt s1 u4: NO-CHECK [195dfdd5] x2a/20 rung_d4_NO-CHECK:_trims_of_d4_not_in_the_reference;run_d4_m0_skipped:_the_reference_search_never_judged_it_('STOPPED_below_d3,_which_failed');
- - quadrec s4 u8: MISSING [-] no reference edge (MISSING in the headline)
- - digitsum s1 x2: MISSING [-] no reference edge (MISSING in the headline)
- R share_test_2 s2 x2: NO-CHECK [195dfdd5] x2r/12 rung_ship_NO-CHECK:_generator_refused_(gensim.sh_exit_3):_GENSIM-REFUSED_generate:_DSP48E1_c_000010:_DPORT=1_is_a_configuration_no_checked_route_uses:
- R share_test_2 s1 x2: NO-CHECK [195dfdd5] x2r/14 rung_ship_NO-CHECK:_generator_refused_(gensim.sh_exit_3):_GENSIM-REFUSED_generate:_DSP48E1_c_000012:_DPORT=1_is_a_configuration_no_checked_route_uses:
- R share_test_2 s4 x2: NO-CHECK [195dfdd5] x2r/19 rung_ship_NO-CHECK:_generator_refused_(gensim.sh_exit_3):_GENSIM-REFUSED_generate:_DSP48E1_c_000011:_DPORT=1_is_a_configuration_no_checked_route_uses:
- R share_test_2 s3 x2: NO-CHECK [195dfdd5] x2r/20 rung_ship_NO-CHECK:_generator_refused_(gensim.sh_exit_3):_GENSIM-REFUSED_generate:_DSP48E1_c_000009:_DPORT=1_is_a_configuration_no_checked_route_uses:

## Dynamatic (routes_dyn.tsv) -- status per route
| part | routes | NO-CHECK | SAME | FAILED-preempted |
|---|---|---|---|---|
| a | 151 | 9 | 141 | 1 |
| v | 75 | 8 | 67 |  |
| all | 226 | 17 | 208 | 1 |

Not SAME, not pending (Dynamatic):
- a collatz64 s2 p8: NO-CHECK [gendyn_a1/1] unchecked:reference-search-not-replayable(edge_sim:jref-none)
- a collatz64 s3 p8: NO-CHECK [gendyn_a1/3] unchecked:reference-search-not-replayable(edge_sim:jref-none)
- a collatz64 s1 p8: NO-CHECK [gendyn_a1/4] unchecked:reference-search-not-replayable(edge_sim:jref-none)
- a collatz64 s4 p8: NO-CHECK [gendyn_a1/5] unchecked:reference-search-not-replayable(edge_sim:jref-none)
- a iterative_division s1 p8: NO-CHECK [gendyn_a1/6] unchecked:reference-search-not-replayable(edge_sim:jref-none)
- a share_test_2 s4 x2: NO-CHECK [gendyn_a1/64] unchecked:reference-result-line-only
- a share_test_2 s2 x2: NO-CHECK [gendyn_a1/70] unchecked:reference-result-line-only
- a share_test_2 s3 x2: NO-CHECK [gendyn_a2/77] unchecked:reference-result-line-only
- a share_test_2 s1 x2: NO-CHECK [gendyn_a2/105] unchecked:reference-result-line-only
- a countloop s2 x4: FAILED-preempted [gendyn_a2/109] 
- v edn_fir s1 x4: NO-CHECK [gendyn_v/1] GENSIM-REFUSED-generate(DSP48E1_c_000003:_MREG=1_is_a_configuration_no_checked_route_uses:_refused)
- v edn_fir s2 x4: NO-CHECK [gendyn_v/2] GENSIM-REFUSED-generate(DSP48E1_c_000003:_MREG=1_is_a_configuration_no_checked_route_uses:_refused)
- v edn_fir s1 x2: NO-CHECK [gendyn_v/3] GENSIM-REFUSED-generate(DSP48E1_c_000003:_MREG=1_is_a_configuration_no_checked_route_uses:_refused)
- v edn_fir s3 x4: NO-CHECK [gendyn_v/8] GENSIM-REFUSED-generate(DSP48E1_c_000003:_MREG=1_is_a_configuration_no_checked_route_uses:_refused)
- v edn_fir s3 x2: NO-CHECK [gendyn_v/9] GENSIM-REFUSED-generate(DSP48E1_c_000003:_MREG=1_is_a_configuration_no_checked_route_uses:_refused)
- v edn_fir s2 x2: NO-CHECK [gendyn_v/10] GENSIM-REFUSED-generate(DSP48E1_c_000003:_MREG=1_is_a_configuration_no_checked_route_uses:_refused)
- v edn_fir s4 x4: NO-CHECK [gendyn_v/11] GENSIM-REFUSED-generate(DSP48E1_c_000003:_MREG=1_is_a_configuration_no_checked_route_uses:_refused)
- v edn_fir s4 x2: NO-CHECK [gendyn_v/17] GENSIM-REFUSED-generate(DSP48E1_c_000003:_MREG=1_is_a_configuration_no_checked_route_uses:_refused)

## gensuite_x2a (done 21:41:48Z; checkout 2964d84243, generator gen_md5 195dfdd5 = HEAD's, gs_task v2, nextpnr 8eb763d9512916cd npnr_a18, gcc 13.3.0 -O1, faithful mode): 18 SAME, 3 NO-CHECK, 0 DIFFERS / FAILED / TOOL-FAILED / REF-CUT-SHORT
Judged task by task from result.txt (keep/tally/gensuite_x2a.tsv). PREDICTION (request header): SAME on all 21.
| task | route | status | runs | edge | traces | why |
|---|---|---|---|---|---|---|
| 1 | part a varshift s1 x4 | SAME | 9/9 | yes | 2/2 | every judged run, edge, both trace windows |
| 2 | part a digitdiv s3 x2 | SAME | 9/9 | yes | 2/2 | every judged run, edge, both trace windows |
| 3 | part a twoloops s3 x4 | SAME | 9/9 | yes | 2/2 | every judged run, edge, both trace windows |
| 4 | part a twoloops s4 x4 | SAME | 11/11 | yes | 2/2 | every judged run, edge, both trace windows |
| 5 | part a iterative_sqrt s3 x4 | SAME | 13/13 | yes | 2/2 | every judged run, edge, both trace windows |
| 6 | part a varshift s3 x4 | SAME | 11/11 | yes | 2/2 | every judged run, edge, both trace windows |
| 7 | part a digitsum s2 x2 | SAME | 11/11 | yes | 2/2 | every judged run, edge, both trace windows |
| 8 | part a digitdiv s2 x2 | SAME | 11/11 | yes | 2/2 | every judged run, edge, both trace windows |
| 9 | part a digitsum s3 x2 | SAME | 9/9 | yes | 2/2 | every judged run, edge, both trace windows |
| 10 | part a xorshift s4 x4 | SAME | 19/19 | yes | 2/2 | every judged run, edge, both trace windows |
| 11 | part a xorshift s2 x4 | SAME | 9/9 | yes | 2/2 | every judged run, edge, both trace windows |
| 12 | part a ipow s2 x2 | SAME | 11/11 | yes | 2/2 | every judged run, edge, both trace windows |
| 13 | part a lfsrfind s2 x4 | SAME | 13/13 | yes | 2/2 | every judged run, edge, both trace windows |
| 14 | part a lfsrfind s3 x4 | SAME | 11/11 | yes | 2/2 | every judged run, edge, both trace windows |
| 15 | part a lfsrfind s4 x4 | SAME | 11/11 | yes | 2/2 | every judged run, edge, both trace windows |
| 16 | part a lfsrfind s1 x2 | SAME | 9/9 | yes | 2/2 | every judged run, edge, both trace windows |
| 17 | part v prime s2 x2 | SAME | 11/11 | yes | 2/2 | every judged run, edge, both trace windows |
| 18 | part v prime s3 x2 | NO-CHECK | 10/10 | yes | 2/2 | the rung past the first failing one: vvp's search STOPPED before it (never judged), no trims in the reference -- the ONLY unchecked item |
| 19 | part v usqrt s3 u4 | NO-CHECK | 22/22 | yes | 2/2 | the rung past the first failing one: vvp's search STOPPED before it (never judged), no trims in the reference -- the ONLY unchecked item |
| 20 | part v usqrt s1 u4 | NO-CHECK | 8/8 | yes | 2/2 | the rung past the first failing one: vvp's search STOPPED before it (never judged), no trims in the reference -- the ONLY unchecked item |
| 21 | part v bit_count s4 p8 | SAME | 7/7 | yes | 2/2 | every judged run, edge, both trace windows |
- Part a (16 routes = gensuite_a's 14 NO-CHECK @ANE + 2 preempted): 16 SAME. These close part a: 89 / 89 SAME at full
  level (73 of them on the older generator, item 3).
- Part v (5): prime s2 x2 and bit_count s4 p8 SAME; prime s3 x2, usqrt s3 u4, usqrt s1 u4 NO-CHECK by the
  never-judged-rung rule (item 6). Their x runs (the refused @ANE runs of gensuite_v) are now SAME: d5 / d17 / d3 m0
  ValueError lines identical on both sides, benchres md5 equal.
- The prediction held except those 3 (the header did not foresee v2's rung rule).

## Provenance (every result line read, 22:1x UTC)
- x2a 21 / x2c 36 / x2r 33 result lines: gen_md5 195dfdd5, nextpnr 8eb763d9512916cd (npnr_a18), level=full; every SAME has
  edge_same=yes and traces=2/2. gendyn_a1 73: dg gen_md5 48771fde, nextpnr 6e5d224472232d5d (the image's TC).
- gensuite_a / b / c / v: gen_md5 184db0e5, nextpnr 8eb763d9512916cd (gs_task v1).

## Other parts, how each class was judged
- gensuite_x2c (checkout 80387e3b99, gen 195dfdd5; part c at full level vs a FRESH vvp of every judged run): SAME = every
  run.log byte-identical to the fresh vvp's, verdict / benchres equal, edge replayed equal three ways, 2 / 2 traces.
  REF-CUT-SHORT tasks 6 / 16 = the two GS_NOREF runs named in the request (item 5); all their other runs SAME and the
  stored rows agree (stored=same:12 / same:11).
- gensuite_x2r (checkout e16fce0a4e, gen 195dfdd5; part R, file references ref2/): SAME = 5-9 runs by verdict + benchres +
  per-line md5, edge, 2 / 2 traces. NO-CHECK tasks 19 / 20 = the DPORT refusal (item 1): runs 0 / 5, refused 5, every
  rung refused at generate time (nothing ran, nothing compared).
- gendyn_a1 (checkout 702a60bb45, dg gen_md5 48771fde = HEAD's, Dynamatic nextpnr 6e5d224472232d5d): SAME = every
  reference sweep row (cols 1-12) and the row set, edge.txt, flip.judge, a fresh vvp at EDGE and FIRST_FAIL byte-identical
  (log + judge + dumps), a 3 us trace IDENTICAL, route check ok (62) / ok-names (4, local K = 8 references built under
  another root). NO-CHECK: the 7 predicted reference artefacts (item 7). The prediction in the header held exactly so far.

## Preempted (no exit code, no result.txt) -> rerun drafts (NOT filed), keep/rerun/
- gensuite_x2c task 7 (quadrec s1 u8 split A; FAILED 16:29Z after 58 min): keep/rerun/gensuite_x2c_r7.sh (array=7, body =
  x2c's byte for byte, NAME kept for the route lookup; merge with task 8 by x2/gs_merge.py). File only after x2c drains
  (journal 17:13) and after grepping requests/ (none found at 21:5x).
- gendyn_a2 task 109 (countloop s2 x4; FAILED 22:56Z after 4 min 29 s, log ends after the job line, dg.log empty):
  keep/rerun/gendyn_a2_r109.sh (array=109, time 60, body = gendyn_a2.sh's byte for byte; nothing under
  research/data/speed/gen or research/tools/dyn38 changed since its checkout a19d13f47e). Grepped JOURNAL and
  research/cluster/requests/ at 00:1xZ: no rerun filed. Prediction SAME (the request's local check ran this route: SAME).

## The switch chain at HEAD d8b4c087c4 (research/data/speed/held/CHAIN_recut.md) -- keep/CHAIN_HEAD.md
- All six re-cut patches apply in order at d8b4c087c4 (git apply --index), md5s unchanged (5b2ed403, 2c83a8b4, b83abb30,
  9b76eebf, 600a3245, 53f6e7c4). No re-cut needed: no commit since ce1dacd0f9 touches a chain file (blob check over the
  942 changed files). Final tree b62e264d; memo-key subtrees = CHAIN_recut.md's; landing pin values unchanged
  (PIN38_DYN38 b2786ad7..., PIN38_GLS 57c2c91a..., PIN38_GEN ec32884a1133f3f5).
- Its own checks re-run on that tree: syntax 55 sh / 13 py 0 failures; negctl_v2 38 / 38 and negctl_dg 17 byte-identical
  summaries; pin38 stage / negative pattern identical; gen_annot's 30 defects identical; earlystop's controls (Dynamatic
  xbingcd 8035, ours quadrec s4 x8 d6) identical. End-to-end routes: see CHAIN_HEAD.md.

- 22:22Z snap: gendyn_a1 done (67 SAME, 7 NO-CHECK as predicted; task 54 video_filter s1 still shows PENDING in the tally). gendyn_v (24 SAME so far): 8 NO-CHECK = every edn_fir route (s1-s4, x2 and x4), refused at generate: "DSP48E1 c_000003: MREG=1 is a configuration no checked route uses: refused" -- a second DSP refusal class besides DPORT (share_test_2). The switch's vvp fallback (owner 22:12, item a) covers both; the DSP modelling helper should be told about MREG.

- 00:10Z 2026-12-23 snap (cluster 75ec9af52e): gendyn_a2 done (73 SAME, 2 NO-CHECK, task 109 preempted), gendyn_v done (67 SAME, 8 NO-CHECK edn_fir MREG), x2c 38/40 (tasks 8, 15 running), x2r done. No DIFFERS outside gensuite_c's 4 (part c, superseded by x2c at full level).
- 00:22Z 2026-12-23 FINAL (cluster 8422d589c5): unchanged since 00:10Z; x2c tasks 8 / 15 still RUNNING. Watcher stopped by PID (coordinator: finish now). switch_land landed as ea374ddf62 (patch md5 b47bd7d3 = keep/switch_land/'s).
