# heldout5: why ours is slower than Dynamatic on the 14 held-out kernels, what has been done, and the next two changes

Helper heldout5, 2026-12-23. PROGRAM open work item 5. Read-only on the repo except my own worktree; nothing filed,
nothing landed. Paths are relative to the repo (claude/research at c100d8aad5) unless they start with $SHARED.

Basis. The table is research/data/validation/table/table_vals.txt (regenerated 2026-12-23T18:10Z): flow v30, ours on
npnr_a18 8eb763d9512916cd, Dynamatic on 6e5d224472232d5d, both at the GLS edge, 4 seeds, bench-inclusive. Geomean
**1.643**; less the bench's 36 ns per call 1.375 (diagnostic only). The kernel-only static draft
research/data/static/table_kt_1312Z/kernel_table.md (SLOW_MAX, meas in brackets) is a second basis. It is a DRAFT,
and every shipped route stays NOT-CLEAN until v34's refresh. "MEAS" = measured (a GLS hop trace, a farm A/B or a farm
table); "INF" = inferred (arithmetic on measured numbers, or a mechanism read from lines and not simulated).

## 1. Per kernel (sorted by edge ratio)

| kernel | edge | less 36 | static kt | dominant cause(s), with evidence | fix status |
|---|---|---|---|---|---|
| if_loop_3 | 7.187 | 7.169 | 6.222 (5.651), NOT-CLEAN Ix:6 | mux3's select line, 441 el. = 119956 ps per phase, is crossed on both edges: 96 % of a 249868 ps trip. It is sized by A'm through the divider's ack path; rule A alone would give 1 element. Only 17 of 570 trips divide (MEAS, trace/if_loop_3/REPORT.md). Then M7 (index through an if/else join) | divack3 (uhold as one LUT6_2 + the ack cut in corner_audit) **A/B'd, judged ADOPT**: kwin dv3/base 0.188 (0.176-0.206) (MEAS, journal 23503 / 24574 / 25346). **NOT LANDED**: v34 landed without divack_recut (Q-DIV1). Formal A119 (claude/formal 502e86885a) says the cut is sound under S, J, X, R, A, H, NG; ack_cut() checks only S and H. Main gave the landing list (J, X, R, rule A at u, fail closed, Ix takes the cut) to a new helper (journal d74c5485: divack4). ffm_ab2 0.547 was NOT ADOPTED as a set (MEAS, journal 21281). |
| test_memory_12 | 3.632 | 2.542 | 2.508 (2.431) | M1: 5 stores serialized on one port, ~9 ns up + ~4.5 ns of handover each. M2: stores in 2 blocks keep the per-block join, adding 9.8 ns of loop ring per trip (MEAS, valslow GLS hops, s1: 2.21x at the kernel window) | M2 **piloted on one route (s1): 1.143, a regression, so held** (MEAS 1 route, memtree, journal ~20586; formal A104 Q2 says sound). No A/B. PORT DONE (overlap handover / next request): -4.6 % on ONE route, opt-in BDC_MEM_PORTDONE, RAMB18 minimum pulse width not shown. **Drafted only** (MEAS 1 route, journal 20522). ffm_ab2 ~1.00 (MEAS). Store-only tree on two ports: **untried** (needs a WAW argument). |
| test_memory_10 | 3.233 | 2.389 | NO-REQUEST (circuit changed in v32) | M1: 3 accesses per trip on one port, 31 of 57.5 ns (L, L, S at ~9 ns + ~5 ns handover). M3: the store's operand hold stalled the index fork. M4: link falls 3.5-5.3 ns per trip (MEAS, valslow GLS hops; trip 57.5 vs Dynamatic 18.1 ns) | M3 **LANDED** (flow v32): mt_ab 0.958 (0.946-0.975) on bench latency (MEAS, journal ~20678). M4 / ffm: ffm_ab2 ~1.00, NOT ADOPTED; ffm2 held, memory kernels NOT-CLEAN in both arms (MEAS, journal 23535). **Port B for the tree's store (proposal 2): drafted, census / RTL / NEG done, A/B memtree2p_ab drafted, routed start-test below.** |
| test_memory_18 | 2.730 | 2.305 | NO-REQUEST (changed in v32) | Same as test_memory_10: L, L, S on one port, 34 of 62.1 ns per trip; plus a 9.8 ns muli+addi line, which is legitimate compute (MEAS, valslow) | M3 **LANDED**: 0.932 (MEAS). Port B: as test_memory_10. |
| fibcall | 1.923 | 1.469 | 1.387 (1.307) | The counted-loop ring, 1.58x per main iteration (MEAS, valslow GLS). M5 on 13 short calls, 46 ns per call (MEAS). M6: the fork-out link's slow fall, 1.9 ns per two iterations (MEAS once) | fofall **NOT ADOPTED**: fibcall 0.995; sqrtsub 1.048 and an ipow s4 Ix row (MEAS, journal 23897). BDC_SEL_INIT (selab) converts fibcall (census_raw.tsv). Part 1 on other kernels gave 0.90-0.97; the 14 were not timed: **A/B in progress elsewhere (selab x8 part)**. x8 form (F4): landed as a flow form, but **the validation x8 trial was never run** (v32 README section 7). M5 is handled by kwin. |
| ns_search | 1.413 | 1.409 | 1.611 (1.563) | M8: an early-exit test on a loaded value steers the index, so each inner trip is one serial chain: 35.28 vs 22.05 ns. Of that, the port is 9.12 ns, compute 35 %, links 23 % (MEAS, valslow2 GLS hops) | prefetch (4g) **LANDED v33**: pf_ab 0.934 (0.901-0.981); ~0.85 cross-nextpnr in v33 / v33b (MEAS, journal 23071 / 24800). **But Dynamatic gains more from the same rewrite**: cycles 15425 -> 11043 (x0.716) at the same period (v33 README section 7), so on the same input the ratio rises to ~1.84 (INF). F2 (loop invariants out of the inner ring, <= 3 ns per trip): **untried**. ffm: 0 (MEAS, +0.8 %). |
| bit_count | 1.359 | 1.049 | 1.002 (0.926) | M5 on 14 short calls (MEAS, farm per-call). Per p8 iteration ~36 vs 23.9 ns: a 24-26.6 ns uori6 line + ~12 ns of ring (the split is INF) | Nothing left in the circuit at kernel-only (~1.00). M5 is measurement (section 2). |
| countnegative | 1.351 | 1.348 | NO-REQUEST (changed in v32) | M7: the index passes the if/else join on every element (load -> test -> branch -> join -> increment): 38.7 vs 27.4 ns per element. ~21 of the 38 ns are merges, muxes, steers and links; 10.8 ns is the load (MEAS, valslow GLS hops) | ifconv **LANDED v32**: 0.760-0.843 (MEAS, journal 21353). **Dynamatic on the rewritten input**: front_val 16460 cycles x ~7.93 ns ~ 130.5 us vs ours front_v32 71279 ns, so ~1.83x faster for Dynamatic and a same-input ratio ~1.99 (INF). Row PROVISIONAL (firffm marker flaw, v32 README). |
| usqrt | 1.236 | 1.065 | 1.007 (0.940) | M10: the uniform ladder left s1's body line 17 el. above its GLS need (+38 ns per call; 1.35 -> 1.18 for s1). M9: the fused body's own four-phase handshake, 8.4 ns per iteration. M5 is 17 % of a call (MEAS, valslow2) | M10 is measurement (section 2). F4 x8 body: landed as a form, **validation x8 trial not run** (pending in v32's plan). BDC_SEL_INIT does not convert usqrt. |
| crc32buf | 1.217 | 1.197 | 1.085 (1.006) | The table load on the crc recurrence, as in Dynamatic: port 7.46 ns (42 %) + the crc mux's return behind the station's operand hold (2.0 ns) + select pipe + mux lines. Per trip 0.96 / 1.12. The range is mostly Dynamatic's seed scatter, edges 6.9-9.2 ns (MEAS, valslow2) | F3 (latch the load's address, ~-1 ns per trip, ~5 %): **untried** (INF). ffm: 0 (MEAS, +1.1 %). |
| crcu8 | 1.115 | 0.446 | 0.535 (0.512) | M5 only: 36 + 5.5 ns of a 60 ns call (69 %). Ours is 2.5x FASTER on the kernel window (MEAS, valslow2) | Nothing to fix in the circuit. |
| xbingcd | 1.031 | 0.987 | NO-REQUEST (changed in v32) | Not traced on the v30 route | ifconv **LANDED v32**: 0.449-0.496 (MEAS, journal 21353). **Dynamatic on the v32 input is ~4.9x faster**: cycles 1286 -> 134, period ~2x (journal 23173 / 23560). Same-input ratio ~2.37 (INF). The cause on the rewritten input is **not traced (untried)**. |
| prime | 0.771 | 0.770 | Dynamatic WAITING | Has the divider-ack shape, as if_loop_3 (MEAS, amscan, journal 20444) | divack3: dv3/base 0.519 (MEAS); not landed (as if_loop_3). v33b ~0.88 (MEAS). |
| edn_fir | 0.681 | 0.680 | 1.080 (1.024) | Not traced (faster at the edge). Static kernel-only is 1.08 | ffm_ab2 1.049, later shown to be a P-level artefact (MEAS). Row PROVISIONAL (firffm). |

