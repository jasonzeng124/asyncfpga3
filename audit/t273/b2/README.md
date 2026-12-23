# T273 B2: "B_v34 is the sizer's stop rule" (auditor's helper, FINAL, 2026-12-23 ~17:50Z)

I worked on research HEAD 3b2977bb53 in my own worktree, /tmp/bot/t273/b2/rs, and committed nothing. My scripts are in
out/scripts/ and the evidence files in out/evidence/. Toolchain: npnr_a18 8eb763d9512916cd, which is the routes' own;
prjxray came from the same TC. CPU: at most 4 processes at a time.

**How the routes were set up.** I did not run board_rebuild.sh, because it does a `git worktree add` and checkout at the
spec's BUILD and can refuse or replace entries in the shared rcache. Instead, scripts/mkroute.sh does a read-only
`rcache.py get` of the spec's entry, then runs my own checks:
- sdf md5 against the spec's SDF;
- the recorded trims, applied with BUILD's own trim_lines.py (taken out by `git archive`);
- trimmed-fasm md5 against the spec's FASM;
- a fresh xray SDF from HEAD's xray_delay.py, built from the untrimmed route;
- sizes.vh from size_io.py cur.

**Trees.** All are copies under /tmp/bot/t273/b2/trees/.
- `land`: HEAD plus land34's landing.patch (d84ec212ea6622e26560eb7454051c12). This is what would land.
- `comb`: HEAD plus sosize_B_v34_combined.patch (161f518c) alone. This is the claim as delivered.
- `noixtwin`: `land` with part 9 (ixtwin) reversed. Its signoff_audit.py is then byte-equal to 161f518c's.
- `plant`: `land` with one env-driven injection hook in corner_audit.worker. It adds constraints, gaps, exit codes, a
  crash, or gaps=None, and it acts the same way on B's twin run and on the sizer's base run.

Two short names are used below:
- **the sizer's stop** = what ends a round: size_step.sh in nextpnr, or auto_size.sh rule() plus race_check.
- **B** = signoff_verdict.sh.

## Verdict table

