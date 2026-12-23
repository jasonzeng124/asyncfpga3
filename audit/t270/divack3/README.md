# Audit T270 item 3: divack3's two tool fixes (scale_exact.patch, ceret_dead.patch) -- FINAL (01:43 UTC)

I am the auditor's helper for divack3. The checkouts were read-only: research at 4e068edbed, cluster at 6fb030f8a2. I ran
no git command. Both patches apply cleanly at 4e068edbed (`patch -p1`, no offset). trees/old is the checkout without
.git. trees/new is trees/old plus both patches. trees/neg_* are one-line breaks of trees/new. I used at most 4 cores.

## Inputs I built or found (research's il3 s1 route is not on any disk I can reach)
- **My own routes** (plain routes, no in-nextpnr sizer, npnr_a18 8eb763d9512916cd, built in tree copies, no git;
  build/scripts/build_route.sh, scripts/build_route_ks.sh):
  - routes/dv3: test_divui s1 with divack.patch, at farm task 17's final sizes (UDIVUI0 405 links). Has a .fasm.
  - routes/ctl: the same without divack.patch, at task 33's sizes (UDIVUI0 364). Has a .fasm.
  - build/route_dv3_digitdiv_2: digitdiv s2 with divack.patch at farm task 2's final sizes (task 2 = the first CERET NEG).
    Has a .fasm.
- **Stand-ins (SET cases):** routes/dv3_m50 and dv3_m154 are dv3's xray SDF with UDIVUI0's arcs x0.8176 / x0.8167
  (scripts/scale_sdf_line.py), so that rule A at band 0.31 is -28 / -115 ps.
- **Existing rule inputs:**
  - rulepar's frozen corpus ($SHARED/helpers/rulepar/keep/corpus): usqrt s1 x2 r1-r4, fibcall r1 / r3, test_memory_10,
    test_memory_12, u4_test_memory_12, branchloop s1 p8, fill, horner s2 x8 r4 and r1 (the table below lists those that finished).
  - in-place sizer rounds that other helpers left on $SHARED/helpers (routed.json + nextpnr.sdf + sizes.vh + that
    round's own ca/ outputs). I regenerated xray.sdf exactly as size_step.sh does; copies are in srcache/. Several
    rounds vanished from $SHARED while I worked.
- Every rule run uses the flow's env and argv (corpus knobs.txt = size_step.sh / auto_size.sh rule(): CA_SIZERULE=1,
  CA_FAST=1, CA_PAD_STALL_PS=10, guards 0.90 / 1.10, bands 0.20 and 0.31, then merge_rules). scripts/ca_round.sh.
- **The old tree reproduces the saved outputs:** on 27 of 29 rounds (corpus and sizer) the old tree's proposals, negative rows and verify counts equal the saved ones. The exceptions differ only in the merged rule/ output, by the race step's R rows and the link sizes those rows raise (size_step.sh appends race_pad / race_kappa after corner_audit; I do not run them). Both bands match.

## Verdicts

