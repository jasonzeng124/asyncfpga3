#!/usr/bin/env bash
# test_fasm2net_constlut.sh BUILD [FASM2NET] -- fasm2net.py's SDF re-key on a route whose bits drive a GND / VCC tie
# from a LUT of constant function (helper dynbuf4, 2026-12-23; dynbuf_f20a task 7 countloop u8 and dynbuf_f22b task 180
# crcu8 x2: nextpnr ties a 5FF's D to its GND net and routes that net out of an INIT-0 A6LUT in another slice; the bits
# show the LUT as the driver, and HEAD's re-key counted "DRIVER MISMATCH", so gls38.sh's delay gate refused the GLS).
# BUILD: a build38.sh dir after gls38.sh (BUILD/route/dynsil_top.bit, BUILD/gls/{san_routed.json, xray.sdf}).
# FASM2NET: the decoder under test (default: this tree's cells/gls/fid/fasm2net.py). The gate count is gls38.sh's own
# grep ('DRIVER MISMATCH|cell arcs for a bel this netlist does not have', summed). Checks:
#   POS   the route as built: gate count 0, and every sink re-keyed as "...driven on the board by a LUT whose function
#         is that same constant" is one the bits drive from such a LUT (report.txt's mismatch examples: none left);
#   NEG-a the same sink's SDF source moved to nextpnr's OTHER constant net (VCC for a GND tie): must count >= 1
#         (a LUT of constant 0 is not nextpnr's VCC);
#   NEG-b the same sink's SDF source moved to a live cell's output (a real other driver): must count >= 1;
#   NEG-c one SDF CELL block re-pointed to a cell name the routed JSON does not have (a cell arc whose bel the decoded
#         netlist lacks, i.e. a genuinely missing arc): must count >= 1.
# Prints one line per check and "TEST PASS" / "TEST FAIL"; exit 0 only on PASS. HEAD's fasm2net.py fails POS.
set -uo pipefail
B=$(cd "$1" && pwd); R=$(cd "$(dirname "$0")/../../.." && pwd)
F=${2:-$R/cells/gls/fid/fasm2net.py}
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}; export TC PYTHONPATH=$TC/openxc7-src/prjxray
W=$(mktemp -d "${TMPDIR:-/tmp}/t_constlut.XXXXXX")
gate() { { grep -E 'DRIVER MISMATCH|cell arcs for a bel this netlist does not have' "$1" || true; } \
         | { grep -oP '\d+\s*$' || true; } | awk '{s += $1} END {print s + 0}'; }
run() {  # run NAME SDF -> W/NAME/fasm2net.log
  mkdir -p "$W/$1"
  python3 "$F" --ps7 --bit "$B/route/dynsil_top.bit" --out "$W/$1/fid" --names "$B/gls/san_routed.json" --sdf "$2" \
    > "$W/$1/fasm2net.log" 2>&1 || echo "  ($1: fasm2net rc $?)"
}
ok=1
run pos "$B/gls/xray.sdf"
g=$(gate "$W/pos/fasm2net.log")
nf=$(grep -oP 'same constant \(compared as that constant\)\s+\K\d+' "$W/pos/fasm2net.log" || echo 0)
ex=$(grep -A1 "SDF interconnect source differs" "$W/pos/fid/report.txt" | grep -oP 'e\.g\. \K\S+' | head -1)
echo "POS   gate count $g (must be 0); constant-LUT ties folded $nf; mismatch example left: ${ex:-none}"
[ "$g" = 0 ] || ok=0
# the sink to perturb: the first one the bits drive from a constant-function LUT where nextpnr's SDF names a constant
# net (found by HEAD's mismatch example, or by fasm_equiv's own "driver is a LUT with a constant function" list)
python3 - "$B" "$W" <<'PY' > "$W/negs.txt" || { echo "NEG set-up failed: $(tail -1 "$W/negs.txt")"; ok=0; }
import json, re, sys
b, w = sys.argv[1:3]
top = json.load(open(b + "/gls/san_routed.json"))["modules"]["top"]
cells = top["cells"]
bel = {cn: c["attributes"].get("NEXTPNR_BEL", "") for cn, c in cells.items()}
fj = json.load(open(w + "/pos/fid/fasm_routed.json"))["modules"]["top"]["cells"]
const = {cn: c["type"] for cn, c in cells.items() if c["type"] in ("PSEUDO_GND", "PSEUDO_VCC")}
RE_IC = re.compile(r"\(INTERCONNECT\s+(\S+)\s+(\S+)\s+(\(.*)$")
RE_INST = re.compile(r"\(INSTANCE\s+(\S*?)\)")
lines = open(b + "/gls/xray.sdf").read().split("\n")
un = lambda s: s.replace("\\", "")
raw_of = {}          # unescaped cell name -> one raw SDF token of it (cell/pin)
tie = live = None
lutconst = lambda n: n in fj and fj[n]["type"] == "SLICE_LUTX" and len(set(fj[n]["parameters"].get("INIT", "x"))) == 1
drv_of = {}          # fasm bit -> (bel, pin) of its driver in the decoded netlist
for n, c in fj.items():
    for p, bl in c["connections"].items():
        if c["port_directions"].get(p) == "output" and bl:
            drv_of[bl[0]] = (n, p)
