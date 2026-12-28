# Pick round 3 (main, 2026-12-24 ~20:50Z): next1a / next1b collected, pick2a's 8 finished rows kept; held-out wave dynbuf_pick3a

Inputs: origin/claude/cluster 4c6e9902eed (every results/dyn* dir's result.txt / cols.tsv / status.txt archived into a
scratch checkout's results/: 120 dirs, 6105 result.txt). pass2.py --requests <union> research/data/dynbuf, where <union> =
research/cluster/requests/*.sh plus **research/data/dynbuf/withdrawn/dynbuf_pick2a.sh** (the request as the farm ran it:
byte-equal to d866b4d7383's, the commit its status.txt names; recovered from 4a73d309d42^). Why: pick2a was withdrawn
(4a73d309d42) with tasks 1-8 (fill / horner seeds 2-5, env correct) already OK; without its request file pass2.py's scope
rule drops them, and the 4.2 table would lose 8 valid held-out routes. Its cancelled tasks 9-13 have no result.txt (log
only) and 14-24 never ran, so nothing of the wrong-env rows is read (env_check.py on routes_pick2.tsv lists them).

Collect: cols_p1 2239 -> 2267 rows (next1b's 29 seed-1 rows, next1a's earlier), cols_p2 182 -> 190 (pick2a's 8), cols_p2_pb
17, cols_pb 440 unchanged. PLC / ARMS / refused = research/data/dynbuf/{placements,arms_all,refused}.tsv + rolled/'s
(headers dropped; md5 82b8cea419ae / 72e64165b177 / 8fa2ea2e6176). fibu8/ is NOT joined yet (its 27 rows are submitted,
not routed: joining it now would hold fibcall's pick as missing 27). Commands as pick2/README.md (pick.py pick / table).

**Picks: 1 moved**: test_memory_10 front_val__fpl22_100 -> front_val__fpl22_82 (a next1 placement, seed-1 figure 469.9 ns);
it leaves the 4.2 geomean (n_pick 0) until held out. countnegative / iterative_sqrt / video_filter, which waited for next1,
keep their round-2 picks (now final: missing 0). ns_search shows "missing 2" (next1fxa's fpga20_12 / fpga20_24, submitted):
its pick is not final. fibcall's waits for fibu8. table_all.tsv: 43 held-out picks (fill 0.843, horner 0.629 now held out;
test_memory_10 out), geomean factor 0.514 (round 2: 0.505 over 41). md5: picks.txt ca50d421a511, table_all.tsv
8faacdcbecc2, cols_p1 f94af73e522b, cols_p2 b3517817828f.

**Held-out wave dynbuf_pick3a** (24 rows, routes_pick3.tsv): seeds 2-5 of the 6 final picks with n_pick 0 and nothing
pending: countloop and prime (moved at 27c0473c0da, crpr_u), countnegative / iterative_sqrt / video_filter (round 2),
test_memory_10 (this round). image_resize / ipow / mul_example / vector_rescale are in dynbuf_pick2b (submitted).
- **Wrapper env, checked before filing** (research/tools/dynbuf/env_check.py, new): mkreq.py WAVE pick first gave video_filter's
  rows (a rolled pick, rolled/routes_f22r.tsv row 177 routed with WRAP38_PORTB=1) the default wrapper: the pick2a slip
  again. Fixed in mkreq.py: a pick wave reads OUTDIR/*/rtl_scan.tsv too (one key with two decisions stops it) and runs
  env_check before writing anything (exit 1, nothing written). The patched mkreq.py regenerates round 2's 24 rows equal to
  pick2a (fill / horner) and pick2b (the hand-fixed rows), env / form / tables, 24 / 24; NEG: with rolled/rtl_scan.tsv
  hidden it refuses the 4 video_filter rows (rc 1, no file). test_env_check.sh (synthetic P1 / N1-N4 + the committed
  routes_pick2.tsv: 12 rows WRONG, routes_pick2b.tsv: 0) PASS; the 14 other dynbuf tests PASS on the patched tree.
  routes_pick3.tsv: 24 / 24 ok (8 with WRAP38_PORTB=1: test_memory_10 from scope_all's scan, video_filter from rolled's).
- Manifest: the 6 fronts' 281 lines of fronts_manifest.sha256 checked against $SHARED/dyn38: rc 0; NEG (one hash
  character changed) 1 FAILED, rc 1.
- TIME 40: the same kernels' farm history: seed-1 rows 1:33-3:16 (f20 / f22 / f22ra / next1), held-out GLS rows up to
  10:05 (pickb video_filter s2) and 4:04 (pickb prime s2): ~3 x 10 min, rounded up.
- Start-test: see header_vars_pick3.txt / the request header.
