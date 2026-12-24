# Pick round 4 (main, 2026-12-24 ~22:35Z): fibu8 joined; fibcall's pick final and unchanged; partial pick2b / pick3a held out

**Inputs:**
- origin/claude/cluster e60b73a5708: every results/dyn*/ result.txt / cols.tsv / status.txt archived into a scratch
  checkout's results/ (6341 result.txt).
- `pass2.py --requests <union> research/data/dynbuf`, where <union> = research/cluster/requests/*.sh plus
  research/data/dynbuf/withdrawn/dynbuf_pick2a.sh (as in round 3). rc 0. pass2's p2 wrapper check found no
  held-out row whose env differs from its pick's.

**Collect:**
- cols_p1: 2269 -> 2296. Added: fibu8's 27 seed-1 rows, dynbuf_fibu8oma (on-merges s1-5) and dynbuf_fibu8ma (22
  placements).
- cols_p2: 190 -> 214. Added: dynbuf_pick2b 5 rows and dynbuf_pick3a 19 rows, both still running ("submitted" in
  status.txt).

**Joined scope:** PLC / ARMS / refused = research/data/dynbuf/{placements,arms_all,refused}.tsv + rolled/'s + fibu8/'s
(headers dropped). md5 59c1324fae91 / eb704d692504 / 8fa2ea2e6176. Without fibu8/: 82b8cea419ae / 72e64165b177, as
round 3. Commands as in pick2/README.md (pick.py pick / table).

**Picks: none moved** (picks.txt byte-identical to round 3's, ca50d421a511). fibcall stays front_val_u4__fpga20_32
(seed-1 figure 1805.7 ns), now over 45 candidates with 0 missing. Neither the 22 u8 placements nor the u8 on-merges
(the same fixture as ours) beat it. The fibu8 question (weekly review 1f) is answered: Dynamatic's best fibcall is the
u4 placement.

**table_all.tsv** (md5 f2cb4642812f):
- Newly held out: countloop 0.971, countnegative 0.554, image_resize 0.484, iterative_sqrt 0.670, test_memory_10
  0.724 (4 seeds each); prime 0.637 (3); ipow 0.643 (1).
- Picks with >= 4 held-out seeds: 42 -> 47; geomean factor (pick / on-merges, sign-off) 0.509 -> 0.524.
- Still being routed: ipow, mul_example, vector_rescale (pick2b); prime, video_filter (pick3a).

## Round 4b (~23:17Z, origin/claude/cluster 8a73f0da0b8): pick2b and pick3a done

pass2.py as above: rc 0. cols_p2 214 -> 230; picks.txt unchanged.
- **table_all.tsv** (md5 7daafba789c6): ipow 0.666, mul_example 0.122, prime 0.646, vector_rescale 0.151,
  video_filter 0.173, now 4 seeds each.
- **Every OK pick has >= 4 held-out seeds** except fold64: 1; its other held-out seeds are CONTROL-FAILED.
- **52 picks; geomean factor 0.491.**
- **mk_kernel_table.sh at this state** (origin/claude/cluster 8a73f0da0b; v34c still 6 tasks short): HEADLINE ours SLOW_MAX /
  Dynamatic 4.2 = 1.706 over 40 kernels (the 37 only: 1.542 over 30; validation only: 2.311 over 10).
