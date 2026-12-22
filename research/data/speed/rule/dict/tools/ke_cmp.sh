#!/bin/bash
# (rule_dict copy: CA_JOBS=${KE_JOBS:-2}; outputs do not depend on it)
# ke_cmp.sh BASETREE NEWTREE ROUNDDIR K OUT -- rv3_task.sh's knife-edge comparison on one sizer round's rule inputs:
# research/tools/ouredge/ke_rule.sh (the measured band, every guard off, trim mode; KE_D=K_bench_gen CA_JOBS=2, as
# rv3_task.sh runs it) of BASETREE then NEWTREE on ROUNDDIR's routed.json (as the HW dir's K_bench_gen_routed.json),
# xray.sdf and sizes.vh; every file under rule/ and ca.txt plus ke_rule's stdout, trees / out dirs replaced by one
# token, the WALL line and skew's which-walk line dropped (rv3_task.sh's normalizer).
# Row (OUT/row.tsv): route ke cpu_base cpu_new wall_base wall_new
set -uo pipefail
BT=$(cd "$1" && pwd); NT=$(cd "$2" && pwd); RD=$(cd "$3" && pwd); K=$4; O=$5
mkdir -p "$O/hw"; O=$(cd "$O" && pwd)
ln -sf "$RD/routed.json" "$O/hw/${K}_bench_gen_routed.json"
for tr in base new; do
  T=$BT; [ $tr = new ] && T=$NT
  KE_D=${K}_bench_gen CA_JOBS=${KE_JOBS:-2} /usr/bin/time -f "wall %e user %U sys %S maxrss_kb %M" -o "$O/ke_$tr.time" \
    "$T/research/tools/ouredge/ke_rule.sh" "$O/hw" "$RD/xray.sdf" "$RD/sizes.vh" "$O/ke_$tr" > "$O/ke_$tr.out" 2>&1 < /dev/null
done
norm() { sed -e "s|$O/ke_base|@OUT|g; s|$O/ke_new|@OUT|g; s|$NT|@TREE|g; s|$BT|@TREE|g" -e '/^WALL /d' -e '/^skew: walk() \(compiled\|in Python\)/d' "$1"; }
bad=""
fl=$( { (cd "$O/ke_base" && find rule ca.txt -type f 2>/dev/null); (cd "$O/ke_new" && find rule ca.txt -type f 2>/dev/null); } | sort -u)
[ -n "$fl" ] || bad="no-output"
for f in $fl; do [ -f "$O/ke_base/$f" ] && [ -f "$O/ke_new/$f" ] && cmp -s <(norm "$O/ke_base/$f") <(norm "$O/ke_new/$f") || bad="$bad,$f"; done
cmp -s <(norm "$O/ke_base.out") <(norm "$O/ke_new.out") || bad="$bad,stdout"
n=$(echo "$fl" | wc -w)
cpu() { awk '/wall/{print $4 + $6}' "$1"; }; wall() { awk '/wall/{print $2}' "$1"; }
printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$(basename "$(dirname "$RD")")/$(basename "$RD")" \
  "$([ -z "$bad" ] && echo "SAME($n files+stdout)" || echo "DIFFERENT:${bad#,}")" \
  "$(cpu "$O/ke_base.time")" "$(cpu "$O/ke_new.time")" "$(wall "$O/ke_base.time")" "$(wall "$O/ke_new.time")" "$(cat "$O/ke_new.out")" | tee "$O/row.tsv"