Scenarios on the 14 (geomean, edge basis; every factor applied to the table's per-kernel ratio):

| scenario | geomean |
|---|---|
| v30 base | 1.643 (MEAS) |
| what landed since v30 (M3, ifconv, prefetch), Dynamatic on the old input | 1.513 (INF) |
| the same, Dynamatic on the SAME (rewritten) input (xbingcd 2.37, countnegative 1.99, ns_search 1.84) | **1.812** (INF) |
| + divack3 landed (factor 0.847 on the set; if_loop_3 x0.188, prime x0.519) | 1.535 (INF) |
| + port B (PREDICTION: tm10 0.82, tm18 0.78; factor 0.969) | 1.487 (INF, predicted) |
| v30 base + divack3 only | 1.391 (INF) |

What the scenarios say: of what landed, ifconv and prefetch help Dynamatic as much as us or more once it gets the
same input (PROGRAM 4.2). On the same input, the largest causes left are if_loop_3's divider ack (divack3, A/B'd), the
memory port (tm10 / 12 / 18) and the two rewritten kernels whose new circuits were never traced (xbingcd, countnegative).

## 2. Measurement-side items (not compiler causes)

- **M5**, the bench's fixed 36 ns per call plus the round-up to the 12 ns aclk. It decides crcu8 (0.446 less 36),
  bit_count (1.049) and most of fibcall's gap (1.469). Handled by kwin, the GLS kernel window (landed a9a2960867; owner
  22:34: THE measure). The table above is still bench-inclusive. The static kernel-only draft takes M5 out (its column).
