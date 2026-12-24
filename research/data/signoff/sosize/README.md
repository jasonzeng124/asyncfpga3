# sosize: the sizer targets the corner sign-off at SLOW and FAST, variant (b) (helper sosize, 2026-12-23; HELD for flow v34)

Saved by the main session from the helper's final message (the harness refused it a REPORT.md; full text in
`$SHARED/helpers/sosize/REPORT.md`). MANIFEST.txt gives the md5 of every file as written; files with the scratch path
had it replaced by `$SHARED` (their md5s then differ). LANDING.txt is the helper's full landing note.

**Status: HELD, lands at the flow-version boundary (v34), with B's items** below. It changes auto_size.sh rule() text and
size_step.sh, so every in-flight flow's rck_key / in-place round would move. `sosize.patch` (md5 bffc68cf) applies at
claude/research 4117be6343 (checked) and at a3cb05fa07 / c3b4692e0c (helper).

## The change
- rule() and size_step.sh run research/tools/signoff_size.py once per corner (`slow fast`, fixed) instead of the bands
  0.20 / 0.31, merged per line by the max as before. Every sizer run (base, sensitivity, verify, trim) takes each row's
  margin from `signoff_audit.b_value()`, the verdict's own (b) number, under the verdict's twin walks. Guards 0; rule C's
  T_CO is read at the corner's MAX.
- Retired: the bands, the chain band, 0.97 / 1.03 and 3 % + 50 ps guards, AUTO_GUARD_E, BD_RAM_GUARD_PS 400, T_CO 2454.
- Kept: the race step (z 4.5, kappa 0.13): the latch-fed steer race is not a sign-off row.
- One change to the verdict: a capture recorded twice by tighten counts once (only raises (b); gather one row +24/+10 ps).
- No env knob; `VARIANT` in signoff_size.py is the A/B define.

## Results (npnr_a18 8eb763d9512916cd, toolchain.sh ok; one seed per route; shared CPUs)
| route | (b) rows < 0 SLOW/FAST, before -> after | kernel delay elements | kernel window at SLOW_MAX |
|---|---|---|---|
| lfsrfind s1 | 4/5 -> 0/0 | +5 | +3.7 % |
| collatz s1 | 2/2 -> 0/0 | +3 | +3.5 % |
| mul_example s1 | 2/9 -> 0/0 | +46 | +11.9 % |
| gather s4 | 4/6 -> 0/0 (two local rebuilds; the judged route ad7b05d2 did not reproduce here) | +20 | +9.4 % |

- The kernel-window GLS (meas and SLOW_MAX) PASSes before and after on every route.
- RAM setup lines and mul's DSP lines grow; every RAM ack (uco) line SHRINKS by 2-3 elements. Those shrinks rest on rule C's
  X-relative credit (formal A114 F1): under (a) the same rows are -0.3 to -2.2 ns.
- Sizer CPU per step: 2.0x HEAD on lfsr, 5.2-6.5x on mul. fold64 stopped in round 1 (76 min wall), not measured.
- Tests (FAIL at head, PASS patched, NEG fails): test_target (lfsr FAST-only row: head -85, patched +105, NEG without FAST
  -85); test_equal (sizer = verdict on every gating row, lfsr + gather, both corners; NEG variant (a) 17-19 rows differ);
  the fork / memo test.

