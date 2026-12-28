#!/bin/bash
#CLUSTER array=1-23 cores=2 mem=32G time=720
# rcache_fill_u8 (DRAFT by helper rcache 2026-12-22, NOT FILED; file only after the routed-file cache has landed at HEAD): fill the
# routed-file cache ($SHARED/rcache, research/tools/rcache/README.md; owner 2026-12-22 22:05 UTC "for the headline and
# validation routes, a one-off fill request is fine") for the u8 routes of research/data/rcache/fill_routes.tsv
# (fillroutes.py: every distinct spec of research/data/speed/gen/suite/routes.tsv). Task i = the i-th u8 line. Each task:
# toolchain.sh on npnr_a18 (8eb763d9512916cd), the key checked against the list's, then research/tools/suite/
# board_rebuild.sh SPEC (BQ_FASM_REPORT=1, as gensuite): a miss builds the route, checks it (the spec's SDF md5, the
# trims, the trimmed-fasm md5 where the spec names one) and fills the entry; an entry that already exists is loaded and
# checked the same way (a hit costs minutes, not the route). result.txt: status=FILLED|HIT|REFILLED|FAILED kernel seed
# spec key rcache=<board_rebuild's rcache line> cpu_s wall_s; check.txt: rcache.py check of the entry after the task.
# time: 720 min, the farm's limit (3x the largest rebuild, countloop s2 u8 in gensuite_c task 2: 21957 s = 366 min, would be 1098); 32G: x8 rebuilds (memory note: rebuilds 16G, x8 32G); history sum 229583 CPU s (64 core-h)
set -uo pipefail
CLS=u8; NAME=rcache_fill_u8
IFS=$'\t' read -r N C SPEC KEY HW HC < <(grep -v '^#' research/data/rcache/fill_routes.tsv | awk -F'\t' -v c="$CLS" '$2 == c' | sed -n "${TASK}p")
[ -n "${SPEC:-}" ] || { echo "status=FAILED reason=no-route-$TASK-of-class-$CLS" > "$OUT/result.txt"; exit 0; }
K=$(sed -n 's/^K=//p' "$SPEC" | head -1); S=$(sed -n 's/^SEED=//p' "$SPEC" | head -1)
export BQ_FASM_REPORT=1 TC=$SHARED/research_tc/npnr_a18
unset NEXTPNR_ASYNC_GRAPH
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=FAILED reason=toolchain.sh spec=$SPEC" > "$OUT/result.txt"; exit 0; }
K2=$(python3 research/tools/rcache/rcache.py key-ours "$SPEC" 2>&1)
[ "$K2" = "$KEY" ] || { echo "status=FAILED reason=key-$K2-is-not-the-list's-$KEY spec=$SPEC" > "$OUT/result.txt"; exit 0; }
echo "$NAME task $TASK: $K s$S $SPEC key $KEY (history: rebuild wall $HW s, cpu $HC s; nextpnr $(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
TIMEFORMAT='%R %U %S'
{ time env BQ_RUNS="$RUNS/bq" BQ_LANE=fill research/tools/suite/board_rebuild.sh "$SPEC" > "$OUT/rebuild.txt" 2>&1 < /dev/null ; } 2> "$OUT/time.txt"
read -r w u s < <(tail -1 "$OUT/time.txt")
L=$(grep '^board_rebuild: rcache ' "$OUT/rebuild.txt" | tail -1 | sed 's/^board_rebuild: rcache //')
python3 research/tools/rcache/rcache.py check "$KEY" > "$OUT/check.txt" 2>&1; ck=$?
if grep -q "^board_rebuild: $K seed $S OK" "$OUT/rebuild.txt" && [ $ck = 0 ]; then
  case "$L" in hit*) ST=HIT;; *REFUSED*) ST=REFILLED;; *filled*) ST=FILLED;; *) ST=FAILED;; esac
else ST=FAILED; fi
echo "status=$ST kernel=$K seed=$S spec=$SPEC key=$KEY cpu_s=$(python3 -c "print(round($u+$s,1))") wall_s=$w rcache=\"$L\" last=\"$(tail -1 "$OUT/rebuild.txt" | cut -c1-160)\"" > "$OUT/result.txt"
cat "$OUT/result.txt" >> "$OUT/task.txt"
exit 0