- **M10**, the uniform edge ladder's resolution: usqrt s1's body line was left 17 elements above its GLS need (1.35 ->
  1.18 for that seed). Asked of the owner (journal ~21160). It is closed for the static table, which sizes from the rule,
  not from a ladder.
- **M11**, the bench's request return-to-zero inside kwin: in a looping call the entry token returns to zero only
  after the bench lowers its request. +20.4 ns per looping call on quadrec s1 d1, +28.5 ns on varshift s1 d3's remainder
  calls (research/data/kwin/README.md lines 14-18; trace37, journal ~21045). It makes ours slower, never faster. It
  is NOT subtracted. Fix: an asynchronous bench return, or charge Dynamatic its bench's I/O. That is the owner's call;
  main is journaling it.
- **The bench handshake** column ("ours with the bench's handshake / Dynamatic") equals the headline on all 14
  (1.643): Dynamatic is charged no I/O handshake, and ours carries the bench's.
- **Edge vs static basis**: ns_search (1.41 edge vs 1.61 kernel-only), edn_fir (0.68 vs 1.08) and crcu8 (1.12 vs 0.54)
  move a lot between bases. Any figure for a fix should name its basis.
- **The same-input rule** (PROGRAM 4.2) is a measurement rule, but it changes the conclusion (section 1, scenarios).

