# cov34: why v34c routes are NOT-CLEAN when they are not violating (helper cov34; NOT LANDED)

Main wrote this README from the helper's final message and PROGRESS.txt. The harness does not let subagents write .md files.
Helper cov34 ran twice: first from 00:06Z 12-25 (CPUs 21-23, cut short by the job's requeue), then relaunched from 12:26Z on
node3202 (CPUs 52, 54, 56, 116, 118, 120).
Every time in PROGRESS.txt / MANIFEST.txt comes from `date -u`. The time on its final message ("16:35Z") was estimated; the
manifest was written 16:25:45Z and main read the message at 16:27Z.

## What it is
v34c's NOT-CLEAN rows fall into classes A-D (the brief): checks that could not certify a hop and fell back to a gating row.
The patch reads each class's structure so the check runs instead of refusing:
- **A, prime R!:6** (race_find.request_chain): the steer's request reaches it through ucond_br10_j, br10's steer half and
  the br1x joins, not on a join reading the link's line directly. The chain is walked and a hop is taken only where it
  WAITS (corner_audit._waiting_pins, formal A116).
- **B, iir and ns_search G I-capture** (station_row): iir's latch-close loop crosses the bench's req_core, an FDCE whose
  asynchronous CLR has no SR->Q arc in either SDF (a 0 ps SR->Q hop in the two L-close walks only, must-be-later). In
  ns_search the station's done reaches the link only through cond_br6's join and steer half (rule I's rise leg).
- **C, Ix fallback** (corner_audit): crcu8's two join inputs share one physical pin ("I3I2 "), so Needs is evaluated with
  them tied. fold64 / varshift: the bd_mux OR rise is taken in A118 mode C together with a new gate-only row SH (A123's
  suggested row). v2 fixes v1's SH walk through S's own closed latch (v1 read -2150 / -796 on xbingcd x2 s4, a shipped
  CLEAN route; v2 +3392 / +1554).
- **D, iterative_sqrt u8 s1** (tighten.muxn_decode_sites): synthesis split the 17-input mux's decode over LUTs; head read
  none of it (G 'W-unmeasured' + G '? skew': unfixable gaps, so the in-place sizer stopped at it=1 with "none fixable by a
  line"). D1 reads split decodes; rule E then measures 17 negative rows (slow -5180..-1764, fast -2694..-919), all
  line-fixable on the select link ulink_n_index_179.
- New gate-only row SH (corner_audit GATE_ONLY = {J, Ch, F', SH}).

Patch to land: `patches/cov34_on_v341d_alt.patch` (v2, md5 5dc7740b): tighten.py, corner_audit.py, race_find.py,
station_row.py, research/data/signoff/tests/cov34_test.py. Its rule code on 4132ded57d6 is **95857d0dd750** (landed head:
349d36eebe26). The v1 patches and the parts A/B/C1/C2/C3/D1/D2/T are kept for the record.

## Main's checks (landing/)
- `git apply --check` on 4132ded57d6: OK. rule_code.sh after applying: 95857d0dd750 (the helper's number).
- Unit suites on that tree: 23 of 23 rc 0 (landing/units_4132ded_cov34v2.txt), including cov34_test v2 (26 ok) and
  test_v341d_rule.py.
- Control: cov34_test.py v2 on the unpatched head: rc 1, 23 cases FAIL (landing/cov34_test_on_head.txt).

## The helper's results
**Landed-tree rejudges** (rj_landed_summary.txt; L0 = 7b0cc767326 rule 349d36eebe26, L1 = L0 + v2 rule 95857d0dd750;
each route rebuilt equal to the farm's sdf / fasm on npnr m13 9bddef0ae9102339): 14 routes, 12 NOT-CLEAN -> CLEAN.

| route | L0 (landed) | L1 (+ cov34 v2) |
|---|---|---|
| prime x2 s1 | R!:6 | R:2, -160 / -150 (line-fixable, kappa 0.105 < 0.13) |
| prime x2 s2, s3, s4 | R!:6 | CLEAN |
| iir x2 s1-s4 | G:2 | CLEAN |
| ns_search x2 s1-s4 | G:2 | CLEAN |
| crcu8 u4 s5 | Ix:1 (-740) | CLEAN |
| fold64 x2 s1 | F':2 + Ix:2 (-1470) | F':2 (-504 / -395, v34.1d's own row at ulink_n32 stage[1] uack, identical without cov34) |

**Negative controls** (neg/, gls/):
- A: +1000 ps on prime s1's two chain wires is caught statically (corners 641..749 -> -359..-251 ps; head's race_find
  skips that steer on both files). GLS FAST_MIN with +3000 ps on the same wires: the monitor catches it (condition vs
  request open min 953 -> -2047 ps).
- B: +3000 ps on iir s1's ulink_n5 64 data-pin wires: S 1255 -> -1745 slow, -902 -> -3902 fast (base runs). GLS FAST_MIN
  with +9000 ps: the bench FAILS 0/1 (result signature mismatch) and the monitor sees a data change 1915 ps after a close.
  ns_search s1 GLS at FAST_MIN passes 13/13, and the monitor's worst setup-to-close is 8560 ps against a static +1453.
- C: GLS FAST_MIN with +10000 ps on fold64 s1's ulink_n53__4 stage[0] data pins: the bench FAILS 5/10 and the monitor
  reads data-before-open 2106 -> -7853 ps; statically Ix 3836 -> -6164 slow. The unit SH NEG (S's node wired straight
  into the consumer) reads -2410. The xbingcd v1 false row is a unit check that fails on v1.
- A tooling error found and fixed by the helper (PROGRESS 03:32:57Z): its first NEG files carried a comment on each changed
  INTERCONNECT line, which annotation drops (34 SDF warnings), so the planted delays were not in the first rule-E
  fix-control run. That run is not a result. Every GLS quoted here printed annotate DONE with 0 SDF warnings.
- D: the rule E FIX CONTROL adds +6000 ps on the 17 request INTERCONNECTs. Statically the rows move to +820 slow /
  +3306 fast. GLS FAST_MIN then passes 12/12 with no x and no runt under 1000 ps on 1150 nets; the clean route FAILS
  0/12, with x on 14 sel nets. Static <= GLS at every decode top. Rule W NEG: +10000 ps on the acknowledge feedback gives
  166 of 272 W rows negative; the bench still passes because the 12 vectors never bring the next token within ~420 ns.

**Census** (summary/summary_all.txt, rc_table_all.tsv): polf's 128 rcache routes (npnr a18 8eb763d9512916cd).
- 126 covered, 243 route x corner pairs. Base runs compare head f21ecea3e632 with cov34 v1 b6243e8bd180.
- Rows were only added: SH 2127, S 2. No existing margin changed. Gating gaps fell in 13 pairs (810 S-cut gaps on 5
  varshift routes) and rose in none.
- Not run: the 2 x8 iterative_sqrt s2 entries (~5 GB each; the trimmed one is covered at slow by summary/isq2_rows.txt).
  8 fast pairs were refused by both trees (older SDFs without FAST_MAX).
- v2's SH change was rerun on the two routes whose v1 SH rows were < 0 (summary/cens3_v2.log).

**Class D farm census**: of the 270 v34c tasks with rj reports, only iterative_sqrt u8 s1 has a decode head could not
read. 73 have bdc_muxn decodes, and head read every one (single-LUT decodes).
- rcache (summary/muxn_scan_summary.txt): 301 routes. Head reads 123 muxes and cannot read 3. Those 3 are every 17-input
  mux in the cache: the class D route, plus iterative_sqrt x8 s2 sdf 17bf97cb (rj_ship_x8/7, rejudged NOT-CLEAN G:2 under
  rule 6ad3ba5224b9, npnr a18).
- 17bf97cb never ran on the board. Board item 77 stayed a draft, and item 79's v32s234 left it out because the farm
  rebuild gave another sdf. Its GLS (gls/): FAST_MIN PASS 12/12, but 21 runts < 1000 ps and x on 11 umux3 decode nets.
  The E monitor's open slack is negative at all 17 decode tops (-313..-1916 ps), also after the first tokens, so the
  glitches are on real (stale-index) decodes. With D1, its base run gives 17 E rows -1823..-4978 ps (slow), all
  line-fixable.

## Decision: not landed yet
1. The formal premises are open: Q-CHAIN, Q-ASYNC, Q-SLEG, Q-TIED, Q-ORSH Q1-Q5 and Q-MUXN (formal_questions.txt).
   Classes A-C can turn a NOT-CLEAN row into CLEAN, which is the fail-open direction. They wait for formal, as polf
   waited for A124. Posted in research/ONCALL/formal.md.
2. SH gates. The census reads base runs, not judged rows, so the v34c table must be rejudged under 95857d0dd750 before
   the patch lands. One SH row is loose on a route that is NOT-CLEAN already: usqrt u4 s2 reads -163 slow because of a
   FASTFALL side tap. That is Q-ORSH Q5, not implemented; the longer number stands.
3. v34d (filed at 7c133f9a399) is pinned to rule 349d36eebe26. A landing now would make its resume parts FLOW-FAILED.
D1 alone (G -> measured E rows) is the fail-closed direction and is not held for formal. It still moves the rule code, so
it goes into the same landing.

## Not shown
- No formal answer.
- The census reads base runs, not the judge's rows.
- GLS ran 10-13 vectors at 2 corners, with no scatter.
- No sizer acceptance run on D (an x8 sizer run is over 10 GB). No rebuild of the shipped x8 s2 with the padded line.
- varshift and iterative_sqrt were not rejudged on the landed tree.
- Nothing ran on the board.
