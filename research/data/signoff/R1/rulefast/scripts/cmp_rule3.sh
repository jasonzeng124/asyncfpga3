#!/bin/bash
# cmp_rule3.sh SPEC HW RD OUT [MODES] (R1 pass: cmp_rule.sh + CA_DEBUG_FOREIGN=W/dbg/foreign.txt per arm, compared too)
# cmp_rule.sh SPEC HW RD OUT [MODES] -- HEAD's rule (OT) vs HEAD + the re-cut (NT), byte for byte, on one built route,
# each mode's two arms run side by side (taskset -c 16-18, the same load), CPU from /usr/bin/time (user + sys of the
# arm's whole process tree).  MODES (default SJK):
#   S  the flow's sizing rule: TREE's auto_size.sh rule() unmodified (corner_audit CA_SIZERULE=1 at 0.20 / 0.31 with
#      the spec's ENV, sizing included, + merge_rules.py)  [bin/size_rule.sh]
#   J  the static judge: TREE's research/tools/static/rejudge_rule.sh (ceret gate, rule() with --no-size and the gates,
#      merge, race_check under the spec's AUTO_RACE_Z; verdict_*.tsv, gating.tsv, report_*, negative_*)
#   K  the knife-edge rule: TREE's research/tools/ouredge/ke_rule.sh (measured band, every guard off, trim mode) on the
#      trimmed route and the effective sizes (S's sizes_in.vh)
# Compared: EVERY regular file each arm leaves (its out dir, its RUNS tree: corner_audit's rule_<band>/ dirs, the auto
# dir's logs; and its stdout), after replacing the arm's dirs and the tree roots by one token, ISO stamps by @TS, and
# dropping corner_audit's WALL line and skew's "walk() compiled / in Python" line (as ruleval.sh does).  Not compared:
# time.txt, J's code.txt / log.txt (the code ids and wall clock: different by design), result.txt's rule_code= /
# code_head= / code_dirty= / wall_s= tokens.  Row: OUT/row.tsv  mode result cpu_old cpu_new wall_old wall_new rss_old rss_new
set -uo pipefail
SPEC=$(readlink -f "$1"); HW=$(readlink -f "$2"); RD=$(readlink -f "$3"); O=$4; MODES=${5:-SJK}
OT=${OT:-/tmp/bot/tmp/wt_rulefast}; NT=${NT:-/tmp/bot/tmp/rf/new}; B=/tmp/bot/tmp/rf/bin
mkdir -p "$O"; O=$(cd "$O" && pwd)
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/rf/t COLUMNS=1000
K=$(sed -n 's/^K=//p' "$SPEC" | head -1); D=${K}_bench_gen
echo "cmp_rule $(date -u +%FT%TZ) spec $SPEC hw $HW rd $RD OT $OT ($(git -C "$OT" rev-parse --short=10 HEAD), $(git -C "$OT" diff --stat | tail -1)) NT $NT ($(git -C "$NT" rev-parse --short=10 HEAD), $(git -C "$NT" diff --stat | tail -1)) nextpnr-of-route $(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16) sdf $(md5sum < "$HW/$D.sdf" | cut -c1-8) xray $(md5sum < "$RD/xray.sdf" | cut -c1-8)" >> "$O/task.txt"
arm() {   # arm MODE ARM TREE
  local m=$1 a=$2 T=$3 W=$O/$1/$2
  rm -rf "$W"; mkdir -p "$W/runs" "$W/dbg"
  export CA_DEBUG_FOREIGN=$W/dbg/foreign.txt     # diagnosis-only file (corner_audit.py); appended by forked workers
  case $m in
    S) RUNS=$W/runs /usr/bin/time -f "%e %U %S %M" -o "$W/time.txt" taskset -c 16-18 "$B/size_rule.sh" "$T" "$HW" "$RD" "$SPEC" "$W/out" > "$W/stdout.txt" 2>&1 < /dev/null;;
    J) RUNS=$W/runs /usr/bin/time -f "%e %U %S %M" -o "$W/time.txt" taskset -c 16-18 "$T/research/tools/static/rejudge_rule.sh" "$HW" "$RD" "$SPEC" "$W/out" > "$W/stdout.txt" 2>&1 < /dev/null;;
    K) KE_D=$D CA_JOBS=2 /usr/bin/time -f "%e %U %S %M" -o "$W/time.txt" taskset -c 16-18 "$T/research/tools/ouredge/ke_rule.sh" "$HW" "$RD/xray.sdf" "$O/S/old/out/sizes_in.vh" "$W/out" > "$W/stdout.txt" 2>&1 < /dev/null;;
  esac
}
norm() {   # norm MODE FILE
  sed -E -e "s|$O/$1/old|@W|g; s|$O/$1/new|@W|g; s|$OT|@TREE|g; s|$NT|@TREE|g" -e 's/[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}Z/@TS/g' \
    -e 's/ (rule_code|code_head|code_dirty|wall_s)=[^ ]*//g' -e '/^WALL /d' -e '/^skew: walk\(\) (compiled|in Python)/d' "$2" |
  { case $2 in */xray.log) sed -E 's/ in [0-9]+ s$/ in @ s/; s/nets, [0-9]+ s$/nets, @ s/';; *) cat;; esac; }   # recmp.sh's xray_delay wall clock
}
for m in $(echo "$MODES" | grep -o .); do
  [ "$m" = K ] && [ ! -s "$O/S/old/out/sizes_in.vh" ] && { printf 'K\tNO-INPUT(no S sizes)\n' >> "$O/row.tsv"; continue; }
  arm "$m" old "$OT" & arm "$m" new "$NT" & wait
  bad=""; n=0
  fl=$( { (cd "$O/$m/old" && find . -type f); (cd "$O/$m/new" && find . -type f); } | grep -v -E '^\./time\.txt$|^\./out/(code|log)\.txt$' | sort -u)
  for f in $fl; do
    n=$((n + 1))
    if [ -f "$O/$m/old/$f" ] && [ -f "$O/$m/new/$f" ] && cmp -s <(norm "$m" "$O/$m/old/$f") <(norm "$m" "$O/$m/new/$f"); then :
    elif [ "$f" = ./dbg/foreign.txt ] && [ -f "$O/$m/old/$f" ] && [ -f "$O/$m/new/$f" ] && cmp -s <(norm "$m" "$O/$m/old/$f" | sort) <(norm "$m" "$O/$m/new/$f" | sort); then
      echo "$m dbg/foreign.txt: line ORDER differs, the same lines (sorted) -- concurrent appends of forked workers" >> "$O/dbg_order.txt"
    else bad="$bad,${f#./}"; fi
  done
  [ "$n" -gt 3 ] || bad="$bad,too-few-files($n)"
  grep -l -E 'Traceback|MemoryError|Killed' $(find "$O/$m/old" "$O/$m/new" -type f -name '*.txt') > "$O/$m/crash.txt" 2>/dev/null
  for a_ in old new; do F_=$O/$m/$a_/dbg/foreign.txt
    { echo "lines $(cat "$F_" 2>/dev/null | wc -l) ackcut $(grep -c '^ACKCUT' "$F_" 2>/dev/null) cut-lines $(grep -c -E '^ACKCUT.*: cut [0-9]+ arc' "$F_" 2>/dev/null)"
      grep -E '^ACKCUT' "$F_" 2>/dev/null | sed -E 's/ at [^ ]+: /: /' | sort | uniq -c | sort -rn | head -30; } > "$O/$m/ackcut_$a_.txt"; done
  res=SAME; [ -n "$bad" ] && res="DIFFERENT:${bad#,}"; [ -s "$O/$m/crash.txt" ] && res="$res,CRASH($(wc -l < "$O/$m/crash.txt"))"
  read -r eo uo so mo < "$O/$m/old/time.txt"; read -r en un sn mn < "$O/$m/new/time.txt"
  printf '%s\t%s\t%.1f\t%.1f\t%s\t%s\t%s\t%s\tfiles=%s\n' "$m" "$res" "$(echo "$uo + $so" | bc)" "$(echo "$un + $sn" | bc)" "$eo" "$en" "$mo" "$mn" "$n" >> "$O/row.tsv"
done
grep -h -o 'walk() [a-z]*' "$O"/*/new/stdout.txt "$O"/*/new/runs/auto/*/ca_*.txt 2>/dev/null | sort | uniq -c > "$O/walk_new.txt"
exit 0