| id | claim quoted | verdict | evidence | note |
|---|---|---|---|---|
| B2-1 | "sosize_B_v34_combined.patch (161f518c)" is the B that lands | CONFIRMED (two later parts change code that both sides share) | The md5 of the committed patch is 161f518c9dba201c8d001d90799068a8 at 26ab27ce75, 573a103eee, 6a5246b64d and HEAD. land34's parts11.txt reads it from the base tree. In landing.patch, these files are byte-equal to comb's: signoff_verdict.sh 67820aad, signoff_size.py 6f4e681e, auto_size.sh 2a69541f, size_step.sh bde3089c, signoff_joindip.py d03f0ec8. These differ: signoff_audit.py f4d9c3f6 -> 34f1fff8 (only part 9 ixtwin, in install_twin) and corner_audit.py 7f53e8cd -> aa97af13 (part 7 derive_ro plus R1 parts). B_v34.patch (10bc7d7b) is not in the stack. | landing.patch applies at HEAD: none of its 37 files changed from 26ab27ce75 to HEAD. |
| B2-2 | "gates exactly the rows the sizer stops on" | OVERSTATED | Code read: table "Row classes" below. Planted race: evidence/race_plant.txt. Planted carried dip: evidence/dip_carry.txt. | Every corner row goes through the same functions on both sides (b_value, corner_audit.verdict_rows, install_twin), with threshold 0, guards 0 and the same two corners. But the sizer's stop also gates R / R! (the race step), Q (ceret; rule() only, not size_step) and J!. In-place, it also subtracts the previous round's dip at both corners. B gates none of these. A planted 3.1-sd race gives race_pad an R row (sizer short); B's token on that route is unchanged. A carried dip of 50 ps makes the in-place sizer gate A'j ucmpi4 at -38 on lfsr FAST; B does not. The other way round, B has NO-CHECKs the sizer lacks: it checks the exits of 5 audits per corner, a corner with 0 gating rows, a netsplit failure (the sizer takes credit 0 and goes on), and gaps=None. In suite_one.sh both are required (line 292: so_*=CLEAN at both corners; line 293: RULE=clean). The suite verdict therefore still enforces R and Q, so this is not a safety hole. It is a hole for any use of B alone. |
| B2-3 | "test_b_equal.py finds 0 differing rows on lfsr_s1 and mul_s1 at both corners" | CONFIRMED | Routes: lfsr routed (trimmed) 160e2f57, xray e03a778a, sdf 8043dca9 = spec, fasm 077282d6 = spec. mul: d8599c92, b2b54b78, sdf c0c21080 = spec, fasm 3dd3e300 = spec (evidence/mkroute_*.log). PASS on `land`: lfsr 119/119 rows (B gate 4 / 5: A, I); mul 114/114 (2 / 9: A / A, B, I). PASS on `comb` too (lfsr). Tokens equal RESULTS.txt section 2 byte for byte. Research's NEG reproduces: the VARIANT=a sizer gives 21 differ on lfsr FAST. | That NEG flips no decision: the (a) sizer gates the same 5 keys as B, only with other margins. Both routes are NOT-CLEAN on both sides with 4-11 rows, so no decision here hinges on one row. |
| B2-4 | (my own check, not test_b_equal) B equals the sizer on real routes | CONFIRMED on 3 kernels | scripts/mycmp.py compares: EVERY row (not just status=gate) for rule, (a), (b) and credit text; gate rows as a multiset; the gap dispositions, mapped by my own reading; audit exits; the sizer's stop rebuilt with merge_rules plus --dip-gate against B's token; the joindip tables. Result: SAME on lfsr (148 rows, 33 gaps), mul (127, 16) and prime_s1 (165, 28). Joindip tables byte-equal. evidence/compare_all.txt | prime is a third kernel with other gating classes: A:3,H:1,I:1,Ix:2 SLOW and A:5,E:4,H:2,Ix:2 FAST, plus 8 J rows. It matches land34's re-judge. mul covers RAM rule B (4 FAST rows at guard 0), C with X-relative credit, Ch (credit = C's, taken once), S (2 rows), J (resolved) and DSP lines. |
| B2-5 | "signoff_verdict.sh (VARIANT=b, rule()'s 9 knobs ...)" | CONFIRMED (and the equality depends on the caller's environment) | The same 9 assignments appear at signoff_verdict.sh:40-42, auto_size.sh:186-188 and size_step.sh:26-28, and VARIANT=b is at :36. With CA_BENCHCAP unset, B and the sizer still agree with each other (mycmp SAME). But B without it, compared with the flow's sizer (CA_BENCHCAP=1 from the spec ENV), gates one extra row: A' umux3 at -6957 SLOW and -3201 FAST. test_b_equal then FAILs with differ 1. | CA_BENCHCAP (plus _PS and _OWNJOIN), BD_SKEW_GATE_LAPS_OFF, BD_PEERS_CELL, CA_JOIN_PEERS, CA_ODD_LINKS and CA_MUX_PEERS change rows, and both sides inherit them from the caller. test_b_env checks only the 9 knobs. In suite_one both run in the same exported env, so they match there. In B's run() cache (result.json), the env is not part of the key, and the code hash leaves out ca_fast.py and _walkc.c. suite_one does rm -rf the OUT dir, so that cache is not reached there. |
| B2-6 | the row classes the brief names, planted on both sides | CONFIRMED equal (except the classes in B2-2) | plant_rows on lfsr. Gated on BOTH: J unresolved (-1), Ch -5, S -7, E -4, rule B -9, the letters R / Q / Z (as U), a G gap, a measured Ix gap at -1. Gated on NEITHER: a harness row, a row at margin 0, D (superseded), Ch +5, a harness gap, Ix at 0. mycmp SAME on 160 rows. One-sided plants (planted B against the plain sizer, and the reverse): test_b_equal FAILs and lists every planted row. evidence/plant_rows.txt | So test_b_equal does catch a plumbing divergence in any class. Corner_audit has no R or Q letter: those would be U rows. The real R and Q rows exist only in the sizer's stop. |
| B2-7 | "the join dip failing closed" | CONFIRMED on both sides | scripts/inject_dip.sh puts the same planted input into B (b_redo.sh = signoff_verdict.sh:48-121 verbatim) and the sizer (merge_rules plus --dip-gate with the J! fallback). Dip record deleted: B NOT-CLEAN, g+1 at both corners; sizer adds an A'j row at -1. b_crpr=nan: B NO-CHECK at both corners; sizer J!. aj_dip missing: NO-CHECK / J!. Inconsistent margins: a fail-closed row on both. evidence/inject_dip_lfsr.txt | For the current route the predicates are the same (joindip's verdict_b FAIL is exactly b_dip < 0 or empty). |
| B2-8 | "Is every failure mode of the twin run (crash, no gap triage, a missing corner) fail-closed in B?" | CONFIRMED (with two latent exceptions; neither is reachable from signoff_verdict.sh as written) | Real runs (plant tree): twin crash gives NO-CHECK at both corners (the sizer crashes, giving RULE FAILED); a twin exit of 2 gives NO-CHECK plus an X row (the sizer adds the X row); a NaN margin gives NO-CHECK (the sizer crashes). Decision-step injections (evidence/inject_lfsr.txt, on a copy made CLEAN): missing corner line, empty summaries, no "B gate rows" field, "nan" count, min-run exit 2, twin exit None, 0 gating rows, joindip crash all give NO-CHECK; a nan in joindip.tsv prints no line, which suite_one reads as NO-CHECK; a fail-closed or negative dip row gives NOT-CLEAN. | (i) No gap triage (gaps=None): B adds a G -1 row, but the sizer does NOT (verdict_rows takes `gaps or []`); real run: B g5/g6 against the sizer's 4/5. This cannot happen today, because gap_triage always returns a list on a chains run (corner_audit.py:507-509). (ii) The token never requires that the dip ran: a corner prints CLEAN(...,dip-) when the other corner failed, or if joindip.rc is missing. A header-only joindip.tsv also gives CLEAN. Both rest on signoff_verdict.sh always writing joindip.rc when both corners ran, and on the consumer requiring both corners (suite_one does). |
| B2-9 | test_b_equal shows "B = the sizer's stop rule" | OVERSTATED (it shows that the plumbing matches) | noixtwin on prime_s1 (that is, 161f518c's signoff_audit.py on the stack): 20/20 Ix rows FELL BACK in BOTH B and the sizer, plus one extra Ix gate row (ulink_n46: -104153 SLOW, -45411 FAST). test_b_equal still PASSes with 0 differ and mycmp says SAME. With ixtwin, 9/20 fall back and n46 is gone. evidence/shared_bug_ixtwin.txt | Equality holds by construction for anything inside the shared code: b_value, verdict_rows, install_twin, corner_audit, tighten, skew, station_row. Formal A117 notes that both sides call b_value. Research's own RESULTS sec. 7 says so too. |

## Row classes (code read on `land`; file:line)

Paths: sv = research/tools/verdict/signoff_verdict.sh, so = research/tools/signoff_audit.py, sz = research/tools/
signoff_size.py, ca = research/tools/corner_audit.py, as = research/tools/auto/auto_size.sh, ss = research/tools/inplace/
size_step.sh.

**What both sides share.**
- (b) comes from so:623-710 b_value. B calls it at so:826; the sizer at sz:55 (b_apply).
- Threshold: margin < 0. B: so:609 and verdict_rows(slack 0) at so:610. Sizer: --slack, default 0 (ca:2133); rule()
  passes none; ca:2518.
- Guards 0: so:747 and sz:238-239.
- Kernel prefix bridge_i.udut.: so:723 by default; as:189 and ss:29 pass it.
- Corners slow and fast: sv:38; as:137 and ss:24.

| class | B (sv -> so) | sizer's stop (ss in nextpnr; as rule() + race_check) | same? |
|---|---|---|---|
| sized A,E,F,H,I,K,L,B,C,S below 0 | b_gate so:608-609, on the twin run's rows only (so:601) | negative_sized.tsv on the base run as built (ca:2515-2519) | yes, same function, same input run |
| rule B (RAM setup), DSP | so:773-776: T_CO from ram_tco at the side; RAM guard = --ram-guard 0, but only if a RAMB18 CLK->DO arc is found, otherwise tighten's env default BD_RAM_GUARD_PS (tighten.py:195, default 0) | T.RAM_GUARD = 0 always (sz:124); t_co = ram_tco(corner MAX) (sz:99, 122) | yes in the flow (they differ only if the caller sets BD_RAM_GUARD_PS on a RAM route with no T_CO arc; B is then stricter). DSP lines have no class of their own. |
| C / Ch (Ch at 1x), S (station rows) | so:676-705: Ch gets C's credit once, only if its text says "(best + delta" (so:684-686); otherwise (b) = (a). S: so:706-709, station_row.station_credit. Ch is GATE_ONLY (ca:210). | same b_value | yes. mul: Ch credit = C credit (654/682/622/693) on both sides. Part 10 (station_row_report) only adds `parts_terms` to the report. |
| J, resolved and unresolved | arb_min / arb_max from the separate MIN / MAX runs' arb_fork logs (so:819). Unresolved gives None, gated as -1 (so:601). | arb_fork at MIN in-process (sz:134-144; an exception gives {}, so every J row is unresolved and gates); MAX from the twin base run; unresolved gives -1 (sz:57-60) | yes (arb_fork parses the SDF itself, so it is not twinned). lfsr 6, mul 2, prime 8 J rows are equal. |
| U, G, Ix, X | verdict_rows (ca:223-276) on the twin's gaps and exits; gaps=None adds G -1 (so:612-613); B also NO-CHECKs any min / max / twin exit not in {0,1}, None included (sv:99-110) | verdict_rows on the base run; rc None counts as 0 (ca:233); gaps None gives no row | yes, except gaps=None and the extra exit checks; B is stricter in both |
| join dip, (b) - dip | joindip only when both corners have rc 0 (sv:50). A row with b_dip < 0 or empty counts at the corner with the smaller (b) (sv:76-83). A joindip failure gives NO-CHECK at both corners (sv:115-116). | dip_gate (sz:177-214): verdict_b FAIL adds an A'j row; a joindip failure adds J! (ss:39-40, as:196-198). In-place, the previous round's dip is subtracted at both corners (sz:62, ss:30). | same predicate on the current route. The in-place carry is stricter (B2-2). |
| race R / R! | not run (sv:26-27) | ss:43-61: only when n == 0 or round >= 3; AUTO_RACE_Z 4.5, kappa 0.13. as race_check :718-756 when nneg == 0 (as:1054, 1122). A failure gives R!. | sizer only |
| ceret Q | not run | as:200-205 (from build()'s ceret gate); not in ss | rule() only |
| superseded (D / a / j), harness rows, rows >= 0 | not gated | not gated | yes |
| netsplit failure | sys.exit, giving NO-CHECK (so:801-802) | credit 0, and it continues (sz:82-83) | B stricter |
| 0 gating rows; summary without "B gate rows" | NO-CHECK (sv:111-114) | clean if nothing gates | B stricter |

## What the 0-diff test cannot see (structural)
1. **Shared code.** Both sides call the same b_value, verdict_rows and install_twin. Any bug there, or in corner_audit,
   tighten, skew or station_row, is invisible to it. Shown in B2-9: ixtwin's Ix fall-back, with test_b_equal PASSing
   before and after the fix.
2. **Scope.** It compares one corner's gate rows only. Left out: the dip (stated in its docstring), R / R! / Q / J!, the
   merge, the token logic (sv:58-121) and suite_one's combination of both corners with RULE.
3. **Sets, not multisets,** and (b) values only for rows with status=gate. My mycmp compared every row and the multisets,
   and found 0 differences.
4. **Only NOT-CLEAN routes** with 4-20 rows were compared. No CLEAN route exists under the stack (land34 says the same).
   So there is no row-level comparison where a single row decides. The research e2e CLEAN routes have decision agreement
   only: the sizer's last round said clean 0, and B said CLEAN.
5. **Same environment by construction.** beq.sh sources env.sh, so the test cannot see B's dependence on the caller's
   environment (B2-5).
6. **The research NEG (VARIANT=a)** changes values, not the gate set, on lfsr FAST.

## Not checked (UNVERIFIED)
- The e2e in-place builds and B CLEAN on their shipped routes (lfsr 732df694, and mul). Rebuilding them needs BUILD
  worktrees (git checkout) and nextpnr's sizer, so I did not rebuild them. That leaves no CLEAN route to compare row by
  row.
- From-scratch nextpnr rebuilds of the spec routes. I used cache unpacks with md5 checks, which is what research did.
  prime_s1's spec pins no FASM: its trimmed fasm f9e62f00 equals land34's and boardcmp's record, and its sdf 8a83762f
  equals the spec.
- A real route where R, Q or a carried dip actually separates B from the stop. I showed each only by planting.
- Side note, out of B2's scope, and the same on both sides: 17 arcs on lfsr and 24 on mul have FAST_MIN > FAST_MAX, by up
  to 69 ps. At FAST the "MIN" twin is then the larger value on those arcs. Research knows this (sofast v2, corner_tri2.py).

## Bottom line
1. The same patch lands: 161f518c is in land34's stack byte for byte. The two later parts (ixtwin, derive_ro) touch code
   that B and the sizer share, so their equality holds by construction.
2. test_b_equal's 0 reproduces on lfsr_s1 and mul_s1 at both corners. My own all-row comparison also gives 0 on those two
   and on prime_s1 (Ix, E, H, J). Planted rows of every named class are gated identically on both sides.
3. "Exactly the rows the sizer stops on" is OVERSTATED. B has no race (R / R!), no ceret (Q) and no in-place carried dip,
   and I showed each of these gating the sizer and not B. suite_one still requires RULE=clean, so the suite verdict is
   safe; B alone is not the stop rule.
4. B fails closed on every twin-run failure I injected (crash, exit 2, a missing corner, empty or NaN output, a dip
   failure). The sizer does not fail closed on gaps=None, which is unreachable today. The equality also needs the same
   caller environment: without CA_BENCHCAP, B gains A' umux3 at -6957 ps.
5. The 0-diff test is blind to shared-code bugs by construction: before part 9, 20/20 Ix rows fell back on both sides and
   it still passed. Read it as a plumbing check, not as evidence that the rule is right.
