#!/bin/bash
# runbq.sh SPEC TAG [board_rebuild args] -- board_rebuild.sh from the dev worktree (TREE, default wt3; RCACHE_DIR, default $WD/cache_land), with CPU
# (user+sys incl. children), wall and the load average into $WD/runs/TAG/time.txt; the work dir /tmp/bot/tmp/rcache/bq_TAG.
set -u
SPEC=$1; TAG=$2; shift 2
WD=$SHARED/helpers/rcache; D=$WD/runs/$TAG; rm -rf "$D"; mkdir -p "$D"
export TMPDIR=/tmp/bot/tmp/rcache/tmp_$TAG; rm -rf "$TMPDIR"; mkdir -p "$TMPDIR"
export RCACHE_DIR=${RCACHE_DIR:-$WD/cache_land} TC=$SHARED/research_tc/npnr_a18 JOBS=${RJOBS:-2}
BQ=/tmp/bot/tmp/rcache/bq_$TAG; rm -rf "$BQ"; git -C /tmp/bot/repo worktree prune
cd "${TREE:-/tmp/bot/tmp/rcache/wt3}" || exit 1
L0=$(cut -d' ' -f1-3 /proc/loadavg); T0=$(date -u +%FT%TZ)
TIMEFORMAT='%R %U %S'
{ time env BQ_RUNS=$BQ BQ_LANE=rc_$TAG research/tools/suite/board_rebuild.sh "$@" "$SPEC" > "$D/rebuild.txt" 2>&1 < /dev/null ; } 2> "$D/time.raw"
rc=$?
L1=$(cut -d' ' -f1-3 /proc/loadavg)
read -r w u s < <(tail -1 "$D/time.raw")
echo "tag=$TAG spec=$SPEC args=$* start=$T0 end=$(date -u +%FT%TZ) wall_s=$w user_s=$u sys_s=$s cpu_s=$(python3 -c "print(round($u+$s,1))") load_start=\"$L0\" load_end=\"$L1\" rc=$rc" > "$D/time.txt"
cp "$BQ"/*.rcache.txt "$D/" 2>/dev/null
cat "$D/time.txt"; tail -3 "$D/rebuild.txt"