## Before v34 ships these routes (main session's list)
1. **DONE in v3/ (14:50Z 12-23; B_v34.patch 10bc7d7b on b959b62212 + v2's sosize_combined, or sosize_B_v34_combined.patch
   161f518c on b959b62212; the combined patch applies at 8cce4be25e).** B's items (LANDING.txt): signoff_verdict.sh
   VARIANT=a -> b (+ its NEG's sed), the same CA_/BD_ env as rule() (CA_FAST=1 added, BD_RAM_GUARD_PS 400 dropped), rule J
   rows unresolved at MIN/MAX gate, corner_audit's gap / X / "hold not checked" rows gate in B (a twin without gap triage
   fails closed), B gates on (b) - dip, test_b_equal on one RAM and one non-RAM route. Tests base FAIL / judge's B FAIL
   (14 of 17) / B_v34 PASS 17/17 / NEG FAIL; test_b_equal lfsr_s1 and mul_s1 at both corners 0 rows differ (NEG 21 / 35
   differ). End to end (in-place sizer from b959 + sosize_combined, npnr_a18 8eb763d9512916cd, one seed): lfsr_s1 ships
   clean at round 4 (654 s CPU), B CLEAN a1/-259 SLOW, a1/-3 FAST; mul_s1 ships clean at round 4 (3282 s CPU), B CLEAN
   a6/-1323, a7/-735; dip 0; SLOW vertex sims PASS; route_ctl ok/ok; sizes identical to v1 (mul: same route; lfsr: another
   sdf). Finding: on lfsr's round-2 route the joindip failed closed on A'j ucmpi2 (walk_derive: a node at level 3 reads
   7074, its inputs give 7007), which held the race step back one round. Not shown: no FAST GLS, one seed, no trim step.
   v3/RESULTS.txt, v3/REPORT.md.
2. **GLS at the FAST corner** on routes with shrunk ack lines (a too-short line shows at FAST, CLAUDE.md "Delays"); the
   helper ran meas and SLOW_MAX only. **RUN by helper sofast (sofast/, recorded 15:06Z 12-23; base e755f19a1d + sosize.patch,
   npnr_a18 8eb763d9512916cd, one seed per route): 24 of 24 GLS PASS at min / worst / max on lfsr, collatz, mul, gather,
   both arms, ANNOTATE DONE 0 warnings; the after sdfs equal sosize's. BUT the NEG (uco chains alone scaled down on the
   after route's own SDF) shows the min (FAST) GLS has no power on the uco lines: it passed mul at 0.24 and gather at 0.22
   of the chain delay. worst caught mul at 0.39; max caught mul only at 0.09; no corner caught gather's ~60 % cut. So a
   FAST GLS PASS is not evidence for a uco shrink: the evidence is the static sign-off (rule C / S). capmon.patch adds a
   monitor on the load station's capture latch (what mul's uco protects): CAP clmin before -> after 2767 -> 2034 (min),
   1698 -> 742 (worst, with a 110 ps LATE at uload2), 6764 -> 5262 (max). Under skew.py's whole-path guard (0.772 /
   1.155, which PROGRAM 12-22 22:47 retired as a gate) the after capture is +3 / -884 ps at min / max (before +624 / +906):
   a conservative column only.** Follow-up: the GLS at the sign-off's own vertex against rule S's row (sofast v2).
   **sofast v2 DONE (sofast/v2/, recorded 12-23 16:40Z; one seed, 3 routes h_mul / p_mul / p_gather, npnr_a18):** all 6
   vertex GLS PASS (SLOW, FAST; corner_tri2.py keeps prjxray's FAST_MIN > FAST_MAX arcs, vcheck EXACT). No rule S term or
   rule C row is above its GLS counterpart in any passing run: smallest distance (b) +540 ps FAST / +1250 SLOW, (a) +1326
   / +2851. NEG (p_mul uco chains x f): the GLS fails between f 0.375 / 0.3 (FAST) and 0.25 / 0.225 (SLOW), where S(b)
   reads -583 / -725 and -1592 / -1706: the bound is conservative by 0.6-0.7 ns FAST, 1.6-1.7 ns SLOW, constant in f.
   Caveat: compared against cap_static3's latch-true margin (D back round the latch loop), not the pin CLMIN. Not shown:
   scatter, the side-assigned vertex, the board. station_row_report.patch (9ddf82e5, report-only parts_terms) is part 10
   of land34's stack (station_row.py is in rck_key's ck_tools).
