# M5d: the C++ round follows research's v34 pin (5b6a08845e), the parts not under the twin

(The classification table, section 1, was written first, before any port; PREDICT.txt before any result.)

## 1. The pin's changes to the files the round reads, against M5b's tree (runs/m5b/resR1 = a3cb05fa07 + R1 1-3)

The pin is claude/research 5b6a08845e (v34 rule set landed: land34/landing.patch d84ec212, 11 parts, + F4-F6), checked out
read-only at `runs/r34/res`. Attribution: a3cb05fa07 (`runs/m5b/res115`) + the part patches 1, 2, 3, 4, 7 and 10 (each part's
own patch, `git apply` in order) gives the pin's corner_audit.py, tighten.py, skew.py, ca_fast.py, _walkc.c, station_row.py
and race_mc.py byte for byte (scratchpad check). So against resR1 the corner_audit.py difference is: R1 1 (divack_recut, the
ACK CUT) taken OUT again, plus parts 3, 4 and 7. size_step.sh, signoff_size.py, signoff_audit.py and auto_size.sh's rule()
change with part 6 (signoff_audit.py also with 9), auto_size.sh's RULE_CORNERS line / rck_key / rule() warning with F4 / F6.
Unchanged from resR1: xray_delay.py, corner_sdf.py, size_io.py, merge_rules.py, arb_fork.py, race_pad.py.

