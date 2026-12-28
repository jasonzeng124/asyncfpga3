# signoff: the audit gates (stage A) -- research/data/signoff/README.md

Helper signoff, 2026-12-23. PROGRAM 2026-12-22 23:16 item 4 ("CLEAN can mean a check did not run"). One patch,
keep/gates.patch (re-cut at 65c125bba6, 02:25Z; written and tested at f9123e6980). Re-cut because divack3's landing
(078d2d23c0) changed ceret_gate.py: its "no internal return within loop + cap" pass (n_ce > 0, no INTERNAL row) is
kept per corner, and a corner with no internal return passes that corner. At 65c125bba6 + this patch: gates_test.sh
6/6 PASS (control CLEAN), ch_test.sh PASS, ceret_test.py PASS (HEAD 65c125bba6 FAIL), plus the merged no-return case
(both corners none: ok, exit 0; SLOW_MAX negative, FAST_MIN none: NEG, exit 1).
Nothing here was routed: every number is corner_audit.py --no-size on SHIPPED routes (rebuilt byte for byte by
gen_vcd; nextpnr npnr_a18 8eb763d9512916cd, toolchain.sh ok), in the shipped flow's environment (BD_SKEW_MUXN=1
BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36
CA_PAD_STALL_PS=10 CA_FAST=1 PYTHONHASHSEED=1, --guard-lo 0.90 --guard-hi 1.10, chains at the band).

