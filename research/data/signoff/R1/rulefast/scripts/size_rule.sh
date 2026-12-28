#!/bin/bash
# size_rule.sh TREE HW RD SPEC OUT -- the flow's sizing rule (TREE's auto_size.sh rule(), unmodified: corner_audit
# CA_SIZERULE=1 at 0.20 / 0.31 + merge_rules.py) on a built route, with the spec's ENV exported and the effective sizes
# (size_io.py cur on the untrimmed route + the spec's TRIMS), as research/tools/static/rejudge_rule.sh steps 1 and 3 do
# but WITHOUT --no-size (the sizing output is compared too).  OUT gets rule_0.20/ rule_0.31/ rule/ (every file corner_audit
# and merge_rules write), ca_0_<band>.txt (corner_audit's stdout), sizes_in.vh, rc.txt.
set -uo pipefail
R=$(cd "$1" && pwd); HW=$(readlink -f "$2"); RDX=$(readlink -f "$3"); SPEC=$(readlink -f "$4"); OO=$5
mkdir -p "$OO"; OO=$(cd "$OO" && pwd)
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
K=$(get K); S=$(get SEED); Z0=$(get SIZES); TR=$(get TRIMS); XE=$(get ENV); D=${K}_bench_gen
N=sz_${K}_$S; i=0; NI=${N}_$i
rm -rf "$RUNS/hw/$NI" "$RUNS/r/$NI" "$RUNS/ca/$NI" "$RUNS/auto/$N"; mkdir -p "$RUNS/hw" "$RUNS/r" "$RUNS/auto/$N"
ln -s "$HW" "$RUNS/hw/$NI"; ln -s "$RDX" "$RUNS/r/$NI"
A=$RUNS/auto/$N; Z=$A/sizes_$i.vh
rp() { case $1 in /*) echo "$1";; *) echo "$R/$1";; esac; }
python3 "$R/research/tools/inplace/size_io.py" cur "$R" "$HW/${D}_routed.untrimmed.json" "$(rp "$Z0")" "$Z" > "$OO/size_io.log" 2>&1 \
  || { echo "rc=SIZE_IO_FAILED" > "$OO/rc.txt"; exit 0; }
if [ -n "$TR" ] && [ "$TR" != - ]; then
  python3 - "$Z" "$(rp "$TR")" > "$OO/trims_applied.txt" <<'PY'
import re, sys
z, tr = sys.argv[1:3]
t = dict(l.strip().split("=", 1) for l in open(tr) if "=" in l)
out, seen = [], set()
for l in open(z).read().splitlines():
    m = re.match(r"`define\s+(\S+)\s+(\d+)", l)
    if m and m.group(1) in t:
        out.append("`define %s %s" % (m.group(1), t[m.group(1)])); seen.add(m.group(1))
        print("trim %s %s -> %s" % (m.group(1), m.group(2), t[m.group(1)]))
    else:
        out.append(l)
for k in sorted(set(t) - seen):
    print("NOT A LINE %s" % k)
open(z, "w").write("\n".join(out) + "\n")
PY
fi
cp "$Z" "$OO/sizes_in.vh"
# shellcheck disable=SC2086
[ -n "$XE" ] && export $XE
unset NEXTPNR_ASYNC_GRAPH
T=$R/research/tools/auto
FN=$(sed -n '/^rule() {/,/^}/p' "$T/auto_size.sh")
O=$A
eval "$FN"
rule "$i" "$Z"; rrc=$?
echo "rc=$rrc" > "$OO/rc.txt"
CA=$RUNS/ca/$NI
for d in rule_0.20 rule_0.31 rule; do [ -d "$CA/$d" ] && cp -r "$CA/$d" "$OO/"; done
cp "$A"/ca_0_*.txt "$OO/" 2>/dev/null; cp "$A/ca_0.txt" "$OO/" 2>/dev/null
exit 0