for i, l in enumerate(lines):
    m = RE_IC.search(l)
    if not m:
        continue
    s, d = un(m.group(1)), un(m.group(2))
    sc, dc = s.rpartition("/")[0], d.rpartition("/")[0]
    raw_of.setdefault(sc, m.group(1).rpartition("/")[0])
    sb, (db, dp) = bel.get(sc), (bel.get(dc), d.rpartition("/")[2])
    if tie is None and sc in const and db in fj:
        bl = fj[db]["connections"].get(dp)
        if bl and bl[0] in drv_of and lutconst(drv_of[bl[0]][0]):
            tie = (i, const[sc])
    if live is None and sc not in const and sb in fj and cells[sc]["type"] == "SLICE_LUTX":
        live = (i, m.group(1))
if tie is None:
    sys.exit("no SDF interconnect from a constant net into a pin the bits drive from a constant-function LUT")
want = "PSEUDO_VCC" if tie[1] == "PSEUDO_GND" else "PSEUDO_GND"
other = [cn for cn, t in const.items() if t == want]
if not other:
    sys.exit("the routed JSON has no %s cell" % want)
# its SDF token: one the SDF already uses, else the name with every non-word character escaped (nextpnr's SDF writer)
raw_of.setdefault(other[0], re.sub(r"([^A-Za-z0-9_])", r"\\\1", other[0]))
m = RE_IC.search(lines[tie[0]])
a = list(lines)
a[tie[0]] = lines[tie[0]].replace(m.group(1), raw_of[other[0]] + "/Y", 1)
open(w + "/neg_a.sdf", "w").write("\n".join(a))
bb = list(lines)
bb[tie[0]] = lines[tie[0]].replace(m.group(1), live[1], 1)
open(w + "/neg_b.sdf", "w").write("\n".join(bb))
c = list(lines)
for i, l in enumerate(c):
    mi = RE_INST.search(l)
    if mi and un(mi.group(1)) in cells and cells[un(mi.group(1))]["type"] == "SLICE_FFX":
        c[i] = l.replace(mi.group(1), "dynbuf4_no_such_cell", 1)
        break
open(w + "/neg_c.sdf", "w").write("\n".join(c))
print("tie line %d (%s -> %s), neg-a source %s, neg-b source %s" % (tie[0] + 1, tie[1], un(m.group(2)), other[0], un(live[1])))
PY
if [ -s "$W/neg_a.sdf" ]; then
  echo "      $(cat "$W/negs.txt")"
  for n in a b c; do
    run neg_$n "$W/neg_$n.sdf"; g=$(gate "$W/neg_$n/fasm2net.log")
    echo "NEG-$n gate count $g (must be >= 1)"
    [ "$g" -ge 1 ] || ok=0
  done
else ok=0; fi
[ "${KEEP_TEST:-0}" = 1 ] && echo "kept $W" || rm -rf "$W"
[ $ok = 1 ] && { echo "TEST PASS"; exit 0; } || { echo "TEST FAIL"; exit 1; }