## What changes (the verdict)
CLEAN = negative_sized.tsv has no row, as before; the patch adds GATING rows (fix column "unfixable", margin -1 when
nothing was measured) and writes verdict.tsv (every row with its status: GATE / SUPERSEDED / COVERED / ok) and a
"verdict:" line in report.txt / the ca_*.txt the flow keeps.
1. Audit exit codes (corner_audit.py verdict_rows). exit 0/1: the ROWS decide (exit 1 is printed by tighten on every
   route -- superseded rows -- and by skew when an E row reads "VIOLATED +0"). Any other exit (2: "Rule E did not
   run. This is a gap, not a pass"; arb_fork raising is recorded as 2): row X ("X skew exit 2"), NOT CLEAN. A main()
   returning None counts as 0 (the script's exit status). An exception out of tighten / skew stops corner_audit
   itself (the flow's "RULE FAILED"). (rulepar's corpus: any-nonzero would fail every route.)
2. Superseded rows, marked (for rulepar; settled here): corner_audit.SUPERSEDED = {D: rule E measures the same select
   gates; a: tighten's own A row, re-measured by A' / A'm / A'j; j: the A' row stays, this row says why A'j did not
   apply}. A non-sized row below slack whose rule letter is not in SIZED_RULES, GATE_ONLY or SUPERSEDED is row U
   (fail closed: a new rule letter gates until someone classifies it).
3. Rule J (GATE_ONLY): a J row below slack is a gating row (not sizeable). arb_fork returns 1 on a violation BEFORE
   it looks for unresolved arbiters, so "NOT RESOLVED" in its log is also a row (G J-unresolved).
4. Rule C's RAM hold bound ("hold is bounded below by 2x that: A ps vs B ps needed") is row Ch, gated.
5. Gaps: every "not audited" / "not checked" line is triaged by kind (GAP_KINDS); a kind not in the table is "?" and
   gates. Each gap is COVERED (by a named measured row, the reason in verdict.tsv), MEASURED (row Ix, see 6) or GATE
   (row G). Table below.
6. Row Ix (rule I across storage crossings, corner_audit.rule_i_cross): where tighten cannot pair a link stage because
   the request crosses a join / steer C-element, the same rule-I arithmetic with the request legs taken by
   earliest_disturbance() (a lower bound) and the data leg by rule I's own longest walk; guard req_guard.
7. auto_size.sh: a route the C-element return gate KEPT with a return below 0 guarded is NOT CLEAN (row Q); a route
   shipped with no clean iteration was already "NOT CLEAN" in result.txt, and suite_one.sh now reports it NOT-CLEAN
   instead of PASS. ceret_gate.py checks FAST_MIN and SLOW_MAX (was FAST_MIN only) and reports the worse corner.
8. Race steps (race_pad.py, auto_size.sh race_check, size_step.sh): race_find / race_kappa / xray_delay failing, a
   race_find line race_pad cannot parse (a skipped race, a race_mc traceback), a short race whose line has no macro,
   race_kappa giving fewer lines than races: each is row R!, gated.

## Tests (research/data/signoff/tests/; each FAILS on HEAD and PASSES with the patch)
- gates_test.sh TREE ROUTE OUT: fault injection into the in-process audits on a real shipped route (lfsr_s1, CLEAN as
  shipped): skew exit 2, arb_fork raising, a J row at -5, an unresolved arbiter, an F "not audited" line, an unknown
  rule letter. HEAD: 6/6 FAIL (the route reads CLEAN under each fault). Patched: 6/6 PASS, control still CLEAN.
  This is also the negative control on a real route: skew exit 2 forced on a shipped CLEAN route makes it NOT CLEAN.
- ch_test.sh: rule C's hold bound forced short on gather_s4: HEAD no row, patched "Ch -567".
- race_pad_test.sh: 7 cases (skipped race, race_mc failure, all skipped, race_find failed, race_kappa failed, kappa
  line missing, short race without a macro) + a control. HEAD 7/7 FAIL, patched 7/7 PASS, control no row on both.
- ceret_test.py: ce_return stubbed so that only SLOW_MAX has a negative guarded return: HEAD "ok" exit 0 (FAIL),
  patched "NEG ... corner=slow_max" exit 1 (PASS). On 4 real sample routes both corners change no verdict; lfsr_s2
  x4's worst guarded return is at SLOW_MAX (5 ps; 33 ps at FAST_MIN): the slow corner is not redundant.
- q_row_test.sh: rule()'s own Q-row lines (cut from auto_size.sh) on a stub kept-negative route (v26 fold64's
  -1258 ps): HEAD has no such lines (FAIL), patched writes "Q -1258 ..." (PASS).
- NOT tested by a run: race_check's xray_delay row, size_step.sh's rows (shell paths of a full flow; read, not run),
  suite_one.sh's NOT-CLEAN.

## Effect on shipped routes (sample chosen by kind before any result; both rule bands 0.20 / 0.31)
| route | kind | HEAD | patched | gating rows |
|---|---|---|---|---|
| brl_s4 (branchloop s4 p8) | tight loop | CLEAN | CLEAN | - |
| lfsr_s1 (lfsrfind s1 x2) | loop | CLEAN | CLEAN | - |
| lfsr_s2 (lfsrfind s2 x4) | x4 form | CLEAN | CLEAN | - |
| horner_s2 (horner s2 x8) | x8 form, 27 DSP | CLEAN | CLEAN | - (skew exit 1 at 0.31: rows decide) |
| gather_s4 (gather s4 x2) | memory | CLEAN | NOT CLEAN | 1 G I-capture: ulink_n_dataResult_7 (load result) |
| mul_s1 (mul_example s1 x2) | DSP + RAM | CLEAN | NOT CLEAN | 2 G I-capture: ulink_n_dataResult, _3 (load results) |
Every memory kernel will read NOT CLEAN the same way: the link that captures a load's result has no rule measuring
its data against its enable (tighten prints "data enters from outside the design ... -- not audited"; the data comes
from the station's capture latch, or from the RAM output its done selects). That is a real unmeasured constraint,
not a triage artefact; it needs the station-aware row below. Until then, landing the patch stops the flow from
shipping memory kernels CLEAN. Decide with that known.
Runtime: the triage adds ~1 s on x2 routes and ~100 s on horner x8 (205 -> 308 s per band, the I-crossing walks).

Farm-wide (origin/claude/cluster, 133125 corner_audit runs): audit exits tighten/skew/arb 1/0/0 81366, 1/1/0 49380,
0/0/0 2307, 0/1/0 60, 1/0/1 12; no exit >= 2 recorded anywhere. Shipped v29/v30 routes (keep/shipped_scan.tsv,
keep/tools/scan_shipped.py): 185 of 212 have audit records: none has an audit exit >= 2, a J row below 0, a kept negative
C-element return or an unparsed race line; 10 (prime x2 s1-4, digitdiv / digitsum s2-4) logged "no latch-fed steer
race found" with no race file kept (a race_find crash reads the same: not decidable from the records); 27 local-part
routes kept no audit output at all. So no shipped route is shown to change verdict by items 1-4 and 7-8; the gap
triage (item 5) changes the memory kernels (above).

## Gap triage, by kind (corner_audit.GAP_KINDS / gap_triage)
| kind | tighten / skew / arb text | disposition |
|---|---|---|
| A-noreq | nothing outside X reaches its request | COVERED by its A'j / A' / A'm row (rule A, sized), else G |
| H-nodata | no path from this node back to its own data | COVERED when no kernel node reaches the latches' data (own latch LUTs only; or the bench, whose data changes only after the handshake, through 2-flop synchronisers); else G |
| I-noup / I-notime | data from outside / no upstream node both requests and feeds | COVERED if every latch is a measured A'j capture, or only own / bench sources reach the data (bench registers operands >= 1 bench cycle before S_ISSUE); else MEASURED by Ix (rule_i_cross) when it times; COVERED by the A row of a cell whose boundary holds every kernel source (a merge's index olink) -- NOT measured there: the wire from the cell output to this latch's D; G I-capture when the data comes from a load station; else G |
| F / K / L unmeasured | -- not audited | G (a sized rule did not run) |
| B-noclock / B-nosource | RAM setup not measured | G |
| C-ambiguous / C-cannotpair / C-nopath | clock-to-out not measured | G |
| D-unmeasured | rule D not measured | COVERED by the gate's E row, else G |
| E-orphan | N gate(s) share no launch ... not checked | G (skew does not name the gates) |
| E-noknob | no knob is attributable | COVERED: an attribution note; the E row gates |
| J-unresolved | NOT RESOLVED | G |
| ? | any other "not audited" / "not checked" | G (fail closed) |
On the sample: if_loop / prime counts from PROGRAM (40 / 28) were not re-run; the 6 routes carry 23-112 gap lines each,
all dispositioned (verdict.tsv); worst Ix margin 248 ps (horner_s2), every other route >= 1354 ps.

## Designs, not implemented
- Station-aware row (I-capture): load result link L: must-be-earlier = RAM clock -> DO -> capture latch ucap D (and
  ucap EN -> Q) -> L's latch D; must-be-later = the station's done -> L's request line -> L's controller -> L's enable
  close. Both legs start at the station's clock edge (rule C already times clock -> done); the row is rule C's
  clock-to-out arithmetic continued one stage. The same row covers capture-latch setup (DO at ucap D before ucap's
  enable closes), which today only rule C's "done after DO" implies.
- Arbiter fork 3 (A0's RISE, audit REPORT fork table): extend rule J's arithmetic as a screen: late = A0 -> ustate
  (its A0 pin arc); early = A0 -> ua_k -> A_k -> client -> r_k falls -> ustate; one row per (arbiter, client); the
  early leg crosses the client (a shortest walk through storage, earliest_disturbance); gate below 0.
- Station stale acknowledge (fork 4, bdc/mem.py done = joined & (p_ack | done)): late = p_ack's fall -> udone;
  early = p_ack -> uhold -> hold -> the producers' links -> the next request -> joined -> udone (earliest_disturbance
  from p_ack's fall to udone's joined pin); row per station; gate below 0. Both are small on top of
  earliest_disturbance; not written for lack of time, and each needs a negative control (slow the late leg x2.5 in
  the SDF, as rule J's own discovery did).
- RAM hold: the stated bound (2 x the clock-to-out line) is now row Ch; a measured hold row is not written.