| # | question | verdict | evidence | note |
|---|---|---|---|---|
| 1a | scale_exact: what does it change, and can a line come out SHORTER than today? | CONFIRMED for what it changes. Research's "lines.tsv byte-identical" (its 2-link stand-in) is OVERSTATED as a general property: lines move both ways, by one element | patch reading; runs/probe/; section 5 | It changes only the verify runs (scale f not 0 and not 1). Base and sensitivity runs are unchanged, so report.txt and the negative_sized.tsv margins are identical in all 33 pairs (real rounds and my routes) and every clean / not-clean verdict stays. Only proposals and the "unfixable" / "line" tag move. Today's per-arc rounding errs BOTH ways. On test_divui's 405-link divider it credits a pad of 1 / 2 / 10 links with +0 / +99 / +1206 ps, where exact is +106 / +212 / +1060 (146 ps too much at 10 links). It charges a x0.95 shrink 4651 ps where exact is 4840. On real rounds: prime s1 r1's divider UDIVUI0 goes 594 -> 595. Today's trim to 594 is short by the rule's own model: exact margin -18 ps, today's re-timing +42 (the line is re-timed 60 ps too long). twoloops s1 r1's UCMPI8 goes 3 -> 2: its exact margin at 2 is +0, on the element boundary (the owner's ~1 ps noise). Band-only moves (merged size unchanged): fibcall r1 0.20 UCMPI0 20 -> 21, valslow2 usqrt r1 0.20 USELECT7 61 -> 60 (exact +21, today -24). My -115 stand-in: 408 -> 407 (exact +97). The fix's line delays equal the rule's own model D(m) within 1 ps (prime: 98373 vs 98372). |
| 1b | scale_exact: is the residual carried soundly? | CONFIRMED | patch reading; runs/probe/ | One residual per class (hop / hop-fed LUT pin / side pin), made fresh for each line in each call, carried in element order. A walk along a line takes a contiguous run of each class, so its error is under 1 ps per class. Nothing is counted twice. Only each class's last residual (under 0.5 ps) is dropped. f <= 1 never raises a weight (decrease_only holds); f >= 1 never lowers one; no weight goes negative. Measured: the request moves by D*(f-1) to the ps at 1, 2 and 10 links, x0.95 and x1.05. A fork equals a fresh process (CA_FAST=0) on every constraint: 3 / 3 on test_divui, 89 / 89 on usqrt r1 (f = 1.0061, 0.4, 0.97), and prime's divider at both sizes. One weak point: parallel arcs of one class break contiguity (under 1 ps per skipped arc). Chain elements have one output, so it does not arise today. |
| 1c | ceret_dead: what changes, and in which direction? | CONFIRMED | code reading; runs/ceret/ | It only drops arcs from ce_return's shortest-path graph. The loop and the IOPATH terms come from the io table, not that graph. So returns only get longer and the gate only gets more lenient; it sizes no line. On all 19 routes: 0 returns shorter. The cut test is tighten.false_arcs() copied (minus canon_routed_cells), plus a guard on non-binary INITs. |
| 1d | ceret_dead: are the cut arcs really dead? | CONFIRMED on 4 routes | runs/dead_vs_fasm_*.txt; scripts/dead_vs_fasm.py | Independent check against the BITSTREAM: the physical 64-bit LUT INIT from the .fasm, with A6 tied high on fractured sites. Every cut arc is dead in the bits: dv3 71 / 71, ctl 70 / 70, dv3 digitdiv s2 2338 / 2338, amscan branchloop s3 (trimmed) 3258 / 3258. NEG: replacing the X_ORIG_PORT map with identity makes the same check flag 44 / 1369 / 1885 live cuts (dv3 / digitdiv / branchloop). Latent caveat, shared with tighten.false_arcs: a LUTRAM's INIT is its initial content, not its function, but the test would read it as a function. The 5 routes I scanned have 0 LUTRAM cells. |
| 2a | task 23's "unfixable" row: a tool artefact, not a circuit failure? | CONFIRMED | cluster results/divack_ab/23; runs/dv3_m50/ | The circuit works: GLS PASS 4/4, bits EQUIVALENT. The row is A -120 ps under a 3169 ps guard (about +3 ns raw). "PAD 377->378 ... STALL: bought +2 ps, undone" is today's rounding; the same mechanism reproduces on my route (3a). But the shipped route really does sit 120 ps inside the guard band at 0.31: "not clean" is real, only "unfixable" is the artefact. The controls hit the same bug: tasks 47 / 50 (one route, -111, "+9 ps") and task 56 (prime s4 ctl, it 1: A -31, UDIVUI0 375, "+1 ps"). Task 56 finished after research's README and is not in its count. All three shipped an earlier clean iteration. |
| 2b | the CERET NEG at the divider's join: a tool artefact? | CONFIRMED as a mechanism (2 kernels, 3 routes). The 4 farm NEG routes themselves are UNVERIFIED (they were built inside nextpnr's sizer; I could not replay that in time) | runs/ceret/dv3/; runs/ceret/dv3_digitdiv_s2/; cluster logs | test_divui s1 (dv3): today's join return is 1596 ps via uhold$LUT6 pin A5 = joined. That pin is dead in the INIT and in the bits. With the cut there is no internal return; the real one is 3063 ps, class ENV. digitdiv s2 (task 2's kernel and seed, my plain route at task 2's final sizes): the join's return is 2346 ps today, again via uhold$LUT6; with the cut it is 4206 ps. Its loop here is 196 ps, not the farm's 1438, so this placement has no NEG either way (gate ok 231 both ways). Farm ctl tasks 33 and 39-44 (HEAD's circuit) print "no internal C-element return", which fits: the short internal return exists only through the dead pin. The 4 NEGs (tasks 2 / 6 / 16 / 23, loops 1438-1829 ps) were all reseeded, so none shipped. |
| 3a | SET case of scale_exact: does it do what is claimed? | CONFIRMED on an independent route | runs/dv3_m50/{old,newset}/rule_0.31/ | Stand-in at A -28 with CA_PAD_STALL_PS=10. Today: "PAD 405->406 ... STALL: bought +0 ps, undone", A unfixable (task 23's signature). Fix: PAD 405->406, verify +78 = -28 + c_lo (106), fix "line". Research's own numbers (il3 s1: +2 vs +130; A -51 -> +72) are UNVERIFIED: their route is not on disk. |
| 3b | SET case of ceret_dead | CONFIRMED on an independent route | runs/ceret/dv3/ | Today 1596 ps via uhold$LUT6; fix: `CERET_GATE ok ... worst_raw=-`. Unset is byte-identical to today. |
| 3c | the other claims in evidence/ | mostly CONFIRMED; one OVERSTATED | runs/ceret/prime_s1_r1_oldhold; runs/dv3_m154/; runs/farm_stalls.txt | OLD-uhold prime s1 r1 (amscan): 2420 dead arcs, the same count as research; 6 / 149 rows longer, 0 shorter, gate line identical. Research had 8 / 149, but it ran on nextpnr.sdf while the gate reads xray.sdf; I used a regenerated xray.sdf. Research's "x0.95 stand-in: lines.tsv byte-identical" is not general: my -115 stand-in gives 408 today, 407 with the fix. Farm STALL scope: 17 of 988 STALL lines are on lines of 200+ elements, all dividers (350-484 links); I found no memory-port one. |
| 4a | can scale_exact's NEG fail? | CONFIRMED for the residual and for ca_fast; the 3-class split is NOT tested | runs/dv3_m50/neg_*; runs/dv3_m154/neg_nores; runs/probe/*negcafast* | Residual dropped (one line): the SET case stalls again (unfixable) and the -115 case gives 408 again. The check notices. ca_fast.changed_pins without the CA_SCALE_EXACT clause: the fork reads +0 / +68 ps where a fresh process reads +106 / +212 (test_divui), and 3 of 89 constraints differ by up to 33 ps (usqrt). Fork-vs-fresh notices, so the ca_fast half is needed. One residual for all three classes: the SET case still passes (+80 vs +78). Nothing in evidence/ shows why three classes are needed; by construction they bound the error, that is all. |
| 4b | can ceret_dead's NEG fail? | CONFIRMED | runs/ceret/*/; dead_vs_fasm --broken | Unset, the patched tree is byte-identical to today on every route (tsv, log, gate tsv), and the dead-pin return comes back. A wrong pin map is caught by the bitstream check. ce_return's 6 unit tests pass with and without the knob. |
| 5 | what would landing change on existing routes? | CONFIRMED: small, and no clean verdict moves | section 5; runs/table_scale.md; runs/summary_ceret.txt | scale_exact, 30 existing rounds (4270 line proposals): 2 merged size moves (one +1, one -1) and 2 more band-only moves, all of one element; 0 negative margins changed, so 0 clean verdicts changed; 0 fix tags changed (the one that did is my stand-in). CPU user 10702 s today vs 10739 s with the fix (+0.3 %, on a shared node). ceret_dead, 19 routes with C-elements: 169 of 4081 return rows longer, 0 shorter. The gate line changed on 2 routes, both test_divui (dv3: ok 641 -> ok "-"; ctl: ERROR -> ok "-"). On the 16 existing sizer / corpus routes it did not change. |
| 6 | should they land unconditionally? | YES for both, in one commit, with 2 small edits (section 6) | auto_size.sh rck_key() / ck_tools(); research/cluster/README.md; PROGRAM 22:23, 22:25, 12-03 18:30 | The opt-in protects no memo key: the key holds the files' committed git ids, so any commit of corner_audit.py / ca_fast.py changes it, knob or not. Farm tasks run at the commit their request was picked up at. Today's rounding is not on the safe side (prime r1: 1 element short), so keeping it does not "protect the margin". |

## 5. What landing changes on existing rule inputs and routes

### scale_exact (old tree vs new tree with CA_SCALE_EXACT=1; the same inputs, env and argv)
"moved" lists the lines whose proposed size differs, old -> new. "neg margins differ" counts negative_sized.tsv rows whose
margin differs (the clean verdict is read from these). "fix tags differ" counts rows whose "line" / "unfixable" tag differs.

| pair | lines | 0.20 moved | 0.31 moved | merged moved | neg margins differ | fix tags differ | verify it 0.20 / 0.31 (old -> new) | CPU user s old / new |
|---|---|---|---|---|---|---|---|---|
| corpus usqrt_s1_x2_r1 | 63 | 0 | 0 | 0 | 0 | 0 | 8->8 / 11->11 | 113 / 117 |
| corpus usqrt_s1_x2_r2 | 63 | 0 | 0 | 0 | 0 | 0 | 2->2 / 3->3 | 92 / 92 |
| corpus usqrt_s1_x2_r3 | 63 | 0 | 0 | 0 | 0 | 0 | 2->2 / 2->2 | 91 / 90 |
| corpus usqrt_s1_x2_r4 | 63 | 0 | 0 | 0 | 0 | 0 | 2->2 / 2->2 | 87 / 85 |
| corpus branchloop_s1_p8 | 138 | 0 | 0 | 0 | 0 | 0 | 2->2 / 2->2 | 159 / 154 |
| corpus fibcall_r1 | 164 | UCMPI0 20->21 | 0 | 0 | 0 | 0 | 6->6 / 9->9 | 204 / 205 |
| corpus fibcall_r3 | 164 | 0 | 0 | 0 | 0 | 0 | 2->2 / 3->3 | 157 / 158 |
| corpus fill | 177 | 0 | 0 | 0 | 0 | 0 | 2->2 / 2->2 | 210 / 214 |
| corpus horner_s2_x8_r1 | 306 | 0 | 0 | 0 | 0 | 0 | 15->15 / 31->31 | 2344 / 2344 |
| corpus horner_s2_x8_r4 | 306 | 0 | 0 | 0 | 0 | 0 | 2->2 / 2->2 | 1676 / 1663 |
| corpus test_memory_10 | 84 | 0 | 0 | 0 | 0 | 0 | 2->2 / 2->2 | 52 / 51 |
| corpus test_memory_12 | 40 | 0 | 0 | 0 | 0 | 0 | 2->2 / 2->2 | 20 / 18 |
| corpus u4_test_memory_12 | 45 | 0 | 0 | 0 | 0 | 0 | 2->2 / 2->2 | 22 / 22 |
| sizer amscan_bq_branchloop_3_r4 | 138 | 0 | 0 | 0 | 0 | 0 | 2->2 / 2->2 | 116 / 118 |
| sizer amscan_bq_prime_1_r1 | 93 | 0 | UDIVUI0 594->595 | UDIVUI0 594->595 | 0 | 0 | 36->35 / 37->37 | 1172 / 1229 |
| sizer gen_flow_edge_tm12_s4_bq_test_memory_12_4_r1 | 27 | 0 | 0 | 0 | 0 | 0 | 2->2 / 2->2 | 13 / 13 |
| sizer gen_flow_edge_tm12_s4_bq_test_memory_12_4_r3 | 27 | 0 | 0 | 0 | 0 | 0 | 2->2 / 2->2 | 14 / 14 |
| sizer gen_s5_bq_fill_1_r1 | 177 | 0 | 0 | 0 | 0 | 0 | 6->6 / 7->7 | 241 / 250 |
| sizer gen_s5_bq_fill_1_r5 | 177 | 0 | 0 | 0 | 0 | 0 | 2->2 / 2->2 | 212 / 215 |
| sizer portlap_bq_test_memory_12_s1_pd1_bq_test_memory_12_1_r1 | 27 | 0 | 0 | 0 | 0 | 0 | 4->4 / 4->4 | 17 / 17 |
| sizer portlap_bq_test_memory_12_s1_pd1_bq_test_memory_12_1_r4 | 27 | 0 | 0 | 0 | 0 | 0 | 2->2 / 2->2 | 15 / 14 |
| sizer trace37_bq_binary_search_s1_bq_binary_search_1_r1 | 149 | 0 | 0 | 0 | 0 | 0 | 11->11 / 15->15 | 122 / 121 |
| sizer trace37_bq_binary_search_s1_bq_binary_search_1_r4 | 149 | 0 | 0 | 0 | 0 | 0 | 2->2 / 2->2 | 98 / 95 |
| sizer trace37_bq_fill_s1_bq_fill_1_r1 | 177 | 0 | 0 | 0 | 0 | 0 | 6->6 / 7->7 | 257 / 252 |
| sizer trace37_bq_loop_path_s1_bq_loop_path_1_r1 | 59 | 0 | 0 | 0 | 0 | 0 | 13->13 / 16->16 | 56 / 56 |
| sizer trace37_bq_loop_path_s1_bq_loop_path_1_r4 | 59 | 0 | 0 | 0 | 0 | 0 | 2->2 / 2->2 | 37 / 37 |
| sizer trace37_bq_twoloops_s1_bq_twoloops_1_r1 | 415 | 0 | UCMPI8 3->2 | UCMPI8 3->2 | 0 | 0 | 9->9 / 14->12 | 1017 / 1034 |
| sizer trace37_bq_twoloops_s1_bq_twoloops_1_r3 | 415 | 0 | 0 | 0 | 0 | 0 | 3->3 / 5->5 | 761 / 704 |
| sizer trace37_bq_twoloops_s1_bq_twoloops_1_r5 | 415 | 0 | 0 | 0 | 0 | 0 | 2->2 / 2->2 | 760 / 755 |
| sizer valslow2_bq_usqrt_s1_bq_usqrt_1_r1 | 63 | USELECT7 61->60 | 0 | 0 | 0 | 0 | 7->6 / 7->7 | 199 / 197 |
| own dv3 | 3 | 0 | 0 | 0 | 0 | 0 | 2->2 / 2->2 | 189 / 188 |
| own dv3_m50 | 3 | n/a | UDIVUI0 405->406 | n/a | 0 | 1 | -->- / 2->2 | 73 / 102 |
| own dv3_m154 | 3 | n/a | UDIVUI0 408->407 | n/a | 0 | 0 | -->- / 5->3 | 107 / 114 |

TOTAL pairs 33, lines 4279, band-level moves 6, merged moves 2, negative margins differing 0, fix tags differing 1, CPU old 10702 s new 10739 s

report.txt (every constraint row of the base run, with its margin) is identical in 64 band runs I compared, 0 differ
(modulo output paths); so are the negative_sized.tsv margins. The verify margins (verify.txt) move on many rows, mostly
by a few ps (runs/summary_scale.txt); they decide proposals, not verdicts.

The four real moves, traced (scripts/probe_prime.sh, runs/probe/prime_*.txt; lines.tsv; verify.txt):
- prime s1 r1 (an in-place sizer round of amscan's OLD-uhold prime, band 0.31 and merged): UDIVUI0 138 -> 594 today, 595
  with the fix. Today pads to 595 and then trims to 594, because its re-timing of the line at 594 reads A +42. Exact
  re-timing of the line alone at 594 reads -18, at 595 +112 (fork and fresh process agree). Today reads +42 / +156: it
  times the line 60 ps too long. So today's merged proposal for this divider is one element short by the rule's own model.
- twoloops s1 r1 (band 0.31 and merged): UCMPI8 6 -> 3 today, 2 with the fix. The rule's model says "0 ps left" at 2; the
  exact verify reads E +0 at 2. Today's verify read 2 as short and raised it. This is the owner's "within ~1 ps of the
  element boundary" case.
- fibcall r1 (band 0.20 only): UCMPI0 8 -> 20 today, 21 with the fix. Today trims to 20 at E +0; exact is about -14
  (from c = 130 ps per element and +116 at 21).
- valslow2 usqrt s1 r1 (band 0.20 only): USELECT7 156 -> 61 today, 60 with the fix. At 60 the exact margin is +21 (the
  rule's own "21 ps left"); today's re-timing read -24.

### ceret_dead (old tree vs new tree with CERET_PRUNE_DEAD=1; ce_return at fast_min and ceret_gate, both on xray.sdf)

| route | unset == today | rows | longer | shorter | arcs cut | gate today -> fix |
|---|---|---|---|---|---|---|
| ctl_test_divui | True | 3 | 0 | 0 | 70 | ERROR -> ok - |
| dv3 | True | 3 | 3 | 0 | 71 | ok 641 -> ok - |
| dv3_digitdiv_s2 | True | 113 | 7 | 0 | 2338 | ok 231 -> ok 231 |
| prime_s1_r1_oldhold | True | 149 | 6 | 0 | 2420 | ok 193 -> ok 193 |
| sizer gen_flow_edge_tm12_s4_bq_test_memory_12_4_r1 | True | 53 | 12 | 0 | 155 | ok 333 -> ok 333 |
| sizer gen_flow_edge_tm12_s4_bq_test_memory_12_4_r3 | True | 53 | 10 | 0 | 155 | ok 325 -> ok 325 |
| sizer gen_s5_bq_fill_1_r1 | True | 284 | 8 | 0 | 3662 | ok 158 -> ok 158 |
| sizer gen_s5_bq_fill_1_r5 | True | 284 | 8 | 0 | 3662 | ok 72 -> ok 72 |
| sizer portlap_bq_test_memory_12_s1_pd1_bq_test_memory_12_1_r1 | True | 53 | 12 | 0 | 158 | ok 316 -> ok 316 |
| sizer portlap_bq_test_memory_12_s1_pd1_bq_test_memory_12_1_r4 | True | 53 | 12 | 0 | 158 | ok 283 -> ok 283 |
| sizer trace37_bq_binary_search_s1_bq_binary_search_1_r1 | True | 226 | 11 | 0 | 2277 | ok 84 -> ok 84 |
| sizer trace37_bq_binary_search_s1_bq_binary_search_1_r4 | True | 226 | 9 | 0 | 2277 | ok 84 -> ok 84 |
| sizer trace37_bq_fill_s1_bq_fill_1_r1 | True | 284 | 8 | 0 | 3662 | ok 158 -> ok 158 |
| sizer trace37_bq_loop_path_s1_bq_loop_path_1_r1 | True | 89 | 5 | 0 | 772 | ok 200 -> ok 200 |
| sizer trace37_bq_loop_path_s1_bq_loop_path_1_r4 | True | 89 | 3 | 0 | 772 | ok 113 -> ok 113 |
| sizer trace37_bq_twoloops_s1_bq_twoloops_1_r1 | True | 677 | 21 | 0 | 9665 | ok 142 -> ok 142 |
| sizer trace37_bq_twoloops_s1_bq_twoloops_1_r3 | True | 677 | 16 | 0 | 9665 | ok 142 -> ok 142 |
| sizer trace37_bq_twoloops_s1_bq_twoloops_1_r5 | True | 677 | 16 | 0 | 9665 | ok 142 -> ok 142 |
| usqrt_r1_corpus | True | 88 | 2 | 0 | 2606 | ok 210 -> ok 210 |

Unset, the new tree is byte-identical to the old one on every route. The 23 GLS-dir routed.json files I first tried are
fid-decoded (site-named cells), so ce_return finds no C-element there; they are set aside in runs/ceret_gls_unusable/.

## 6. Landing: unconditionally, and what that changes

**Recommendation: land both patches with no knob, in one commit.** Reasons:
- PROGRAM 12-03 18:30: a fix is just fixed, no opt-in. The owner (22:23) named exactly this rounding as "a fix to the old
  path". Both patches are fixes, not flow changes: scale_exact makes the verify re-time a line at the delay the rule's own
  model gives it; ceret_dead removes a false path (dead in the bits on 4 routes).
- The owner's 22:25 safety rule ("where two paths disagree by real margin, take the longer") does not argue for keeping
  the old rounding. Today's rounding errs in both directions. On a real round (prime s1 r1) it made the divider one
  element short (-18 ps). The fix's shorter outcomes have real margin by the model (+21, +97) or sit on the boundary (+0).
  Each shipped route is still judged at its real delays by the next base run, and that path does not change.
- The opt-in protects no memo key. rck_key (auto_size.sh) is md5 of the routed JSON, xray.sdf, the sizes, every CA_ / BD_
  env var, `git rev-parse HEAD:<path>` of corner_audit.py, ca_fast.py, merge_rules.py and cells/verify, and `declare -f
  rule`. Any commit of corner_audit.py or ca_fast.py changes it, with or without a knob; a set knob (CA_SCALE_EXACT) would
  also enter it, and so would turning it on inside rule() (its text is in the key). So every AUTO_CKPT=1 trim-step memo
  misses once either way. stk_key does not cover these files.
  ce_return.py and ceret_gate.py are in no memo key.
- Running farm tasks do not change. Each task runs a checkout at the commit that was the head when its request was picked
  up (research/cluster/README.md). What does change: a request filed but not yet picked up runs at the new head; a local
  flow running from the checkout being edited reads the new file at its next rule or gate call (each call is whole: old or
  new, never mixed).
- The only thing a knob would buy is divack3's "tls vs base" arm (divack3_ab.sh). With the fixes landed, base and dv3 both
  carry them, and the A/B measures divack alone. That is what PROGRAM's rule asks for.

**Edits needed when landing:**
1. corner_audit.py and ca_fast.py together. Without the ca_fast half, the forked verify reuses stale walks (4a: +0 / +68
   where the truth is +106 / +212).
2. ceret_gate.py's new "ok" branch: drop "(CERET_PRUNE_DEAD=1)" from its text. Without a knob, this branch fires for every
   design with C-elements and no internal return, including today's circuits where nothing on a return was cut (ctl
   test_divui; farm ctl tasks 33 and 39-44 print ERROR today). Exit 2 becomes exit 0. Neither is refused: auto_size.sh
   acts only on "NEG". suite/v26_cmp.py and v27_cmp.py match `worst_guarded=(-?\d+)`, so they skip the new "-" line, as
   they skip ERROR today. suite_one.sh's report-only field ceret_int_ps changes on routes like dv3.

**What changes after landing, going forward:**
- 2 of 30 rounds got a one-element move on one merged line, and 4 had a move in some band, in either direction (section 5). Verify iteration counts move
  by a few. CPU is within noise (user 10702 s today vs 10739 s with the fix (+0.3 %, on a shared node)).
- A pad that stalled on a long line (task 23's type, also control tasks 47 / 50 / 56) becomes fixable: the ratchet raises
  the line instead of tagging the row unfixable. The stall knob (CA_PAD_STALL_PS=10) stays useful for its real purpose.
- The CERET gate reseeds less often where a return ran through a dead LUT pin (the 4 divack NEGs, all at the divider's
  join). Those tasks would likely have kept their first seed and so built a different route (UNVERIFIED on those routes).
- Latent, shared with tighten.false_arcs: a LUTRAM cell's INIT would be read as a function. No LUTRAM in the 5 routes I
  scanned; worth a guard (skip cells whose type is a RAM).

## Scripts and outputs (all under /tmp/bot/t270/divack3)
- scripts/ca_round.sh VARIANT RD OUT: the flow's corner_audit at both bands + merge_rules. Variants: old, newset,
  newunset, newset_nofast, oldnofast, neg_*.
- scripts/corpus_one.sh NAME, scripts/sr_one2.sh NAME: one corpus round / one cached sizer round, old vs new, with a
  check that the old tree reproduces the round's saved outputs (and, for sizer rounds, the ceret checks).
- scripts/cmp_prop.py, cmp_verify.py, table_scale.py: proposal / verify / per-pair comparisons.
- scripts/scale_probe.py, probe_*.sh: one line re-timed at chosen factors, fork vs fresh, old vs new.
- scripts/scale_sdf_line.py: the stand-in SDFs. scripts/build_route.sh, build_route_ks.sh: my plain routes.
- scripts/ceret_one.sh, ceret_cmp.py: ce_return + ceret_gate old / unset / set. scripts/dead_vs_fasm.py: the bitstream
  check.
- runs/summary_scale.txt, runs/summary_ceret.txt, runs/table_scale.md: the full comparisons. runs/corpus/, runs/sr/,
  runs/ceret/, runs/probe/, runs/dv3*/: per-run outputs.
