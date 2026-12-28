#!/usr/bin/env bash
# xray4.sh: the patched xray_delay.py (FAST_MAX comment) on the sample routes -> soak_xray4.sdf; with the comments
# stripped (and the PROGRAM line restored) it must equal HEAD's soak_xray.sdf byte for byte.
set -uo pipefail
S=/orcd/scratch/orcd/012/zjason/afpga/shared; TC=$S/research_tc/npnr_a18; R=/tmp/bot/tmp/signoff/wt
export TMPDIR=/tmp/bot/tmp/signoff
G=/tmp/bot/runs/gen_vcd/routes; OUT=/tmp/bot/tmp/signoff/routes
one() {  # one NAME GENDIR KERNEL
  local n=$1 g=$G/$2 k=$3 d=$OUT/$1/seed1/pnr
  PYTHONPATH=$TC/openxc7-src/prjxray /usr/bin/time -f "%e s %M KB" python3 "$R/cells/gls/fid/xray_delay.py" --routed "$g/${k}_bench_gen_routed.json" \
    --sdf "$g/${k}_bench_gen.sdf" --out "$d/soak_xray4.sdf" --arcs "$OUT/$n/arcs4.tsv" > "$OUT/$n/xray4.log" 2>&1 || echo "$n xray4 FAILED"
  sed -e 's| /\* FAST_MAX -*[0-9]* \*/||' -e 's|; FAST_MAX in a comment)")|)")|' "$d/soak_xray4.sdf" > "$OUT/$n/strip.sdf"
  if cmp -s "$OUT/$n/strip.sdf" "$d/soak_xray.sdf" && cmp -s "$OUT/$n/arcs4.tsv" "$OUT/$n/arcs.tsv"; then r=IDENTICAL; else r=DIFFERS; fi
  echo "$n $(grep -c 'FAST_MAX [0-9-]* \*/' "$d/soak_xray4.sdf") comments; stripped vs HEAD sdf + arcs.tsv: $r ($(date -u +%H:%M:%S))"
  rm -f "$OUT/$n/strip.sdf"
}
one brl_s4 brl_s4 branchloop & one mul_s1 mul_s1 mul_example & wait
one gather_s4 gather_s4 gather & one lfsr_s2 lfsr_s2 lfsrfind & wait
one lfsr_s1 lfsr_s1 lfsrfind & one horner_s2 horner_s2 horner & wait
echo "xray4 done $(date -u +%H:%M:%S)"
