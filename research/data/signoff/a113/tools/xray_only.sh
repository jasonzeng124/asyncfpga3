#!/usr/bin/env bash
# xray_only.sh: xray_delay.py WITH the FAST_MAX patch (keep/xray_fastmax.patch, not landed) on the sample, 4 at a time
S=/orcd/scratch/orcd/012/zjason/afpga/shared; TC=$S/research_tc/npnr_a18; R=/tmp/bot/tmp/signoff2/wt
export TMPDIR=/tmp/bot/tmp/signoff2/tmp
G=/tmp/bot/runs/gen_vcd/routes; OUT=/tmp/bot/tmp/signoff2/routes
one() { local n=$1 g=$G/$2 k=$3 d=$OUT/$1/seed1/pnr
  PYTHONPATH=$TC/openxc7-src/prjxray python3 "$R/cells/gls/fid/xray_delay.py" --routed "$g/${k}_bench_gen_routed.json" \
    --sdf "$g/${k}_bench_gen.sdf" --out "$d/soak_xray.sdf" --arcs "$OUT/$n/arcs.tsv" > "$OUT/$n/xray.log" 2>&1 || echo "$n xray FAILED"
  echo "$n $(grep -c 'FAST_MAX [0-9-]* \*/' $d/soak_xray.sdf) FAST_MAX comments $(date -u +%T)"; }
one horner_s2 horner_s2 horner & one brl_s4 brl_s4 branchloop & one mul_s1 mul_s1 mul_example & one gather_s4 gather_s4 gather & wait
one lfsr_s2 lfsr_s2 lfsrfind & one lfsr_s1 lfsr_s1 lfsrfind & wait; echo "xray done $(date -u +%T)"
