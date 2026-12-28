#!/usr/bin/env bash
# run38.sh KERNEL SEED FRONT_ROOT ROOT -- one (kernel, placer seed) end to end: build38.sh from FRONT_ROOT/KERNEL
# (front.sh's staged export), gls38.sh, edge38.sh. Everything under ROOT/KERNEL_sSEED/; phase wall times in
# ROOT/KERNEL_sSEED/phases.txt; one status line in ROOT/KERNEL_sSEED/result.txt:
#   status=OK|BUILD-FAILED|GLS-FAILED|NO-EDGE|CONTROL-FAILED|GENSIM-REFUSED kernel=K seed=S [edge row fields]
# then (since 2026-12-22, owner 22:12 UTC: "Stamp every result with the simulator that made it") the simulator stamp
# "sim=... shadow=..." of the search's rows (research/tools/eventgraph/simagg.sh over sweep.tsv's columns 14-15, the
# fliprun's too; "sim=none shadow=-" before any row): sim=gensim@<gen_md5>/<mode>/<commit> when every row was the
# generator's; a vvp fallback (gls38.sh / sweep38.sh) or a shadow that differed shows there; shadow=DIFFERS:...[pP_mM]
# names the periods whose standing shadow check disagreed (evidence in edge/sweep/shadow_pP_mM/).
set -uo pipefail
K=$1; S=$2; FR=$(cd "$3" && pwd); mkdir -p "$4"; RT=$(cd "$4" && pwd)
D=$(cd "$(dirname "$0")" && pwd)
sa() { awk -F'\t' 'NF >= 15 {print "p" $1 "_m" $2 "\tsim=" $14 " shadow=" $15}' "$RT/${K}_s$S/edge/sweep/sweep.tsv" \
         "$RT/${K}_s$S/edge/fliprun/sweep.tsv" 2>/dev/null | "$D/../eventgraph/simagg.sh"; }
W=$RT/${K}_s$S; mkdir -p "$W"
ph() { echo "$1 $(( $(date +%s) - T0 ))" >> "$W/phases.txt"; T0=$(date +%s); }
: > "$W/phases.txt"; T0=$(date +%s)
"$D/build38.sh" "$FR/$K" "$K" "$W" "$S" > "$W/build.log" 2>&1 \
  || { echo "status=BUILD-FAILED kernel=$K seed=$S $(tail -1 "$W/build.log")" | tee "$W/result.txt"; exit 0; }
ph build
"$D/gls38.sh" "$W" "$W/gls" > "$W/gls.log" 2>&1 \
  || { st=GLS-FAILED; tail -1 "$W/gls.log" | grep -q '^GENSIM-' && st=GENSIM-REFUSED
       echo "status=$st kernel=$K seed=$S $(tail -1 "$W/gls.log") $(sa)" | tee "$W/result.txt"; exit 0; }
ph gls_build
"$D/edge38.sh" "$W" "$W/edge" > "$W/edge.log" 2>&1
rc=$?
ph edge_search
row=$(tail -1 "$W/edge/edge.txt" 2>/dev/null)
if [ $rc != 0 ] || [ -z "$row" ]; then
  st=NO-EDGE; tail -1 "$W/edge.log" | grep -q '^GENSIM-' && st=GENSIM-REFUSED
  echo "status=$st kernel=$K seed=$S $(tail -1 "$W/edge.log") $(sa)" | tee "$W/result.txt"; exit 0
fi
st=OK; case "$row" in *negctl_PASS*|*flip_BAD*) st=CONTROL-FAILED;; esac
read -r _ _ pn sn sm ma mb E FF r n NM neg flip runs wall cs <<< "$row"
echo "status=$st kernel=$K seed=$S nextpnr_ps=$pn sta_meas_ps=$ma sta_gls_ps=$mb edge_ps=$E first_fail_ps=$FF ratio=$r calls=$n cycles=$cs $neg $flip runs=$runs sim_wall_s=$wall nextpnr=$(head -1 "$W/toolchain.txt" | cut -d' ' -f2) $(sa)" | tee "$W/result.txt"