## 3. The two next changes

### Proposal 1: land divack3 (if_loop_3, prime). Handed to a new helper by main.
- The A/B is done (ADOPT on kwin: if_loop_3 0.188, prime 0.519; divmods / divmodu 0.95, digit* 0.99, test_divui
  1.018). The remaining work is A119's conditions in the cut.
- Where things live:
  - ack_cut() and install_ackcut() are added to research/tools/corner_audit.py by
    research/data/divack3/divack_recut.patch (patch lines ~138 / ~219);
  - div_datapath is at bdc/compute.py:205, the uhold LUT2 at :251.
- Prediction (INF): if_loop_3 7.19 -> ~1.35, prime 0.77 -> ~0.40; geomean x0.847.

### Proposal 2: put the tree chain's store on RAM port B (test_memory_10 / 18). DRAFTED; files in research/data/heldout5/ of keep/
- **Change.** t2p.patch (bdc/mem.py + bdc/emit.py, applies at c100d8aad5; the A/B body refuses if it does not apply):
  - bdc/mem.py: a new emit_port_2p_arb. The two loads go through one bd_arbiter on RAMB18 port A, with the host slot
    outside it (_host_split). The store goes ALONE on port B of bd_mem2p (cells/rtl/optin, unchanged), its payload
    masked by its request. Port B gets its own DSETUP_B / DCO_B sizing keys. Simulation checks cover the grants and
    host-vs-port.
  - bdc/emit.py: under BDC_MEM_2PORT, the port is used only where M3's guard (tree_tl) holds AND the kinds are exactly
    [load, load, store]. The knob BDC_MEM_TREE2P=1 is the A/B arm's define; if adopted it goes.
  - No delay shortened, no cell touched.
- **What it removes.** From M1, the store's ~9 ns access plus one ~5 ns handover per trip. M3 already decoupled the
  store's operands.
- **Checks done:**
  - census: knob unset, 123 / 123 fixtures byte-identical; knob set, exactly tm10 and tm18 change;
  - pytest bdc: 141 passed, 4 skipped;
  - RTL against the C, both arms, at 0 / 500 ps: tm10 PASS 7/7, tm18 PASS 4/4, 0 order / COLLISION lines. RTL cycles
    (not speed) 190 -> 184 and 136 -> 128;
  - NEG: tm5 at N = 16 with a RAW, deps stripped and the store's operand links slowed: FAIL 0/4 in both arms. With
    deps kept, refused.
- **Safety caveat, inherited and not new.** Formal A99 (11-30): UG473's same-word collision window between
  independent clocks is 3000 ps. The GLS RAM model flags only within TCLK_DO (~1.15 ns meas, 2.45 ns SLOW_MAX) and
  the RTL model within 2454 ps (cells/gls/prims.v PORTB, cells/sim/bd_prims_sim.v at c100d8aad5). So "collision 0" does
  not cover 2.5-3.0 ns. This applies equally to every landed BDC_MEM_2PORT route (iir, test_memory_1 / 2, fill's
  pstore, the BDC_MEM_BANK kernels). Board item 56 (test_stdint and mul_example, two-port) ran right on silicon. In
  tm10 / tm18 each same-word pair has a whole intermediate port-A access between the load's clock and the store's
  clock (INF from the chain). Formal is asked to bound it: keep/formal_question.md.
- **Prediction** (research/data/heldout5/PREDICTION.md, stamped 2026-12-23T18:54:31Z, before any routed result):
  - kernel-window ratio arm / ctl: tm10 0.82 (0.65-0.97), tm18 0.78 (0.60-0.97);
  - start-test: PASS 4/4, EQUIVALENT, collision 0, kwin (meas) 420000-690000 ps per batch.
