# T273 B1 (ixrow v2 chain check): auditor helper b1. STATUS: FINAL (18:00Z)

Trees:
- research 3b2977bb53 (my own worktree rs, used read-only apart from the walk .so build).
- Copies I made and patched (no git operations):
  - st = rs with the R1 stack: racemc_sd0 b1fa0f6f, a115_raw 1955e5b6, rulefast combined_at_a3cb d15e2a76, ixrow_v2 c9c2969f, benchclk fe64048a.
  - ld = rs with land34's landing.patch d84ec212 (v34 stack v3).
  - st_dbg = st plus print-only hooks (CA_DBG_W).
  - fx = st plus formal's ix_facts.patch 6b643fb4.
  - sx = st plus my strict variant (out/strict_fall_subset.patch).
- formal 700651f058 (fm, read-only).

My scripts are in out/scripts/ and their outputs in out/*.txt. Routes, GLS work dirs and mutant trees are in /tmp/bot/t273/b1/{rc,gls,work} (not in out/, because of size).

Routes I rebuilt from private copies of the rcache entries (md5 = $SHARED originals, out/rcache_copies.txt), trimmed with HEAD's trim_lines.py (blob 550f0e79 = each spec's BUILD):

| route | SDF | trimmed fasm | farm match | bit |
|---|---|---|---|---|
| sqrtsub s2 p8 (rj179) | ab5f89df | f6dda744 | spec / farm | BITCFG df2ed184 = farm |
| ipow s4 p8 (rj155) | 3095f4f9 | 1d1b0be4 | farm | not built |
| digitdiv s1 x2 (rj136) | e41f29c3 | 3f08c06f | farm | BITCFG bbb2ece0 = farm |

xray code is ea6410d1b51a93e5 on all three. Bits were built with the npnr_a18 TC's fasm2frames / xc7frames2bit.

## Verdict table

| id | claim quoted | verdict | evidence (files under out/) | note |
|---|---|---|---|---|
| B1-1 | "ixrow_v2.patch (c9c2969f)"; "the land34 stack v3 ... includes ixrow v2" | CONFIRMED | md5 c9c2969f0ffc95e348ce13ae939a94eb. `git apply --check` passes at HEAD 3b2977bb53; the patch also applies in st's stack order. land34 landing.patch (md5 d84ec212, $SHARED/helpers/land34/keep) applies at HEAD: there is no code change in research/tools, cells or bdc between 26ab27ce75 and HEAD. In ld, `_reach_one_edge`, `_leg_pins`, `_waiting_pins`, `_waiting_fail` and `rule_i_cross` are byte-identical to st's. ix_onedge_test.py: PASS on st and ld, FAIL on HEAD (NOJSON). | The landing adds part 9 (ixtwin 1e353d03): under signoff_audit's twin, `_leg_pins` searches the MIN-twin edges. All my route checks use the band rule (corner_audit), not the corner rule (twin). |
| B1-2 | "each leg's chain must wait at every step, else fall back" (A116 Q-IX1), as coded | CONFIRMED against A116; OVERSTATED against A118 (OR falls) | Code: st/research/tools/corner_audit.py (see the code map below). scripts/cellwaits.py puts every library and bdc LUT into a nextpnr-format routed JSON with permuted pins and asks `_waiting_pins` about every pin and edge (cellwaits_v2.txt; 83 accepted steps condensed in cellwaits_summary.txt). It compares each answer with my own Needs evaluation and with A116/A118. | `waits` is Lean `Needs` (pin at old, ties and rst fixed, own state at old). On every step, v2 = my truth table, except A116's protocol-fact falls (steer req, mux ctl_req, `.chain.g` AND either pin). Side rules reject mux/steer s, arbiter q and A0 (by net), the muxn index, c_next, ignored pins and OR rises. R0 (ustate O5) is rejected on both edges, i.e. stricter than A118. The I5 LUTs (uhold, ucapen, uhphase, uspec, link_dc) are accepted only where the truth table waits; none of them is treated as waiting when it is not. GAP: OR falls are accepted by truth table (bd_mux uor, bd_merge uor/usel, compute uhold, dr2bd either, FASTRISE, steer uack). A118 asks a per-input certificate there; v2 has none. |
| B1-3 | "HEAD's -2..-101 ns Ix rows are loose walks (a gated line's fall-only side tap)"; v2 makes them CLEAN; "test ... whether the request path really waits" | CONFIRMED on 2 routes | Own GLS: research's gensim run by bench_gate on my bits, with `-trace` into a FIFO (scripts/gls_trace.sh, gls_trace2.sh). My own checkers (scripts/chain_trace_check.py, chain_trace_check2.py) read v2's accepted rise and fall chains from st_dbg and test every token. **rj179** n13 -> n139_folink, 85-node rise chain: 0 errors in 245 tokens. Measured minus v2, rise / ack / fall: band 0.20 +0/+14/+103 (gls_b020_check.txt); band 0.31 with chains at 0.20 +0/+11/+140 (gls_b031_check.txt); FAST_MIN +0/+42/+38 (gls_fastmin_check.txt); draw 3 with scatter, order OK (gls_draw3_check.txt). **rj136** n24__0/1/2, ups n19__2 and n17__1, 322-node rise chain: 0 errors in 6 pairs x 18 tokens at 0.20 and at 0.31, and x 17 tokens at draw 3. Measured minus v2 >= 0 on every leg; least 0 (gls_dd1_*). All 7 GLS runs PASS 13/13 (rj179) or 18/18 (rj136), EQUIVALENT (gls_runs.txt). | Checks per token: every chain node at its old value when its leg starts; each edge follows its predecessor's; no extra edge in the leg. v2's rise equals the simulated rise, so it is not loose. HEAD's implied rises (close - ack - fall - close_rel) are 2328 ps (rj179) and 2114 ps (rj136). The simulated rises are 24977 and 94022 ps. HEAD took the gate tap (g[80]/A1, g[317]/A2) as a rise, as claimed. |
| B1-4 | "Find a case the 8 mutants miss"; the check is sound as coded | REFUTED (soundness rests on A116 premise (d) for fall legs; research's test misses 10 of my 11 weakening mutants) | scripts/own_neg_test.py: 8 synthetic designs, each with a real chain via a skipped link and a 3000-ps decoy into the pin under test. ORRISE, MUXS, ARBQ, PREQ, DTAP and IGNORED fall back. **ORFALL and STEERFALL: MISS.** v2 close 5800 / margin +1420; the real u- -> w- goes through m, about the old walk's 2700 / -1680. The decoy is an OR input fed by a C whose sibling never rose, or the inactive half of a steer: every step waits by truth table, but no node rose. formal's ix_facts.patch with CA_IX_ORFACT=C CA_IX_ORFALL=1 ALSO certifies both: "fall leg certified with the OR facts (mode C+fall)" (variants.txt). Mutants (scripts/mutate_v2.py, MUTANTS.txt): ix_onedge_test kills only X9. My NEGs kill X1, X2, X4, X7, X8. X3, X5, X6, X10 and X12 survive both. | A waiting fall chain bounds the fall only if each of its nodes rose in this handshake. Nodes on the accepted rise chain did rise (backward induction from w's rise); other nodes rest on premise (d) and Q3 (code read, untrusted). My strict variant requires every fall-chain LUT output to lie on the accepted rise chain (strict_fall_subset.patch, 27 lines). It passes ix_onedge_test and all my NEGs, and changes NO Ix row on rj179, rj155 or rj136 at either band (variants.txt). On those routes, every pair whose fall chain leaves the rise chain sits in a row v2 leaves at HEAD's margin (24/24 row-bands). |
| B1-5 | corpus before/after numbers (data/v2_corpus_table.txt) | CONFIRMED | scripts/corpus_recompute.py parses research's per-arm verdict TSVs and diffs 94 items (verdicts and Ix rows): 0 differ (corpus_recompute.txt). My own rule runs (scripts/run_rule.sh, HEAD = rs, v2 = st/st_dbg) give Ix rows identical to research's TSVs for every row, both arms, both bands, on rj179, rj155 and rj136 (own_rule_vs_research.txt). | For fofall_a1 (106, 178, 66, 42), research's "HEAD" arm files are R1stack4 "s4". prime s1-4, v33b, fofall_a1/a2 and il3_R1 were checked from files only. |
| B1-6 | if_loop_3 s1 (rj97): "walk crossing link n27 into the other branch's token via c_next"; v2 makes it CLEAN | OVERSTATED (CLEAN does not come from a chain that waits at every step); UNVERIFIED on the route | scripts/fall_only_scan.py over all of research's v2 verdict TSVs (fall_only_scan.txt). Exactly 2 rows in the corpus change verdict through a fall leg kept after the rise leg fell back: rj97 / il3_ship trueResult_26 (+18393/+6297) and falseResult_27 (+23452/+11872). Research's dump rj97_if_loop_3_trueResult_26_dump_0.31.txt: fall 118342 ps = n30 -> umux3.uj1 -> umux3.uor (OR fall) -> 441-element line -> ucond_br13_j g2 -> w; the rise "fell back: rise at uor". | This is the B1-4 step on a shipped route: nothing v2 checks shows that umux3.uor or its line rose for n30's token. It holds if s selects y whenever n30's data reaches w (premise (d) + Q3). Formal: "il3's shipped route not run". Under my strict variant both rows would fall back, presumably to HEAD's -89223/-101411 (not run). The n27/c_next diagnosis matches research's dump; I did not reproduce it. |

## Code map (st/research/tools/corner_audit.py, i.e. HEAD + stack; ld identical for these functions)
- 179 RE_LINK_C.
- 575 `_reach_one_edge`.
- 615 `_leg_pins`; 637 the equality with the walk's table.
- 646 `_waiting_pins`:
  - 694 rst = nets on every link C's logical I3;
  - 697-698 steer/mux s are side, their requests fall_ok;
  - 701 muxn index is side;
  - 710 arbiter q / A0 nets are side.
- 751 `waits`:
  - 753 the LUT-exit check;
  - 755/759 side pins / nets;
  - 769 tied / state / ignored pins;
  - 774-777 Needs;
  - 778 protocol-fact falls.
- 785 `_waiting_fail` (790 polarity).
- 823 skip set (link C nodes + latch stops; udone not skipped).

## Not checked (UNVERIFIED)
- rj97's route (if_loop_3 shipped, sdf b00a7679): no rcache entry, and research's private copy is gone. A rebuild needs built_at's in-place sizer in a git worktree (not allowed here). Its v2 margins and a CA_IX_ORFALL / strict run on it are not reproduced.
- The corner rule (signoff_audit twin, part 9) on any route. Prime s1-4, v33b prime, fofall_a1/a2 and il3_R1 beyond their files. No board run. ipow s4 had no GLS (same shape as rj179).
- Premise (d) and Q3 rest on A116's code read; I tested no bdc emitter for them.

## Bottom line
1. v2's check is coded as A116's Needs plus the stated side rules and protocol facts, and the landing carries it unchanged. Every rise step and every non-OR fall step agrees with my truth tables. The I5 LUTs are not treated as waiting when they are not.
2. On rj179 and rj136 (md5s = spec/farm), my own trace checks of research's GLS at 0.20, 0.31, FAST_MIN and a scatter draw show the request waits along the whole chain. v2's legs are <= the simulated ones (rise exact). HEAD's rows were loose gate-tap walks, as claimed. The corpus numbers reproduce exactly.
3. Gap: a fall leg is accepted through an OR input or a steer half whose node never rose. Two synthetic NEGs get +1420 where the real margin is about -1680. formal's A118 patch (mode C + ORFALL) certifies them too, so only premise (d) guards these steps.
4. The fix is cheap: require fall-chain nodes to lie on the accepted rise chain. It changes no row on 3 routes. Only if_loop_3's 2 shipped rows depend on the gap, and their CLEAN stays UNVERIFIED.
5. Research's unit test kills 1 of my 11 weakening mutants (my NEGs kill 5 more; 5 survive both). The corner-rule (twin) path, rj97's route and premise (d) itself are UNVERIFIED.
