#!/usr/bin/env bash
# sweep_dack2.sh (sweep_dack.sh with a list file and a wait): in-process lanes (no Python reference) on the other divack4 kernels: 0 rounds fell back?  Each lane:
# rounds, statuses, inproc_failed count, ACKCUT decisions per round and corner; then pruned (prune_lane.sh).
# Lines: NAME SPEC TCDIR (the list below, or the file $1; WAIT=<file>:<text> waits for that text first).
# Output: runs/dack/sweep.txt.
D=$HOME/dev2/proj/afpga-npnr; cd "$D" || exit 1
R=runs/dack/res; X=$R/research/data
OUT=runs/dack/sweep.txt
if [ -n "${WAIT:-}" ]; then until grep -q "${WAIT#*:}" "${WAIT%%:*}" 2>/dev/null; do sleep 20; done; fi
LISTF=${1:-}
while read -r n spec tc; do
  [ -z "$n" ] && continue
  scratch/dack/lane_dack.sh "$spec" "$n" "$tc" "$R" NEXTPNR_SIZER_INPROC=1 > "runs/dack/$n.out" 2>&1
  K=$(sed -n 's/^K=//p' "$spec" | head -1); S=$(sed -n 's/^SEED=//p' "$spec" | head -1)
  Z=runs/dack/$n/lane/sizer/bq_${K}_$S
  { echo "== $n ($K s$S, $(basename "$(readlink -f "$tc")") $(sha256sum < "$tc/openxc7/bin/nextpnr-xilinx" | cut -c1-8)): $(grep 'lane rc' runs/dack/$n/info.txt | sed "s|$HOME|~|g" | cut -c1-90)"
    grep -E "^final|^round" "runs/dack/$n/info.txt" | sed 's/seconds [0-9.]* //'
    echo "rounds fell back (inproc_failed.txt): $(ls $Z/r*/inproc_failed.txt 2>/dev/null | wc -l); in-process (inproc.txt): $(ls $Z/r*/inproc.txt 2>/dev/null | wc -l)"
    for f in $Z/r*/inproc_failed.txt; do [ -f "$f" ] && echo "  $(basename $(dirname $f)): $(head -c 200 $f)"; done
    for r in $Z/r*/; do for c in slow fast; do
      echo "  $(basename $r) $c: status $(cat $r/status.txt 2>/dev/null); ACKCUT $(grep -h '^ACKCUT' $r/ca_$c.txt 2>/dev/null | sort -u | awk '{print $2}' | sort | uniq -c | tr -s ' \n' ' ')"
      grep -h '^ACKCUT' $r/ca_$c.txt 2>/dev/null | sort -u | sed -E 's/(AT|at) ([^:]+):.*/at \2/' | sort -u | sed 's/^/      /'
    done; done
    grep -h "stage total" $Z/r*/inproc.txt 2>/dev/null | awk '{print $3}' | tr '\n' ' ' | sed 's/^/  stage total s: /'; echo
  } | sed "s|$HOME|~|g" >> "$OUT"
  repo/npnr/tools/prune_lane.sh "runs/dack/$n" >> "$OUT" 2>&1
done < <(if [ -n "$LISTF" ]; then cat "$LISTF"; else cat <<LIST
ds_c $X/suite/board/v20/digitsum_s1.spec tc/dackc
dm_c $X/suite/board/v20/divmods_s1.spec tc/dackc
il_c $X/validation/specs/x2/if_loop_3_s1.spec tc/dackc
pr_f $X/validation/specs/x2/prime_s1.spec tc/dack
LIST
fi)
echo "sweep done $(date -u +%H:%M)" >> "$OUT"
