#!/bin/bash
# asmcheck3.sh WT OUT -- asmcheck.sh (this directory) with research/tools/headline38/bodycmp.py in the mini copy (suitejoin3.patch:
# the group checks go through it) and three more controls on bodycmp.py itself (NEG_HS*, below). Otherwise asmcheck.sh:
# the full-suite assembler (research/tools/headline38/assemble_full_v30.sh) of the patched worktree WT,
# run on a mini copy of the files it reads (so the controls never touch WT): POS = as committed; NEG_LIST = one validation
# kernel (fibcall) and one of the 37 (horner) dropped from suite_full.txt (must stop); NEG_RATIO = one committed kernel row
# of table_v30s.txt with its ratio changed (must print DIFFERS and exit 1); NEG_VRATIO = the same in table_vals.txt.
WT=$1; OUT=$2; mkdir -p "$OUT"; T=${TMPDIR:-/tmp}/asmcheck.$$; trap 'rm -rf "$T"' EXIT
mk() { rm -rf "$T/$1"; mkdir -p "$T/$1"; ( cd "$WT" && cp --parents -r research/tools/headline38/assemble_full_v30.sh \
  research/tools/headline38/table38.py research/tools/headline38/bodycmp.py research/tools/headline38/suite_full.txt research/data/headline38 \
  research/data/validation/table research/data/validation/tasks_dyn.txt research/data/dynsil/k38_calls.tsv "$T/$1/" ); \
  rm -rf "$T/$1/research/data/headline38/full_v30"; }
run() { ( cd "$T/$1" && bash research/tools/headline38/assemble_full_v30.sh ) > "$OUT/asm_$1.txt" 2>&1; echo "$1 rc=$? $(grep -c ': SAME' "$OUT/asm_$1.txt") SAME $(grep -c ': DIFFERS' "$OUT/asm_$1.txt") DIFFERS; $(grep -m1 -o 'list / rows disagree.*' "$OUT/asm_$1.txt" | cut -c1-140)"; }
mk POS; run POS
mk NEG_LIST; sed -i -E '/^(fibcall|horner)\t/d' "$T/NEG_LIST/research/tools/headline38/suite_full.txt"; run NEG_LIST
mk NEG_RATIO; f=$T/NEG_RATIO/research/data/headline38/table_v30s.txt
python3 - "$f" <<'PY'
import re, sys
p = sys.argv[1]; L = open(p).read().split("\n")
for i, l in enumerate(L):
    m = re.match(r"(\| horner \| [^|]+ \| [^|]+ \| [^|]+ \| \*\*)([0-9.]+)(\*\*.*)", l)
    if m:
        L[i] = m.group(1) + "%.3f" % (float(m.group(2)) + 0.010) + m.group(3); break
else:
    raise SystemExit("no horner row")
open(p, "w").write("\n".join(L))
PY
run NEG_RATIO
mk NEG_VRATIO; f=$T/NEG_VRATIO/research/data/validation/table/table_vals.txt
python3 - "$f" <<'PY'
import re, sys
p = sys.argv[1]; L = open(p).read().split("\n")
for i, l in enumerate(L):
    m = re.match(r"(\| fibcall \| [^|]+ \| [^|]+ \| [^|]+ \| \*\*)([0-9.]+)(\*\*.*)", l)
    if m:
        L[i] = m.group(1) + "%.3f" % (float(m.group(2)) + 0.010) + m.group(3); break
else:
    raise SystemExit("no fibcall row")
open(p, "w").write("\n".join(L))
PY
run NEG_VRATIO
# bodycmp.py's own controls, on POS's table made here (the 37, form-matched) against the committed table_v30s.txt, which
# predates the handshake column: the column-drop path must still catch (a) one kernel's handshake cell changed by +0.010,
# (b) the handshake geomean line changed by +0.010, (c) the same table relabelled as a kernel-window table (then the column
# is not the headline ratio and may not be dropped). Each must print DIFFERS and exit 1; the unchanged table SAME, exit 0.
S=$OUT/sub_h37_table_s.txt; C=$WT/research/data/headline38/table_v30s.txt; BC=$WT/research/tools/headline38/bodycmp.py
cp "$T/POS/research/data/headline38/full_v30/sub_h37_table_s.txt" "$S" 2>/dev/null || { echo "NEG_HS: no POS table"; exit 1; }
hs() { python3 "$BC" "$1" "$C" > "$OUT/bodycmp_$2.txt"; echo "$2 rc=$? $(cut -c1-150 "$OUT/bodycmp_$2.txt")"; }
hs "$S" HS_POS
python3 - "$S" "$OUT/hs_cell.txt" <<'PY'
import sys
L = open(sys.argv[1]).read().split("\n"); h = next(l for l in L if l.startswith("| kernel |")).split(" | ")
i = h.index("ours with the bench's handshake / Dynamatic at edge")
for k, l in enumerate(L):
    if l.startswith("| horner |"):
        c = l.split(" | "); c[i] = "%.3f" % (float(c[i]) + 0.010); L[k] = " | ".join(c); break
open(sys.argv[2], "w").write("\n".join(L))
PY
hs "$OUT/hs_cell.txt" NEG_HS_CELL
python3 - "$S" "$OUT/hs_geo.txt" <<'PY'
import sys
L = open(sys.argv[1]).read().split("\n")
for k, l in enumerate(L):
    if l.startswith("ours with the bench's handshake / Dynamatic at edge (geomean;"):
        a, b = l.rsplit(" ", 1); L[k] = "%s %.3f" % (a, float(b) + 0.010); break
open(sys.argv[2], "w").write("\n".join(L))
PY
hs "$OUT/hs_geo.txt" NEG_HS_GEO
sed 's/^ours: bench-inclusive.*/ours: the KERNEL WINDOW (core request rise -> done rise, GLS; research\/data\/kwin)/' "$S" > "$OUT/hs_kw.txt"
hs "$OUT/hs_kw.txt" NEG_HS_KW
