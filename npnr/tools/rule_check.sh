#!/usr/bin/env bash
# rule_check.sh RUNSDIR K SEED SIZES OUT -- the flow's sizing rule (auto_size.sh rule(): corner_audit CA_SIZERULE=1 at
# bands 0.20 and 0.31, chains at 0.20, merged by merge_rules.py, with auto_size's default environment) on a route AS
# BUILT at SIZES: RUNSDIR/hw/bq_K_SEED (the untrimmed routed json when there is one) and RUNSDIR/r/bq_K_SEED/xray.sdf.
# Why: a fixed-size test (fixed_ab.sh) keeps the spec's line lengths on a new placement; if the placement made a request
# line faster than its data, the flow would raise that line, and the fixed-size period is not a design the flow ships.
# auto_size's clean test is "no negative row".  Prints: negative rows, the merged proposal's raised / lowered lines (in
# elements, not ps) and the worst negative row.  Work files: OUT.  The flow's own settings come from the environment as
# in auto_size.sh: AUTO_GUARD_E=LO,HI, and corner_audit's CA_* (flow v14: CA_BENCHCAP=1 CA_CELL_BAND=m36
# AUTO_GUARD_E=0.90,1.10; research/cluster/requests/suite13t_s5a_v14_1b.sh).
set -uo pipefail
RD=$(readlink -f "$1"); K=$2; S=$3; Z=$(readlink -f "$4"); O=$5
R=$HOME/dev2/proj/afpga-npnr/repo; T=$R/research/tools/auto
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7
D=${K}_bench_gen; H=$RD/hw/bq_${K}_$S; X=$RD/r/bq_${K}_$S/xray.sdf
J=$H/${D}_routed.untrimmed.json; [ -f "$J" ] || J=$H/${D}_routed.json
[ -f "$J" ] && [ -f "$X" ] && [ -f "$Z" ] || { echo "rule_check: missing route, sdf or sizes"; exit 1; }
rm -rf "$O"; mkdir -p "$O/seed1/pnr"; O=$(readlink -f "$O")
ln -sf "$X" "$O/seed1/pnr/soak_xray.sdf"; ln -sf "$J" "$O/seed1/pnr/soak_routed.json"; cp "$Z" "$O/seed1/pnr/sizes.vh"
cd "$R"
GE=""; [ -n "${AUTO_GUARD_E:-}" ] && GE="--guard-lo ${AUTO_GUARD_E%,*} --guard-hi ${AUTO_GUARD_E#*,}"
for c in 0.20 0.31; do
  BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 \
  BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
    nice -n 10 python3 research/tools/corner_audit.py "$O/seed1" --prefix bridge_i.udut. \
      --band "$c" --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' $GE --out "$O/rule_$c" > "$O/ca_$c.txt" 2>&1 &
done; wait
python3 "$T/merge_rules.py" "$O/rule" "$O/rule_0.20" "$O/rule_0.31" > "$O/merge.txt" 2>&1 || { echo "rule_check: merge FAILED"; exit 1; }
neg=$(tail -n +2 "$O/rule/negative_sized.tsv" 2>/dev/null | grep -c .)
ch=$(python3 - "$Z" "$O/rule/sizes.vh" <<'PY'
import re, sys
rd = lambda p: {m.group(1): int(m.group(2)) for m in (re.match(r"`define\s+(\S+)\s+(\d+)", l) for l in open(p)) if m}
a, b = rd(sys.argv[1]), rd(sys.argv[2])
up = ["%s %d->%d" % (k, a[k], v) for k, v in sorted(b.items()) if k in a and v > a[k]]
dn = [k for k, v in b.items() if k in a and v < a[k]]
print("raised %d (+%d elements: %s) lowered %d" % (len(up), sum(b[k] - a[k] for k in b if k in a and b[k] > a[k]),
                                                    ", ".join(up), len(dn)))
PY
)
echo "rule_check $K s$S: negative $neg | $ch | worst $(tail -n +2 "$O/rule/negative_sized.tsv" | sort -t$'\t' -k2,2n | head -1 | cut -f1-3 | tr '\t' ' ')"
