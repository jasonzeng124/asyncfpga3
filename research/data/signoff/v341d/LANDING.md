# v34.1d's rule part: LANDED as code at the head, 2026-12-25T12:25Z (main session cluster-research-34200543-1)

What landed: helper v341d's `patches/v341d_rule.patch` (md5 43233ea9, parts 1-5: tie order by name; polf + rule F' +
elem_arc on every through-cell hop; npnr's un-escape parts 1-2; hold_fast's local unescape; the unit test) **plus
`patches/alt_fprime_gate_only.patch`** (md5 b9fe803e): rule F' is GATE-ONLY (in corner_audit's GATE_ONLY, not in
SIZED_RULES). Report: REPORT.md here (the helper's, verbatim).

## Main's decision: F' gate-only, not sized
- Sized F' (the helper's default) lets the sizer shrink lines that NO rule measured before (HEAD: "on no measured
  constraint: kept") to the floor, because one F' row crosses them on its back walk and has slack (if_loop_3 s3 round 1:
  N13__2 / N22__0 / N36__0 / N42__0 _FOLINK 3 -> 1, UCONTROL_MERGE3_OLINK 2 -> 1; REPORT 5d). F' measures whether a
  FASTRISE ack line is filled before its input falls; it says nothing about what those FOLINK lines are for. Shrinking a
  line because an incidental constraint has slack is the "shorten a delay for speed" direction CLAUDE.md forbids, for
  9 elements.
- Formal A124 asks for F' to GATE ("P3 must gate as rule F'"); it does not ask for it to size.
- Gate-only cost: a negative F' row is unfixable (NOT CLEAN). Measured: 0 F' rows below 0 on polf's 128 routes (min +1038
  SLOW / +474 FAST), 0 gating NA; on if3 r1 the gate-only round-1 proposal is byte-identical to HEAD's (REPORT 5d).
- Codes: rule code f21ecea3e632 -> **349d36eebe26** (gate-only; the helper's sized tree was dc2a14e47be8);
  v34 flow code c8694ee0c33b -> **72c0bd9be91b** (part 3 touches cells/gls/fid).

## Checks run here at landing (landing/*.txt)
- tests/test_v341d_rule.py on the landed tree: RESULT PASS (with 7a expecting GATE_ONLY). NEGs each exit 1 and fail
  exactly their cases: nohopmin 1 3b; nofprime 2 3 3b 4 5 6 7a; excuseall 5; unsorted 8a 8b; oldunesc 9.
- research/data/signoff/polf/tests/test_rule_f_polarity.py: PASS; its 5 NEGs (blind notap nobinate nomin notwin) rc 1.
- cells/verify/test_*.py: 15 / 15 rc 0.
- Not re-done here: the census (128 routes) and the 3 routed arms (all three ran F' SIZED; gate-only routes were not built).

## Pins: NOT moved
research/data/v34/v34_code.sh still pins v34.1c (rule f21ecea3e632, flow c8694ee0c33b, npnr m13): the v34 body refuses this
head until the re-pin. The re-pin lands with npnr's m15 (its C++ round re-aligned to this code; PROGRAM open work 8: a rule
change lands in both), after the v34c resumes (v34c1_l_r1 / _r2 / _r3, filed at v34.1c commits) are done.

## PREDICTION for the first farm rows after the re-pin (written before any)
- digitdiv x2 and if_loop_3 x2: the t_back padding goes (N24__2_UACK / N30_UACK 15-60 elements, not 1100-1450);
  digitdiv s3 kwin_smax -60 .. -75 % (the arm: -71 %), if_loop_3 within -5 .. +2 %.
- Every other row: verdicts unchanged (census: 0 CLEAN <-> NOT-CLEAN at either corner), kwin within its seed scatter.
- If any route shows a gating F' row below 0, that is a finding (the census saw none), not a reason to size F'.