"Changes what the round computes" means rows, verdicts, sizes or status of a band-rule round (what npnr-m5b computes);
"sign-off only" means it acts only under the corner sign-off (signoff_size.py / signoff_audit.py's twin), which the pin's
size_step.sh makes THE rule.

| part | files the round reads that it changes (diff lines vs resR1) | changes what the round computes? | in npnr-m5d |
|---|---|---|---|
| 1 racemc_sd0 | race_mc.py (not hashed: the round runs research's race scripts) | the race step's output (an R! row for sd = 0, margin <= 0), but through research's own Python | nothing to port (M5b c8c72d32) |
| 2 a115_raw | tighten.py hold_delta, corner_audit.py Ch text | yes: rule Ch's delta walks the raw arcs | already ported (M5b 906e3e2f) |
| 3 rulefast combined_at_a3cb | _walkc.c (+418: `twalk`), skew.py (+1: `T._WALKC`), tighten.py (+7: walk() calls twalk), ca_fast.py (161), corner_audit.py (43) | no: speed-ups (the compiled walk: same loop, same rows, same order). Research: no verdict, gating or report line attributable to it on 7 routes x 2 bands | nothing to port; REV moves to the pin's files; checked by the compat comparison (section 3) |
| 4 **ixrow v2** | corner_audit.py (286: `_reach_one_edge`, `_leg_pins`, `_waiting_pins`, `_waiting_fail`, rule_i_cross's rise / fall legs, gap_triage) | **yes**: every rule Ix row (MEASURED gap): its rise and fall legs are one-edge walks (one polarity's table at every node, no other link controller or latch crossed) accepted only when formal A116's INIT check says each step waits, else the old walk (fail closed); so Ix margins move up where accepted, and every Ix row's why text (verdict.tsv, negative_sized.tsv) gets the leg note. The I-capture (load station) decision keeps the old walk (one_edge=False) | **ported** (commit "ixrow v2") |
| 5 benchclk | bench_sta.py (new), kwin_sum.py, bench_gate.sh, suite_one.sh | no: none is a file the round reads (the bench and kwin) | nothing to port |
| 5b benchclk v2 | gsplit.py, bench_gate.sh, test_halfread.sh | no: none is a file the round reads | nothing to port |
| 6 sosize v3 | size_step.sh (23), auto_size.sh rule() (47), signoff_audit.py (371), signoff_size.py (244) | **yes, wholesale**: size_step.sh's rule becomes signoff_size.py at RULE_CORNERS="slow fast" (MIN / MAX twin walks, b_value margins, no guards), plus the join-dip gate (J! rows, dip.tsv) | M5c-2's; npnr-m5d **refuses** (section 2) |
| 7 derive_ro | corner_audit.py (8: rule_a_joined's derive(..., ro=True)) | sign-off only: the code runs only when `dip is not None` (DIP_CAPTURE, False in the band path) | M5c-2's |
| 8 rejudge_corners v2 | rejudge_rule.sh, rule_code.sh, collect_rejudge.py | no: re-judge tools; rule_code.sh's RULE_PATHS now list signoff_size / _audit / _netsplit / _joindip | nothing to port; REV adds the four signoff files |
| 9 ixtwin | signoff_audit.py (11: `_leg_pins` on twinned edge dicts) | sign-off only | M5c-2's |
| 10 station_row_report | station_row.py (1: `parts_terms` on S rows' cons entries) | no: report only (read by signoff_audit's result.json); no band-path file prints it | nothing to port; REV moves |
| F4 | rule_code.sh hashes auto_size.sh's `RULE_CORNERS=` line; rck_key echoes it | the rule's identity: RULE_CORNERS is part of the rule | the round reads $SZ_R's size_step.sh `RULE_CORNERS=` line and refuses any corner set it does not implement (today: all); size_step.sh (which carries the line) stays in REV |
| F5 | rule_static.sh refuses | no (not the round's) | nothing |
| F6 | auto_size.sh rule() warns on AUTO_GUARD_E | no: the pin's size_step.sh never reads AUTO_GUARD_E; the round refuses at the pin anyway | nothing (noted) |
| (not in v34) divack_recut, R1 1 | corner_audit.py: the ACK CUT is gone again | yes against npnr-m5b's pin: the pin computes a3cb05fa07's rows at a `<unit>.uhold$LUT5` site, so M5b's refusal there refuses a round the pin's Python runs normally | the refusal is **removed** (commit) |
| (not v34) pmarker, cf7e033a27 | auto_size.sh pm_rec / pm_lower (trim / search P comparison) | no: not the rule, not read by the round | nothing |

### 1b. Research v34.1a (c100d8aad5, landed 18:37Z on top of the pin; research/data/signoff/v34p1/landing_a), against 5b6a08845e

The caller moved the port's target to v34.1a at 18:50Z (clean checkout runs/r34/res1a, rule_code.sh 38b998c0e8d1). Of the
16 files REV hashes, only corner_audit.py (md5 44654409) and tighten.py (98f6c784) differ from 5b6a08845e's (checked with
cmp on all 16); the step (size_step.sh, still `RULE_CORNERS="slow fast"`) is 5b6a08845e's.

| part | files the round reads that it changes | changes what the round computes? | in npnr-m5d |
|---|---|---|---|
| 1 ftap_late | tighten.py audit_fastfall (+7 -3): rule F's side-tap fall CANDIDATE at the late arc (`arc_of`), no longer `arc_later` | no, under the band rule: `arc_later` is the identity with one SDF (only signoff_audit's install_twin replaces it), so cand = d_tap + arc before and after. Under the twin, yes (M5c-2's). Ctx's fast-fall rows (rulec_ctx.h) already take the candidate LATE and the subtracted tap EARLY | nothing to port; REV moves |
| 3 **strict_fall** (audit T273 B1-4) | corner_audit.py rule_i_cross (+11): a one-edge fall leg is accepted only where every LUT output on its chain (`/O[56]?$`, up and ctl aside) lies on the chain this up's accepted rise leg took (no rise leg accepted: none may) | **yes**: Ix rows whose rise leg fell back (or took another chain) and whose fall leg was accepted now fall back on the fall leg too: the note gets "fall leg: N chain node(s) not on an accepted rise chain (e.g. ...)", and the margin can go DOWN (the old walk is earlier) | **ported** (commit c827d743) |
| 4 benchclk3 (audit B3-4 / B3-10) | none: bench_sta.py, build_ps.sh, research/tools/corner/*, suite/*, static_table.py, edge_task.sh, gls.sh scripts | no: the bench's period in latency tables and GLS scripts | nothing |
| 6 fasm2net const-LUT decode | none: cells/gls/fid/fasm2net.py (the bitstream netlist for GLS) + its test | no: the round never reads a bitstream netlist | nothing |
| rule_code.sh `LC_ALL=C` | none (the rule code's file order) | no | nothing |
| (v34.1b, ~22:00Z, not ported) racehole's fail-closed race patches; carrydi's CARRY4 DI -> CO / O arcs in xray.sdf | race scripts (run as research's Python); xray_delay.py | racehole: through research's race Python as is (unless REV's files move); DI arcs: yes, where a CARRY4 DI is on a measured path (section 9) | not yet (the caller: wait for research's patch) |

## 2. The branch npnr-m5d (local, worktree `runs/m5d/npnr`, from npnr-m5b fa4b9d09; never pushed)

| commit | part | what |
|---|---|---|
| `f64678be` | divack_recut OUT (not a v34 part) | npnr-m5b's refusal at a `<unit>.uhold$LUT5` site (b112a119) is removed: the pin's corner_audit.py has no ACK CUT, so it computes at such a site what this port computes |
| `3af36d0c` | **4 ixrow v2** | `Ctx::rule_i_cross(..., one_edge, skip)`, `reach_one_edge`, `leg_pins`, `Waits` (= `_waiting_pins`: INIT, X_ORIG_PORT permutation, constant / reset / own-state pins, select / muxn index pins, arbiter q / A0 nets, A116's protocol falls), `waiting_fail`; gap_triage: the Ix row's why carries the leg note, the load-station (I-capture) decision keeps the old walk (one_edge=False). muxn_decode_sites is shared with rule E (was static). Heaps pop by (t, pin name) as the Python's heapq of (t, pin) |
| `9b068027` | 3, 5 / 5b, 8, 10 | comments only: nothing these parts change is computed by the round |
| `e6eab859` | **F4** + the hash list | REV = the pin's 12 band-rule files (7 moved) + signoff_size / _audit / _netsplit / _joindip.py (rule_code.sh's RULE_PATHS); `check_corner_rule`: a `RULE_CORNERS=` line in $SZ_R's size_step.sh refuses the round, whatever the hash check says; RESEARCH_PIN "5b6a08845e (v34)" |
| `c827d743` | **v34.1a strict_fall** (T273 B1-4) | rule_i_cross's fwd: `acc_rise` (map up -> the LUT outputs of its accepted rise chain, local to the call); a fall leg whose chain passed A116's check but has a LUT output outside it gets "fall leg: N chain node(s) not on an accepted rise chain (e.g. <first by name>)" and the old walk |
| `af4c829c` | v34.1a, the hash list | REV: corner_audit.py 0x47225ce819cb1176 (44654409), tighten.py 0xc84b0e99f64f4606 (98f6c784); RESEARCH_PIN "c100d8aad5 (v34.1a)"; comments for ftap_late / benchclk3 / fasm2net |

The patch is `repo/npnr/patches/m5d/npnr-async-timing.patch` (`git diff e79c6b16 npnr-m5d`; untracked, for
the main session to commit) at af4c829c: 21767 lines, sha256 `303a0cbf45f0c94c965ab7845e8f3dd69f9453fe9d31648ed5004040d54b32c6`,
scrub grep empty. (At e6eab859, the v34 port before v34.1a: 21727 lines, afb227f2d6a5841b.)
Against npnr-m5b (fa4b9d09): 5 files, +624 -59: rulec_verdict.cc (the Ix port), rulec_round.cc / .h (REV, check_corner_rule, the
ack-cut refusal out, comments), rulec_ctx.h (declarations), rulec_skew.cc (muxn_decode_sites no longer static).

## 3. What the round refuses at the pin (section 1's "M5c-2's" rows), and how it was shown

- **The corner sign-off itself (parts 6, 7, 9; F4).** The pin's size_step.sh sets `RULE_CORNERS="slow fast"` and runs
  signoff_size.py (MIN / MAX twin walks, b_value margins, no guards) plus the join-dip gate. npnr-m5d implements the band
  rule only, so `run_round` refuses any step with a `RULE_CORNERS=` line, before and independently of the hash check:
  "size_step.sh's rule is the corner sign-off (RULE_CORNERS="slow fast": signoff_size.py at each corner, research v34 parts
  6 / 7 / 9), which this build does not implement (it implements the band rule, corner_audit.py --band 0.20 / 0.31)". At
  the pin every round therefore goes to the Python step until M5c-2's port lands.
- **Any other research tree**: REV now hashes the pin's files (16), so R1's tree, or the pin's files with another step,
  are refused on the files that differ.
- **Not refused any more:** a `<unit>.uhold$LUT5` site (the pin has no ack cut).
- Kept from npnr-m5b: bd_link_dc (rules L / K), XRAY_NEGCTL_WRONG_PIP=1, CA_FAST_SELFCHECK=1, a NEXTPNR_SIZER that is not
  $SZ_R's size_step.sh, unresolved xray elements, the environment checks of RoundConfig.
- Note: at the pin, size_step.sh no longer reads AUTO_GUARD_E or AUTO_RULE_CORNERS (F6). RoundConfig still parses them for
  the band rule; this matters only once a band step is accepted again, which at the pin it is not.

`scratch/m5d/refuse_m5d.sh` (rulec_round of e6eab859, flow semantics, on test_memory_10 s2 round 4 = `runs/m5b/in/tm_r4`,
the lane's environment, race step off; `runs/m5d/refuse/`):

| case | research tree | hash check | result |
|---|---|---|---|
| pin | runs/r34/res | on | rc 3, the RULE_CORNERS message alone (no file "differs": REV equals the pin) |
| pin_nr | runs/r34/res | off (`--no-rev-check`) | rc 3, the RULE_CORNERS message (the refusal does not rest on the hash) |
| r1 | runs/m5b/resR1 | on | rc 3, "size_step.sh, corner_audit.py, ca_fast.py, tighten.py, skew.py, ... differ from research 5b6a08845e (v34)'s"; no RULE_CORNERS (R1's step is the band rule) |
| band | runs/m5d/pinband | on | rc 3, "research/tools/inplace/size_step.sh differs" (only that file) |
| band_nr | runs/m5d/pinband | off | rc 0, status clean 0 (the pin's band rule runs) |
| ackcut | runs/m5d/pinband, xray SDF with uload0.uhold renamed uhold$LUT5 (8 lines) | off | rc 0, status clean 0; every output equal to band_nr's (sizes.vh header path aside) |

`runs/m5d/pinband` (`scratch/m5d/mk_pinband.sh`) is the test tree for the band round at the pin's code: a symlink farm
of the pin with ONE file replaced, research/tools/inplace/size_step.sh = npnr-m5b's band step (resR1's, md5 fec178b0).
Whether a pin-built design ever has an ack-cut site: the pin's bdc/compute.py emits the divider's uhold as a LUT2 again
(R1 1's LUT6_2 is gone with divack_recut), so no; at R1 only a divider built with R1's bdc had one.

## 4. The bar (compat build semantics) and its checks

**References: the pin's Python** (`runs/m5d/ref`): corner_audit.py of runs/r34/res in BAND mode (0.20 and 0.31, + merge_rules.py),
with npnr-m5b's reference environment and CLI (`scratch/m5b/ref115_m5b.sh` with REF_RES = the pin; CA_JOBS=1, the lane's
knobs, --guard-lo 0.90 --guard-hi 1.10), on M5b's inputs (`scratch/m5d/jobs_m5d.txt`): tm_r1, tm_r4, tm_r1_dead
(test_memory_10 s2: rounds 1 and 4 of tm_pR1, and tm_r1 with one false arc on the hold path) and rv_t0, rv_t1 (countloop s1
r4: the review's base input and its J +1500 ps variant). tm_r3_sneg was not re-run: its routed JSON link (M5's pruned lane)
is gone. The pin's band rule is what npnr-m5d implements; its size_step.sh is not (section 3).

**Check 1, the ported rules' rows equal the pin's Python** (`scratch/m5d/cmp_m5d.sh BIN rc compat ID...`: rulec_size of
e6eab859 = 3af36d0c's rule code, `--py-round --line-order cpython --set-order cpython --mode check --check-every 8`, on the
corner SDF the Python wrote; M4's rulec_cmp.py --exact, cmp4.py, verdict.tsv byte for byte; `runs/m5d/rc/`):

| job | Ix rows per band (accepted / fell back) | exact files | verify rows | verdict.tsv byte-equal | rulec wall |
|---|---|---|---|---|---|
| tm_r1 | 13 (7 / 6) | EXACT=SAME(8) | SAME / SAME | 2/2 | 16 s |
| tm_r4 | 13 (7 / 6) | EXACT=SAME(8) | SAME / SAME | 2/2 | 9 s |
| tm_r1_dead | 13 | EXACT=SAME(8) | SAME / SAME | 2/2 | 7 s |
| rv_t0 | 61 (25 / 36) | EXACT=SAME(8) | SAME / SAME | 2/2 | 128 s |
| rv_t1 (verdict NOT CLEAN: J 2 per band) | 61 (25 / 36) | EXACT=SAME(8) | SAME / SAME | 2/2 | 101 s |

Byte-equal verdict.tsv means every Ix row's margin, its accept / fall-back decision and its reason text (the failing pin, the
INIT) equal the Python's. Reasons seen: "the output can rise while this pin has not (INIT 1110)" (a bd_mux's OR, umux0/1.uor
A6: A116's OR rise is not taken), the control_merge arbiter's ustate (INIT 1010...), and fall legs failing their INIT.
Not met on these routes (ported by reading only): "no walk avoids ...", "no routed netlist", "could not be rebuilt pin by
pin", a select / index pin, an arbiter q / A0 net, "not a LUT", "no permutation record", tied / reset / own-state pins.

**What ixrow v2 changes here** (the pin's reference against npnr-m5b's R1 references refR1 / refRV, same inputs): only Ix
rows. rv_t0: 8 of 61 Ix margins move per band, all UP (0.20: +352 to +2959 ps, e.g. ulink_n40_folink 827 -> 2848, n80__0_folink
1888 -> 4847; 0.31 alike), no verdict word or COVERED / gating status moves (all were COVERED), every other verdict row, every
negative_sized.tsv, lines.tsv, verify.txt and sizes.vh equal once run paths are masked. test_memory_10: 0 of 13 margins move
(the accepted one-edge legs arrive when the old walk did), only the text.

**Negative control for ixrow v2** (P3): npnr-m5b's rulec_size (fa4b9d09 build: a3cb05fa07's Ix code) against the pin's
references (`runs/m5d/negIx`): tm_r1 EXACT=SAME(8), verify SAME, verdict.tsv **0/2** (13 Ix rows differ per band, text
only); rv_t0 EXACT=SAME(8), verify SAME, verdict.tsv **0/2**: all 61 Ix rows differ per band, 8 of them in margin
(4719 vs 5071, 827 vs 2848, 6158 vs 6510, 1888 vs 4847, ...). Sizes and lines do not see it (Ix rows are gates, not sized),
so the verdict comparison is the one that has teeth.

**The C++ check can fail** (two mutants of e6eab859's rulec_verdict.cc, built outside the branch, against the same
references; `runs/m5d/mut1`, `runs/m5d/mut2`): mutant 1, every step "waits" (`Waits::waits` returns ""): verdict.tsv 0/2
on tm_r1 (the 6 fell-back rows differ, 1 in margin) and rv_t0 (exactly the 36 fell-back rows differ, 31 in margin).
Mutant 2, the one-edge walk ignores `skip` (crosses other link controllers and latches): 0/2 on tm_r1 (1 row, text) and
rv_t0 (10 rows, 4 in margin). Both keep EXACT=SAME(8) (sizes are blind to Ix), so again the verdict comparison is the test.

**Check 2, npnr-m5b's tests on npnr-m5d** (rulec_round_test of e6eab859; the band test tree runs/m5d/pinband with
`--no-rev-check`; test route runs/m5b/in/tm_r4 round 4, as npnr-m5b's final run):
- `scratch/m5d/negctl_m5d.sh` (`runs/m5d/negctl.txt`): controls none / none_race / none_kappa clean 0; all 12 faults PASS
  (skew_rc2, arb_raise, j_neg, j_unres, f_gap, unknown_rule, ch_short `Ch -567`, c_cannot short 8, ch_nopath short 4,
  race_find, race_pad, race_kappa). All 15 negative_sized.tsv files are byte-identical to npnr-m5b's final run
  (`runs/m5b/negctlF`); verdict.tsv differs only on the Ix rows (the leg note).
- `scratch/m5d/review_m5d.sh` (`runs/m5d/review.txt`): ok, wrongpip, selfcheck, linkdc, noswitch PASS as in npnr-m5b;
  ackcut is inverted at the pin and PASSES as "rc 0 status clean 0" (it was "rc 3 ... ack-cut site" in npnr-m5b).

**The flow semantics** (full precision, canonical orders, INCR: `cmp_m5d.sh BIN fl flow`, `runs/m5d/fl/`) against the same
references, on tm_r1, tm_r4 and rv_t0: on every one of the 87 Ix rows per band the status, key and the leg note (accept /
fall back, and the reason) equal the Python's; Ix margins are the Python's or 1 ps below (flow - Python in [-1, 0], the
Python's int() of guards, as npnr-m5b's check 1 found for every row). Non-Ix verdict rows: status, rule and key the same.
`_leg_pins`' test `best[b] == table entry` compares two left-to-right sums over the same path, so full precision does not
make it fail spuriously; none did here.

## 4b. The bar at v34.1a (c100d8aad5): the same checks against v34.1a's Python

**References** `runs/m5d/ref1a`: the same script, inputs and environment as `runs/m5d/ref`, with REF_RES = runs/m5d/resQ
(my own clean worktree of c100d8aad5, so research's skew.py compiles its _walkc module there and not in the read-only
runs/r34/res1a). Verdicts as at v34: tm_r1 / tm_r1_dead / rv_t1 NOT CLEAN, tm_r4 / rv_t0 CLEAN.

**Check 1 at v34.1a** (af4c829c's rulec_size, compat, `runs/m5d/rc1a`): **all 5 jobs OUTCOME=SAME, EXACT=SAME(8), verify
SAME / SAME, verdict.tsv 2/2** (tm_r1 11 s, tm_r4 7 s, tm_r1_dead 8 s, rv_t0 124 s, rv_t1 126 s). Every Ix row's margin,
decision and note, the strict_fall note included, equals the Python's.

**What strict_fall changes** (ref1a against ref, the Python at c100d8aad5 against 5b6a08845e, same inputs): only Ix rows,
no verdict word, no non-Ix row. test_memory_10 (tm_r1, tm_r4, tm_r1_dead): it fires on 5 of 13 Ix rows per band, text
only (e.g. "...rise leg enters bridge_i.udut.umux0.uor/A6: ... (INIT 1110); fall leg: N chain node(s) not on an accepted
rise chain"). countloop rv_t0: it fires on 30 of 61 per band and 3 margins go back DOWN, by 960-2329 ps
(0.20: ulink_n_trueResult_26 3135 -> 2175, trueResult_30 4215 -> 2125, trueResult_60 4059 -> 2869; 0.31 alike), all still
COVERED. Net of ixrow v2 and strict_fall against R1's rows: 5 Ix margins up per band, none down.

**Negative control at v34.1a** (P10): e6eab859's rulec_size (v34's Ix code, no strict_fall; built from `git archive
e6eab859` outside the branch) against ref1a (`runs/m5d/negIx1a`): tm_r1 EXACT=SAME(8), verify SAME, verdict.tsv **0/2**
(5 Ix rows per band, the strict_fall rows, text); rv_t0 EXACT=SAME(8), verify SAME, verdict.tsv **0/2** (30 rows per band,
3 in margin: the three above).

**Check 2 at v34.1a** (af4c829c's rulec_round_test / rulec_round; band test tree `runs/m5d/pinband1a` = mk_pinband.sh with
PIN=runs/m5d/resQ; tm_r4 round 4; `--no-rev-check`):
- negctl (`runs/m5d/negctl1a.txt`): controls none / none_race / none_kappa clean 0; the 12 faults PASS with the same rows
  as at v34 (Ch -567, short 8, short 4, ...); all 45 negative_sized.tsv byte-identical to the v34 run's; every verdict.tsv
  equal on its non-Ix rows (30 / 30), the Ix rows differ by the strict_fall note.
- review (`runs/m5d/review1a.txt`): ok, wrongpip, selfcheck, linkdc, ackcut (rc 0 clean 0), noswitch: 6 PASS.
- refusals (`runs/m5d/refuse1a.txt`, `scratch/m5d/refuse_m5d.sh` with PIN_TREE=runs/r34/res1a BAND_TREE=runs/m5d/pinband1a
  CASES="pin pin_nr v34 r1 band band_nr ackcut"):

| case | tree | check | result |
|---|---|---|---|
| pin | runs/r34/res1a (c100d8aad5) | on | rc 3, the RULE_CORNERS message alone (REV = v34.1a's files) |
| pin_nr | runs/r34/res1a | off | rc 3, RULE_CORNERS |
| v34 | runs/r34/res (5b6a08845e) | on | rc 3, RULE_CORNERS; corner_audit.py and tighten.py differ from c100d8aad5's |
| r1 | runs/m5b/resR1 | on | rc 3, size_step.sh, corner_audit.py, ca_fast.py, ... differ |
| band | pinband1a | on | rc 3, size_step.sh differs (only) |
| band_nr | pinband1a | off | rc 0, clean 0 |
| ackcut | pinband1a, uhold$LUT5 renamed SDF | off | rc 0, clean 0; outputs equal to band_nr's (sizes.vh header path aside) |

**Flow semantics at v34.1a** (af4c829c, `runs/m5d/fl1a`, tm_r1 / rv_t0 / rv_t1 against ref1a): OUTCOME SAME (status), on
every Ix row status, key and note (the strict_fall decisions included) equal the Python's, margins the Python's or 1 ps
below; lines.tsv and verify rows differ by full precision, as at v34 and in npnr-m5b's check 1 (not a compat check).

## 5. Toolchains (`scratch/m5d/build_m5d.sh` in the NEW build dirs build/m5d and build/m5dc, -j2, nice 10, taskset 2 CPUs)

At npnr-m5d's head **af4c829c** (v34.1a):
- `tc/m5d`, the flow build: nextpnr sha256 `39bc98bd78f2c8a5e7e54ae764ad260e5370634238c0d64098e5062e0769a3e0`.
- `tc/m5dc`, the harness build (`-DRULEC_PY_COMPAT=ON`): nextpnr sha256 `ecb7fe6d12e96aa3bbf45f39f9a0db905f90d557dfd10cfa8c499cd0ecf1d3e7`.
- `TC=tc/m5d cells/verify/toolchain.sh` and `TC=tc/m5dc ...`: rc 0, all 10 patch fingerprints ok, with claude/npnr's
  toolchain.sh and with the pin's (`runs/m5d/toolchain_{m5d,m5dc}_{repo,pin}.txt`).
- Before v34.1a, at e6eab859: tc/m5d 57591da1ca2ad913..., tc/m5dc 9ae38200aead0de3..., toolchain.sh rc 0 likewise
  (`runs/m5d/toolchain_*_e6eab.txt`, `runs/m5d/build_e6eab.log`); replaced in place.
- The layout is tc/m5b's (every file of the installed toolchain linked, nextpnr-xilinx copied). The standalone test tools
  (rulec_size, rulec_round, rulec_round_compat, rulec_round_test, rulec_size_test) are built from the same tree in
  runs/m5d/npnr/xilinx/rulec.

## 6. Lanes (test_memory_10 s2, the board spec; `scratch/m5d/queue_m5d.sh`, `scratch/m5d/lane_m5d.sh` = lane_m5b.sh with
runs/m5d; one at a time under scratch/arm.lock, flow env, nice 10, taskset 2 CPUs)

A lane needs a research checkout with build/frontend; runs/r34/res and res1a (read-only) have none, so the lanes run in my
own clean worktrees with resR1's build/frontend copied in: runs/m5d/resP (5b6a08845e, removed after its lane) and
runs/m5d/resQ (c100d8aad5).

- **tm_pP** (v34 5b6a08845e, tc/m5d of e6eab859, NEXTPNR_SIZER_INPROC unset: nextpnr runs the pin's step, the corner
  sign-off at slow and fast): rc 0, 4 rounds (short 3, short 1, short 6, clean 0), join-dip gate 0 rows in every round, 0
  in-process rounds; final sdf 174ccc1f, routed d6793290, fasm 591d6be4; 923 s wall. The step runs its two corners at once,
  so this lane averaged 2.8 cores (2594 s user); from then on my runs were pinned to 2 CPUs. Its in-process twin (tm_fP)
  was stopped before it got the lock when v34.1a arrived (it would have tested a superseded build).
- **tm_pQ** (v34.1a c100d8aad5 at runs/m5d/resQ, tc/m5d of af4c829c, the Python step): rc 0, the same 4 rounds as tm_pP
  (short 3 / 1 / 6, clean 0; the same up / down / added / removed counts), final sdf 174ccc1f and fasm 591d6be4 equal to
  tm_pP's (the step is the corner sign-off under the twin, where strict_fall and ftap_late both apply: on this route
  they changed no sizing decision);
  routed JSON 523ffb8d vs d6793290 only because its "creator" string carries the build's git describe (gaf4c829c vs
  ge6eab859). 1547 s wall on 2 CPUs.
- **tm_fQ** (the same with NEXTPNR_SIZER_INPROC=1, tc/m5d of af4c829c): rc 0; **all 4 rounds refused in-process**, each with
  the RULE_CORNERS message alone (0 "differs": REV equals v34.1a's files) and run by the Python step instead; cmp_round.py
  against tm_pQ: **VERDICT SAME (0 differences)** over every round file; final sdf 174ccc1f, fasm 591d6be4, routed JSON
  523ffb8d (267cfead without creator), all equal to tm_pQ's. 1183 s wall.
- So at v34.1a the flow build does what it should with the pin: never takes a round it does not implement, and the fallback
  leaves the route byte-identical. The band round itself is exercised by check 2 (pinband1a), not by a lane: a lane needs a
  git checkout, and a band-step tree of the pin would need a commit in research's tree, which I did not make.

## 7. Predictions (PREDICT.txt, written before any result) against the outcomes

| | predicted | outcome |
|---|---|---|
| P1 | compat EXACT, verify SAME, verdict.tsv byte-equal on tm_r1, tm_r4, tm_r1_dead, rv_t0, rv_t1 (70 %); first misses in the Ix note text or the walk's tie order | **as predicted, at the first try**: all 5 jobs EXACT=SAME(8), verify SAME, verdict.tsv 2/2. No debugging round was needed |
| P2 | rv_t0: >= 10 of 61 Ix rows move, all UP, most accepted, a minority fall back; no verdict word moves; test_memory alike; no non-Ix row changes | **partly wrong**: 8 of 61 move per band (not >= 10), all UP (+352 to +2997 ps); and MOST rows FALL BACK (36 of 61; 6 of 13 on test_memory), mostly at a bd_mux's OR (INIT 1110: A116's OR rise is not taken), not a minority. Right: no verdict word moves, no non-Ix row changes; test_memory_10: 0 of 13 margins move |
| P3 | npnr-m5b's Ix code vs the pin: verdict.tsv differs on every Ix row and on >= 1 margin on rv_t0; sizes / lines the same | **as predicted**: all 61 (13) Ix rows differ per band, 8 in margin on rv_t0; EXACT=SAME(8) |
| P4 | negctl controls clean 0 (none_kappa short 6) and 12 faults PASS; review 6 PASS | faults and review **as predicted**; none_kappa was clean 0, not short 6: tm_r4 (the route npnr-m5b's final run also used) has no split-kappa rows, my "short 6" was tm_r3's figure. Same as npnr-m5b's run on tm_r4 |
| P5 | no uhold$LUT5 site in a pin-built design; npnr-m5d no longer refuses one | **as predicted** (the pin's bdc emits a LUT2 uhold; ackcut runs, rc 0, clean 0, outputs equal to the unrenamed run's) |
| P6 | at the pin: the RULE_CORNERS refusal, no "differs"; at R1: REV | **as predicted** (section 3) |
| P7 | tc/m5d, tc/m5dc toolchain.sh rc 0 | **as predicted** (section 5) |
| P8 (v34.1a, written after tm_r1's compat only) | compat EXACT, verify SAME, verdict 2/2 on all 5 jobs (85 %) | **as predicted**, at the first try (section 4b) |
| P9 | rv_t0: strict_fall fires on >= 10 of 61; >= 1 margin DOWN (60 %); none up; no verdict word moves | **as predicted**: 30 of 61 per band; 3 margins down (960-2329 ps); none up; all COVERED still |
| P10 | e6eab859 vs v34.1a: verdict 0/2 on tm_r1 (5 rows) and rv_t0; EXACT SAME | **as predicted** (5 and 30 rows; 3 margins on rv_t0) |
| P11 | negctl controls clean, 12 PASS, negative_sized identical to v34's; review 6 PASS | **as predicted** (45 / 45 negative_sized.tsv identical) |
| P12 | res1a: RULE_CORNERS alone; v34 tree: + corner_audit.py, tighten.py differ; band: size_step.sh only; band_nr rc 0 | **as predicted** |
| P13 | tm_fQ falls back on every round (RULE_CORNERS); cmp_round SAME vs tm_pQ, same final md5s | **as predicted** (4 / 4 rounds, 0 differences) |
| P14 | toolchain.sh rc 0 on the rebuilt tc/m5d, tc/m5dc | **as predicted** |

## 8. What is open

- **The corner sign-off** (parts 6, 7, 9 and the join-dip gate) is M5c-2's: until it lands, npnr-m5d refuses every round
  at the pin (RULE_CORNERS), so in the flow the in-process round runs only on a band-rule tree with
  `NEXTPNR_SIZER_INPROC_ANYREV` (tests). When M5c-2's port is merged, `check_corner_rule` must accept exactly the corner set
  it implements ("slow fast"), and REV stays as here unless research moves again.
- **ixrow v2 under the twin:** part 9 (ixtwin) gives `_leg_pins` twinned edge dicts under signoff_audit's twin. In this port
  `leg_pins` reads `T.W[EARLY]` with the early / fall masks and `reach_one_edge` reads `T.early` / `T.early_fall` (EARLY
  side), so under a twin WeightConfig (EARLY -> the corner's MIN) the chain search and its table check read the same weights,
  which is what part 9 restores. Not tested here (no twin in this build); M5c-2 / v34b should check the accept split
  against signoff_audit on digitdiv / prime (land34 sec. 2: 8 / 7 and 11 / 9).
- **Branches not met on these routes** (ported by reading only): "no walk avoids ...", "no routed netlist", "could not be
  rebuilt pin by pin", select / muxn index pins, arbiter q / A0 nets, "not a LUT", "no permutation record", tied / reset /
  own-state pins, A116's protocol falls (fall_ok, chain-element AND). strict_fall's branch IS met (5 rows on test_memory,
  30 on countloop). research's ix_onedge_test.py (constructed cases) has
  not been run against the C++ (it is a Python unit test of corner_audit's functions). A divider route (digitdiv, prime,
  sqrtsub: the routes where ixrow v2 moved Ix rows by tens of ns) was not built here.
- **v34.1b (~22:00Z, after this round):** racehole's fail-closed race patches go through research's race Python as is if
  they touch only the race scripts (not hashed); if they touch a REV file, REV must move again and the compat check be
  re-run (scripts here: ref115_m5b.sh with REF_RES = a worktree of the new pin, cmp_m5d.sh with REF=...). carrydi's DI arcs:
  section 9; the round then needs nothing new beyond the xray port's lines.
- ftap_late under the twin (the side tap's fall candidate LATE) is M5c-2's; the band build is unaffected.
- research's AUTO_GUARD_E / AUTO_RULE_CORNERS are no longer read by the pin's step; RoundConfig still parses them (for the
  band rule), harmless while the pin is refused.
- tm_r3_sneg (npnr-m5b's S-row input) could not be re-run: its routed JSON link is gone.
- The pin's checkout runs/r34/res got the gitignored cells/verify/__pycache__/_walkc-*.so that research's skew.py compiles at
  first use (the reference runs); no tracked file changed (`git status` clean).

## 9. Where CARRY4 DI -> CO / O arcs would enter the C++ round's xray SDF (v34.1b's carrydi; read, not changed)

- The round's xray SDF is made in-process by M1's port (xilinx/xray_rc.cc + xray_rc_core.cc, called from line_size.cc's
  sizer: "xray in-process (arcs from the design)"). Its IOPATH lines come from **`sdf_listing()` (xray_rc.cc ~287-470)**,
  which replays `Context::writeSDF` (common/sdf.cc) call for call: for each cell, each output port and each connected
  input, an IOPATH exists only where `ctx->getCellDelay(ci, in, out)` returns true (xray_rc.cc ~340-352). For a CARRY4
  that is arch.cc ~3084 `xc7_cell_timing_lookup(tt, inst, "CARRY4", from, to)` on the chipdb's cell timing, which has no
  DI entries: so no DI arc is in nextpnr's SDF, in Python xray_delay.py's output, or in the in-process SDF.
- The values: `XrayRc`'s rewrite of each template IOPATH (xray_rc_core.cc: the text branch ~2581 for an SDF file, the port
  of xray_delay.py's IOPATH branch; `Listing::iopath()` ~2749 for the in-process listing, same rows) asks
  `CellArcs::lookup()` (~2140); its CARRY4 branch (~2179) already looks a DI arc up in prjxray's CARRY4 table
  and then CARRY4_AX..DX (as the Python's CellArcs does). So the prjxray values are reachable; only the lines are missing.
- Where to add them: in the rewrite stage, where research's v34.1b patch adds them to xray_delay.py (the C++ mirrors the
  Python there): in xray_rc_core.cc's section handling, shared by the text path and `Listing` (both feed the same
  parser state `P`: `instance()` ~2506, `P.io()` per arc), when a CARRY4 INSTANCE section closes, emit an IOPATH DIi -> COj / Oj for each connected DI pin and each output the patch names, valued by `lookup()`. Not in
  `sdf_listing()` (it must stay byte-equal to writeSDF; `xray_rc_same` / listing_ok check that) and not in arch.cc's
  getCellDelay (that changes nextpnr's own timing, SDF and so its routes, and the installed toolchain's byte-for-byte
  reproduction). rulec then gets the arcs from the SDF it parses; no rule change is needed for them to be walked.

## 10. Storage and what is left running

- runs/m5d: **425 MB** at the end (runs/ in total 16 GB). Kept: the nextpnr worktree runs/m5d/npnr (branch npnr-m5d, with
  the built test tools, 345 MB), the reference and test outputs without their .sdf / arcs.tsv (rows above), the pruned
  lanes (logs, status, outputs.md5). Removed: the lanes' bulk (prune_lane.sh), my pin worktrees runs/m5d/resP and resQ
  (`git worktree remove --force`), the band test trees pinband / pinband1a (symlink farms; `scratch/m5d/mk_pinband.sh`
  rebuilds them, PIN=a worktree of the pin), the scratchpad builds. build/m5d, build/m5dc (605 MB each) and tc/m5d, tc/m5dc
  (155 MB each) are outside runs/.
- runs/r34/res: research's skew.py compiled its gitignored cells/verify/__pycache__/_walkc-*.so there during the v34
  references; no tracked file changed (`git status` clean). runs/r34/res1a was not written (the v34.1a references ran in
  resQ); `git status` clean.
- Nothing of mine is running (no reference worker, build, lane or waiter).
