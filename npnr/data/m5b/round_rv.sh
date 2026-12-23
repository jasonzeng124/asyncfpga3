#!/usr/bin/env bash
# (scratch/m5b copy of scratch/review/round_r4.sh: SZ_R = research a3cb05fa07 + R1 1-3, runs/m5b/resR1, and BIN = M5b's rulec_round)
# round_r4.sh OUT [XRAY_SDF] [extra rulec_round args...] (BIN: another rulec_round binary) -- v34's rulec_round (the in-process round outside nextpnr,
# built from npnr-v34's xilinx/rulec in runs/review/rulec) on M5's kept countloop s1 round 4 (runs/m5/cl_fk: the
# same route as v34's cl_v34 r4), with the flow's environment from the countloop spec.  XRAY_SDF defaults to the
# round's kept xray.inproc.sdf; pass a modified copy for a perturbation test.  Prints status.txt and the gap / J counts.
set -uo pipefail
D=~/dev2/proj/afpga-npnr; O=$1; shift
A=$D/runs/m5/cl_fk/lane/sizer/bq_countloop_1/r4
X=${1:-$A/xray.inproc.sdf}; [ $# -gt 0 ] && shift
SPEC=$D/repo/npnr/data/cyc/specs/countloop_s1.spec
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
for kv in $(get ENV); do export "$kv"; done
export SZ_R=$D/runs/m5b/resR1 SZ_START=$D/runs/m5b/resR1/$(get SIZES)
# the lane's own value (inproc.txt of cl_v34 r4 says CA_CELL_BAND m36, CA_PAD_STALL_PS 10)
export CA_CELL_BAND=${CA_CELL_BAND-m36} CA_PAD_STALL_PS=${CA_PAD_STALL_PS-10}
rm -rf "$O"; mkdir -p "$O/r4"; R=$O/r4
cp "$A/routed.json" "$A/arcs.tsv" "$R/"
nice -n 10 "${BIN:-$D/runs/m5/npnr/xilinx/rulec/rulec_round}" --dir "$R" --round 4 --json "$R/routed.json" --xray "$X" --threads 1 "$@" \
  > "$R/rulec_round.out" 2> "$R/rulec_round.err"
echo "rc=$? status: $(cat "$R/status.txt" 2>/dev/null)"
for b in 0.20 0.31; do
  rp=$R/ca/rule_$b/report.txt
  echo "band $b: gaps $(sed -n '/^gaps the audits report/,$p' "$rp" | tail -n +2 | grep -c .)," \
       "NEGATIVE rows by rule: $(sed -n '/^NEGATIVE at this corner/,/^$/p' "$rp" | awk 'NR>1 && NF {print $1}' | sort | uniq -c | tr '\n' ' ')," \
       "negative_sized rows $(tail -n +2 "$R/ca/rule_$b/negative_sized.tsv" | grep -c .)"
done
echo "merged negative_sized rows: $(tail -n +2 "$R/ca/rule/negative_sized.tsv" | grep -c .)"
