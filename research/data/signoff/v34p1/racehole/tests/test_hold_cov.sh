#!/bin/bash
# test_hold_cov.sh TREE -- item 3 (helper racehole, 12-23): what research/tools/static/hold_fast.py cannot time must not
# read PASS. Constructed SDFs in nextpnr's form (PS7 FCLKCLK0 -> BUFGCTRL -> flop clocks; one flop -> LUT -> flop hold
# path at +38 ps slack at every bound; --arcs with FAST_MAX = the SDF's value), run through TREE's hold_fast.py with the
# dynsta flow's dyn_sta.py (research/data/static/patches/dynsta/dyn_sta.patch applied to a copy when TREE's lacks it).
#   base   the hold path only, plus a constant-fed flop and a PS7-fed flop       -> PASS (the control)
#   lram   base + a LUT-RAM (SLICE_LUTX with WE / DI1 / CLK nets) whose O6 feeds a flop -> must not be PASS
#   nocap  base + a flop clocked from a LUT (no capture clock), its D from a flop -> must not be PASS
#   unk    base + a flop fed only by a cell output with inputs but no arc (untimed) -> must not be PASS
#   NEG    base with the hold path 100 ps shorter (slack +38 -> -62 ps)       -> FAIL (a violation is still caught)
# PASS (exit 0) iff base PASS, lram / nocap / unk not PASS, NEG FAIL.
set -uo pipefail
T=$(cd "$1" && pwd); W=$(mktemp -d "${TMPDIR:-/tmp}/thc.XXXXXX"); trap 'rm -rf "$W"' EXIT
D=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$W/t/research/tools/static" "$W/t/research/tools/suite"
cp "$T/research/tools/static/hold_fast.py" "$W/t/research/tools/static/"; cp "$T/research/tools/suite/dyn_sta.py" "$W/t/research/tools/suite/"
if ! grep -q '^def unescape' "$W/t/research/tools/suite/dyn_sta.py"; then
  P=${DYNSTA_PATCH:-$T/research/data/static/patches/dynsta/dyn_sta.patch}
  [ -f "$P" ] || P=$D/dyn_sta.patch
  ( cd "$W/t" && patch -s -p1 < "$P" ) || { echo "test_hold_cov: cannot apply the dynsta dyn_sta.patch"; exit 2; }
fi
python3 - "$W" <<'PY'
import os, sys
w = sys.argv[1]
def sdf(name, extra_ic=(), extra_cells=(), hold_path=50, lut_ff=100):
    ic = [("ps7/FCLKCLK0", "bufg/I0", 200), ("bufg/O", "ff1/CK", 400), ("bufg/O", "ff2/CK", 400),
          ("bufg/O", "ffc/CK", 400), ("bufg/O", "ffp/CK", 400),
          ("ff1/Q", "lut1/A1", hold_path), ("lut1/O6", "ff2/D", lut_ff),
          ("gnd/G", "ffc/D", 0), ("ps7/MAXIGP0WDATA0", "ffp/D", 300)] + list(extra_ic)
    cells = [("BUFGCTRL", "bufg", ["(IOPATH I0 O (80:80:80) (80:80:80))"], []),
             ("PS7_PS7", "ps7", [], []), ("PSEUDO_GND", "gnd", [], []),
             ("SLICE_LUTX", "lut1", ["(IOPATH A1 O6 (50:50:50) (50:50:50))"], [])]
    for f in ("ff1", "ff2", "ffc", "ffp"):
        cells.append(("SLICE_FFX", f, ["(IOPATH (posedge CK) Q (100:100:100) (100:100:100))"],
                      ["(SETUPHOLD (posedge D) (posedge CK) (-60:-60:-60) (262:262:262))"]))
    cells += list(extra_cells)
    L = ['(DELAYFILE', ' (SDFVERSION "3.0")', ' (CELL (CELLTYPE "top") (INSTANCE )', '  (DELAY (ABSOLUTE']
    L += ["   (INTERCONNECT %s %s (%d:%d:%d) (%d:%d:%d))" % (s, d, v, v, v, v, v, v) for s, d, v in ic]
    L += ['  ))', ' )']
    for ct, inst, io, chk in cells:
        L.append(' (CELL (CELLTYPE "%s") (INSTANCE %s)' % (ct, inst))
        if io:
            L.append('  (DELAY (ABSOLUTE ' + " ".join(io) + '))')
        if chk:
            L.append('  (TIMINGCHECK ' + " ".join(chk) + ')')
        L.append(' )')
    L.append(')')
    open(os.path.join(w, name + ".sdf"), "w").write("\n".join(L) + "\n")
    with open(os.path.join(w, name + ".tsv"), "w") as f:
        f.write("kind\tsrc\tdst\tfast_max_ps\n")
        for s, d, v in ic:
            f.write("IC\t%s\t%s\t%d\n" % (s, d, v))
        f.write("IO\tbufg/I0\tbufg/O\t80\n")
ff = lambda n: ("SLICE_FFX", n, ["(IOPATH (posedge CK) Q (100:100:100) (100:100:100))"],
                ["(SETUPHOLD (posedge D) (posedge CK) (-60:-60:-60) (262:262:262))"])
sdf("base")
sdf("NEG", hold_path=0, lut_ff=50)
sdf("lram", [("ff1/Q", "ram/DI1", 300), ("ff1/Q", "ram/WE", 300), ("bufg/O", "ram/CLK", 400), ("gnd/G", "ram/A1", 0),
             ("ram/O6", "ffr/D", 300), ("bufg/O", "ffr/CK", 400)],
    [("SLICE_LUTX", "ram", ["(IOPATH A1 O6 (50:50:50) (50:50:50))"], []), ff("ffr")])
sdf("nocap", [("lut1/O6", "ffn/CK", 300), ("ff1/Q", "ffn/D", 500)], [ff("ffn")])
sdf("unk", [("ff1/Q", "odd/A1", 300), ("odd/O6", "ffu/D", 300), ("bufg/O", "ffu/CK", 400)],
    [("SLICE_LUTX", "odd", [], []), ff("ffu")])
PY
bad=0
for c in base lram nocap unk NEG; do
  python3 "$W/t/research/tools/static/hold_fast.py" "$W/$c.sdf" --arcs "$W/$c.tsv" > "$W/$c.out" 2>&1
  v=$(sed -n 's/^  hold_verdict \([A-Z]*\).*/\1/p' "$W/$c.out"); v=${v:-NONE}
  case $c in base) want=PASS; ok=$([ "$v" = PASS ] && echo 1);; NEG) want=FAIL; ok=$([ "$v" = FAIL ] && echo 1);;
             *) want="not PASS"; ok=$([ "$v" != PASS ] && [ "$v" != NONE ] && echo 1);; esac
  echo "case $c: hold_verdict $v (want $want) -> $([ "${ok:-}" = 1 ] && echo ok || echo WRONG) | $(grep -E '^  (endpoints|coverage):' "$W/$c.out" | tr -s ' ' | tr '\n' ' ' | cut -c1-330)"
  [ "${ok:-}" = 1 ] || { bad=1; tail -3 "$W/$c.out"; }
done
[ "$bad" = 0 ] && echo "test_hold_cov: PASS ($T)" || echo "test_hold_cov: FAIL ($T)"
exit $bad
