#!/bin/bash
# asmcheck.sh WT OUT -- the full-suite assembler (research/tools/headline38/assemble_full_v30.sh) of the patched worktree WT,
# run on a mini copy of the files it reads (so the controls never touch WT): POS = as committed; NEG_LIST = one validation
# kernel (fibcall) and one of the 37 (horner) dropped from suite_full.txt (must stop); NEG_RATIO = one committed kernel row
# of table_v30s.txt with its ratio changed (must print DIFFERS and exit 1); NEG_VRATIO = the same in table_vals.txt.
WT=$1; OUT=$2; mkdir -p "$OUT"; T=${TMPDIR:-/tmp}/asmcheck.$$; trap 'rm -rf "$T"' EXIT
mk() { rm -rf "$T/$1"; mkdir -p "$T/$1"; ( cd "$WT" && cp --parents -r research/tools/headline38/assemble_full_v30.sh \
  research/tools/headline38/table38.py research/tools/headline38/suite_full.txt research/data/headline38 \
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
