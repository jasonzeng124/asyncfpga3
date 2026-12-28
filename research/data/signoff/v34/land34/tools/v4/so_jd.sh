#!/usr/bin/env bash
# so_jd.sh TREE ROUTED_JSON XRAY_SDF OUT -- TREE's signoff_audit.py at SLOW and FAST on one route, in auto_size.sh rule()'s
# environment (as B_v34's signoff_verdict.sh runs it; the flow's CA_BENCHCAP=1 from env.sh), then TREE's
# signoff_joindip.py on the two corners. Prints the joindip summary line(s) and the wall / CPU per step.
set -uo pipefail
. /tmp/bot/tmp/l34/tools/so_env.sh
R=$1 RJ=$2 XS=$3 O=$4
mkdir -p "$O/route/pnr"; O=$(cd "$O" && pwd); ln -sfn "$RJ" "$O/route/pnr/soak_routed.json"; : > "$O/time.txt"
for c in slow fast; do
  BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 \
  BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
    taskset -c 19-21 /usr/bin/time -o "$O/$c.time" -f "%e %U %S" python3 "$R/research/tools/signoff_audit.py" "$O/route" --out "$O/$c" \
      --corners "$c" --xray "$XS" --jobs 1 --prjxray "$TC/openxc7-src/prjxray" > "$O/$c.log" 2>&1
  echo $? > "$O/$c.rc"
  read -r w u s < <(tail -1 "$O/$c.time"); echo "$c rc $(cat "$O/$c.rc") wall $w s cpu $(python3 -c "print(round($u + $s, 1))") s" >> "$O/time.txt"
done
rm -rf "$O/jd"; mkdir -p "$O/jd"
for c in slow fast; do ln -s "$O/$c/$c" "$O/jd/$c"; ln -s "$O/$c/$c.tsv" "$O/jd/$c.tsv"; done
taskset -c 19-21 python3 "$R/research/tools/signoff_joindip.py" "$O/jd" --out "$O/joindip.tsv" > "$O/joindip.log" 2>&1; echo "joindip rc $?" >> "$O/time.txt"
cat "$O/joindip.log" | cut -c1-400; cat "$O/time.txt"