- **A/B** (research/data/heldout5/t2p_ab.sh, tasks.txt, census.tsv; request memtree2p_ab_request.DRAFT.sh, NOT
  filed; selab's frame):
  - tm10 + tm18, x2, seeds 1-4, arm t2p vs the same-checkout ctl: 16 tasks, `cores=2 mem=16G time=120`.
  - Decision rule:
    - (0) formal answers sound;
    - (1) no PASS / EQUIVALENT lost, no added gate rows, collision_files = 0, and the rule's CLEAN in both arms;
    - (2) the kernel-window ratio is <= 0.97 per kernel and no seed is > 1.03; fewer than 4 pairs = UNDECIDED;
    - (3) the census holds.
  - Dependency (main, 12-23 19:0xZ: leave t2p_ab.sh as is). The body runs v33_check. research/data/v33/fingerprints.txt
    lines 31-32 assert "divack NOT adopted" (digitdiv emits 20898c34; corner_audit.py has no `def install_ackcut`). If
    divack lands before memtree2p_ab is filed, every task stops at start ("not flow v33's code"). Main will point the
    body at the flow check current at the filing commit. t2p.patch applies at 7a8d8cdc022 plus land341b's interim stack
    s1 landing.patch (13 files, none in bdc/; git apply --cached --check on a temporary index, 19:0xZ). bdc/ is unchanged
    since c100d8aad5.
  - Note: bdc/emit.py is a rule path (research/tools/static/rule_code.sh), so the arm's rule code differs from the ctl's
    (9f881ef517ee vs 38b998c0e8d1 at c100d8aad5). Any merge of the patch moves the rule code.
- **Start-test** (task 1, tm18 s1 t2p, npnr_a21 e5015ac1c00ecc25, CPU 54 at nice 10): see starttest/ and section 4.

### Next candidates, untried (ranked by what they could move; all INF)
1. Trace xbingcd and countnegative on the REWRITTEN input. These are the largest same-input ratios (~2.37 / ~1.99) and
   no circuit trace exists.
2. if_loop_3 after divack3 (~1.35): M7, the index through the if/else join.
3. test_memory_12: the store-only tree on two ports (a WAW argument is needed), or PORT DONE (one route, -4.6 %).
4. ns_search F2 (loop invariants out of the inner ring, <= 3 ns per 35 ns trip); crc32buf F3 (~5 %).

## 5. Sources for the same-input numbers (finding 2) and M11 (finding 3); all same-input ratios are INF (period x cycles on Dynamatic's STA / static numbers, not edges)
- xbingcd:
  - ours on ifconv: 0.449-0.496 of the same-checkout ctl (if_ab, journal ~21353);
  - Dynamatic on the v32 input: cycles 1286 -> 134 over the 13 calls, s1 sta_meas 8257.6 -> 16095.0 ps (journal
    ~23173-23184, ~23560; research/data/static/dyn_cols_a21.tsv and dyn_cols_v32.tsv), so ~4.9x faster;
  - same-input ratio 1.031 x ~0.47 x ~4.9 = ~2.37.
- countnegative:
  - ours on ifconv: 0.760-0.843 (if_ab);
  - Dynamatic on front_val: 16460 cycles (research/data/validation/table/dyn_all.tsv) x 7.93 ns (mean sta_meas,
    dyn_cols_a21.tsv) ~ 130.5 us;
  - Dynamatic on front_v32: 71279 ns meas (table_kt_1312Z/kernel_table.md, Dyn meas column), so ~1.83x faster;
  - same-input ratio ~1.99.
- ns_search:
  - ours on prefetch: pf_ab 0.934 (journal ~23071);
  - Dynamatic: cycles 15425 -> 11043 (x0.716) at a period estimate of 3.50 -> 3.50 (research/data/v33/README.md
    line 108);
  - same-input ratio 1.413 x 0.934 / 0.716 = ~1.84.
- M11: research/data/kwin/README.md lines 14-18 (+20.4 ns per looping call on quadrec s1 d1, +28.5 ns on varshift s1 d3);
  trace37 (journal ~21045; fill: 7 % of its window).

## 4. Start-test result (task 1 of memtree2p_ab, local)
(filled in below when it finishes; see starttest/RESULT.txt)