3. **DONE in v2/ (13:50Z 12-23; sosize_v2.patch f22f8084 on sosize.patch, or sosize_combined.patch 7c24742b; both apply at
   31b386259c).** Pair minimum in b_value with formal's prune (CAP 500, flag), shared by B and the sizer: rows changed vs
   head lfsr/mul/collatz 0/0 (formal's 0 confirmed), gather 1/0 (rule B uram +1200 -> +1136 SLOW, another pair binds; no
   verdict moves); 0 flagged. Join dip: signoff_size --dip-gate (round SHORT on any A'j (b) - dip < 0 or fail-closed),
   size_step carries the dip as the next round's pad target, rule() gates only; dip 0 on all 4 routes. Tests head FAIL /
   fixed PASS / NEG FAIL (overstates, ships, dipgate, test_equal lfsr+mul both corners, fork_eq). CPU of one FAST base run
   +2 % lfsr, +13 % mul. Not shown: no route re-sized with v2; nonzero dip only in the constructed test; dip carry never
   ran inside nextpnr. v2/REPORT.md, v2/RESULTS.txt.
   Original item: formal A117 (origin/claude/formal e9f692661b, answering Q-SOS1): (a) the after-the-fact credit is NOT admissible in
   general (Lean posthoc_overstates; sizer_ships_negative: a sizer stopping at V = 0 can ship -290 ps). b_value must take
   the minimum over EVERY (start, late pin) pair; cheap exact form prune_exact: replay pairs with m < m* + bridge* + CAP
   (CAP 500 ps, flag rows whose post-hoc in-net credit exceeds it). Measured on 3 band-sized routes (lfsr s1, mul s1,
   collatz s1 p8): 0 overstated, 7 exact ties; NEG +500 flags. Must be fixed in b_value (covers signoff_audit main = B and
   signoff_size) before v34, then test_equal re-run. (b) no credit term depends on line lengths; the gate is sound if
   computed fresh on the shipped route. Known optimistic errors binding at (b) = 0: the post-hoc credit (fix above) and the
   join dip (if the sign-off covers the dies between the corners, B gates on (b) - dip and the sizer takes the dip too).
   Outside (b), binding at 0: the race step; FAST-corner GLS (item 2); RAM arcs: the uco shrinks are the first line lengths
   resting on a RAMB18 arc's corner value (T_CO FAST_MAX 1098 ps vs the old constant 2454); nothing measures a RAM arc
   against the board -- the v34 record must say so.
4. The CPU: 2-6.5x per sizing step; rulefast's re-cut (0.44x) and npnr's M5b port (FOR-NPNR.md) are the offsets.
5. At least 4 seeds per kernel in the v34 refresh, mean and range (one seed per route here).

## What it does NOT show
One seed; no trim step on the after routes; no FAST-corner GLS, no PVT scatter, no board; measured on 22c1cfb598 + patch
(A115 rebase re-passed test_equal / fork on lfsr and gather only; sizes on gather could differ where a Ch row bound a uco
shrink). Every after route still has rows below 0 under (a) (lfsr 1/1, collatz 1/1, mul 6/10, gather 9/13).

## v4 (helper sosize, 16:02Z 12-23): the walk_derive 67 ps was a bug in rule_a_joined's derive() calls; derive_ro.patch
- research/tools/corner_audit.py rule_a_joined (HEAD lines 1432 / 1434, from a113v2 0647ce6577): the "own" and "cred"
  derive() calls passed ro=False while their walks used ro=True (request-only link C nodes, c0fa65c298). So walk_derive
  re-read c_next, which arrived early through a lap (lfsr r2, SLOW: request A5 7074 ps vs c_next A4 7007 ps).
- derive_ro.patch (md5 8ad5c4a75756fe19076a21edacffda68, 6+/2-): both calls pass ro=True.
  - Tests: test_derive_ro.py and test_derive_ro_route.sh each FAIL on HEAD, PASS patched, and their NEG (+67 ps at
    every request-only link C node) fails closed on 5 of 6 A'j rows.
  - lfsr / mul shipped: dips 0, joindip tables byte-identical; no margin moves.
  - lfsr_s1 in-place with the patched sizer ships in 3 rounds, on v1's after-route byte for byte (sdf 8d6b5610). So v3's
    extra round and different route both came from this false fail-closed.
- It joins v34's rule set as part 7 (land34). I checked: it applies after parts 1-6 at 01d84d31d0.
