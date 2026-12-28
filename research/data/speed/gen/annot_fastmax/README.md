# annot_gate.py refused every FAST_MAX-commented SDF line (found by helper tlfail 2026-12-23; fixed by research)

**FIXED 2026-12-23** in research/data/speed/gen/annot_gate.py.

## The defect
- Since the sign-off landing (0647ce6577), cells/gls/fid/xray_delay.py appends each IOPATH / INTERCONNECT's FAST_MAX
  as a block comment: `...) /* FAST_MAX 140 */`. fasm2net's copy adds one more `)` after an INTERCONNECT's comment.
- annot_gate.py's `io` / `ic` line classes were anchored at `\)$`, so every commented line was "unparsed". On
  twoloops s1 x8 the gate parsed 0 of 55527 IOPATH and 21420 of 86891 INTERCONNECT, with 153 SDF warning / error
  lines, and refused the route.
- research/tools/dyn38/gls38.sh step 4 exits 1 on any SDF warning, so every Dynamatic GLS built from HEAD's
  xray.sdf after 0647ce6577 would stop at the annotation gate. bench_gate.sh GATE_ANNOTATE=1 is affected the same way.
- The landing's check covered gen.py's read_sdf (it parses the tails identically) and the sweep of cells/ and
  research/tools; annot_gate.py, under research/data/speed/gen, was missed.
- No farm result is known to have failed this way: the requests filed after 0647ce6577 run no Dynamatic GLS.

## The fix
The two regexes accept exactly these tails after the delay columns:
- `io`: an optional ` /* FAST_MAX n */`;
- `ic`: `)`, nothing, `) /* FAST_MAX n */` or `) /* FAST_MAX n */)`.
Anything else after the line's `)` is still unparsed and refused.

## Checks
- test_annot_tails.py (research/data/speed/gen/): 6 tail forms that must be accepted and 6 that must be refused
  (another comment, extra columns, a doubled paren, junk, a comment without its paren). HEAD before the fix: FAIL (3:
  the three commented forms). Fixed: PASS. The refusals hold in both trees.
- results.txt (twoloops s1 x8, tlfail's run directory): the fixed gate gives the stripped-comment control's counts
  exactly (55527 IOPATH, 86891 INTERCONNECT, 9346 SETUPHOLD; placed / cycle-level the same) and its 40 warnings byte
  for byte. annot.sdf (gen.py's output) is the same file with and without the comments (md5 e84b16fe8b93).

## Not shown
- A Dynamatic gls38 run end to end at the fixed HEAD.
- The 40 remaining warnings (no-arc on harness LUTs that gsplit keeps at gate level) are a separate class; bench_gate's
  GATE_ANNOTATE still refuses that route on them. Helper tlfail is looking at gsplit.

annot_gate.py is in rcache's Dynamatic key (DYN_TOOLS). Those entries already miss since 0647ce6577 changed cells/gls.
