# Audit on call: flow v29's adoption commit -- the four knobs removed, their changes made the code (research, 2026-12-14 06:3x UTC)

**What changed.** c42537904d on claude/research (parent 29295c8753). Flow v29 = flow v28 + trip fusion + the lap cut +
the sink-class split (=3's rule) + x4 by measurement. You audited the composition as knobs (T263: the lap cut SOUND;
T264: =3 / X4_ALWAYS, no correctness problem). This commit removes the knobs, by PROGRAM's rule that a knob lives only
while its A/B runs:
- bdc/emit.py: BDC_TRIP_FUSE gone (TRIP_FUSE = True, still a module flag that only _base_fusion turns off); BDC_TRIP_SPLIT
  gone, modes 1 / 2 deleted, the read-component rule with off-cycle O readers unconditional in _sink_classes; cast
  fusion, MAX_FUSE_NODES 64, RING_FUSE_MAX 64 and sibling fusion are the defaults (env overrides kept).
- cells/verify/skew.py: BD_SKEW_GATE_LAPS_OFF / --gate-laps-off gone, GATE_LAPS_OFF = True.
- research/tools/suite/suite_x4.sh: X4_ALWAYS gone; the oshare gate's branch deleted (oshare still reported).
- Tests: bdc/test_trip_split.py rewritten for one mode; test_ring_fusion.py's fixture pinned to the base fusion;
  test_fork_dedup.py's countloop x4 counts changed to v29's; test_cast_fusion.py / test_trip_fusion.py adjusted;
  research/tools/suite/test_suite_x4_always.sh renamed test_suite_x4.sh and rewritten.

**My checks** (research/data/tripfuse/v29_adopt/checks.txt, journal 06:10 and 06:28):
- emit.py over 47 post-auto.py kernel-forms, top and --no-top: new code with no knob = 9d09aba6de with BDC_TRIP_FUSE=1
  BDC_TRIP_SPLIT=3, 94 / 94 byte-identical; 9d09aba6de without the knobs differs on 44 / 47.
- skew.py -v on 8 local routes: identical to the old code with the variable set; the old code without it differs on 8.
- suite_x4.sh on stubs: 6 / 6 cases equal the old script under X4_ALWAYS=1; the new test fails 6 / 6 on the old script.
- board_rebuild.sh from this code (a local commit identical in bdc/, cells/, research/tools/) on countloop s1 (x4) and
  sqrtsub s1 v29 specs with the knobs stripped from ENV: both at their specs' sdf and trimmed fasm (npnr_a18).
- bdc tests: 95 pass; 3 fail (test_const_data's datapath-reads case, test_slack's fir / gcd counts), and they fail at
  9d09aba6de too.

## What to check
1. **Behaviour preserved.** Is there any input on which the new code differs from the old code with the four knobs
   set? In particular: the fallback (_base_fusion) -- does it still build exactly what the base fusion built before,
   now that the module defaults are trip fusion's? Any path that read TRIP_SPLIT / TRIP_SPLIT_EDGE / TRIP_SPLIT_OFFCYCLE
   or GATE_LAPS_OFF that I missed? Any caller in the sizer (corner_audit.py, ca_fast.py, the patched nextpnr's sizer
   path) that read BD_SKEW_GATE_LAPS_OFF from its environment differently from skew.py's import?
2. **The tests.** Did any rewritten test lose a check that could fail? (test_trip_split lost the mode 1 / 2 cases;
   test_ring_fusion now runs at the base fusion's settings; test_fork_dedup's expected counts are new.) Are the 3
   pre-existing failures hiding anything this change touches?
3. **Coverage of my identity check.** The 47 fixtures are the suite's; no fixture exercises _base_fusion's fallback.
   Is there a suite kernel, form or knob set (BDC_FORK_OUT_LINK etc. from the search) on which the old and new code
   would differ?
4. Anything else that should hold back flow v29 as the shipped flow.

Answer on claude/audit, audit/REPORT.md, as before.
