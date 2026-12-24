#!/usr/bin/env bash
# m10 copy of scratch/m9/incr_m9.sh: runs/m9/ -> runs/m10/ (m10's binaries, outputs in runs/m10); otherwise unchanged.
# m9 copy of scratch/m8/incr_m8.sh: m9's rulec_size, outputs runs/m10/incr, compat reference runs/m10/c1/ID.
# incr_m8.sh -- m8 (incr_m7b.sh with m8's rulec_size, outputs in runs/m8/incr, compat reference = runs/m8/c1/ID): M7b check 1's INCR = FULL and threads 1 = 2: M7b's rulec_size on check 1's corner SDFs
# (runs/m7b/c1/in), both bands + merge, in the compat semantics (--py-round, CPython orders) and in the flow's
# (full precision, canonical orders), each output set compared byte for byte (timing.txt aside, the --route dir
# masked) with the reference run of its semantics: compat = check 1's CHECK-mode run (c1/m7b/ID), flow = INCR 1 thread.
#   tm_r1 tm_r4 tm_r1_dead: FULL 1 thread, INCR 1 thread, INCR 2 threads (both semantics)
#   rv_t0 (countloop r4): INCR 1 and 2 threads (both semantics); FULL is covered by CHECK's 58 runs compared with FULL
set -u
D=$HOME/dev2/proj/afpga-npnr; C1=$D/runs/m7b/c1; O=$D/runs/m10/incr; M7=$D/runs/m10/npnr/xilinx/rulec/rulec_size; C8=$D/runs/m10/c1
declare -A J SZ
for t in rv_t0; do J[$t]=$D/runs/m5b/in/$t/pnr/soak_routed.json; SZ[$t]=$D/runs/m5b/in/$t/pnr/sizes.vh; done
J[tm_r1_dead]=$D/runs/m5b/in/tm_r1_dead/pnr/soak_routed.json; SZ[tm_r1_dead]=$D/runs/m5b/in/tm_r1_dead/pnr/sizes.vh
for t in tm_r1 tm_r4; do J[$t]=$D/runs/m5b/in/$t/seed1/pnr/soak_routed.json; SZ[$t]=$D/runs/m5b/in/$t/seed1/pnr/sizes.vh; done
run() { # OUT ID ARGS...
  local o=$1 id=$2; shift 2; rm -rf "$o"; mkdir -p "$o"
  for b in 0.20 0.31; do
    /usr/bin/time -f "wall %e user %U sys %S" -o "$o/time_$b.txt" nice -n 10 taskset -c ${CPUS:-6,7} "$M7" --sdf "$C1/in/$id/rule_$b/soak.sdf" \
      --json "${J[$id]}" --sizes "${SZ[$id]}" --band $b --out "$o/rule_$b" --route "$o/seed1" --guard-lo 0.90 --guard-hi 1.10 \
      "$@" > "$o/stdout_$b.err" 2>&1 || echo "FAILED $o $b: $(tail -1 "$o/stdout_$b.err")"
  done
  mkdir -p "$o/rule"; "$M7" --merge "$o/rule" "$o/rule_0.20" "$o/rule_0.31" > /dev/null 2>&1
}
same() { # REF NEW
  local n=0 d=""
  for f in $(cd "$1" && find rule rule_0.20 rule_0.31 -type f ! -name timing.txt | sort); do
    n=$((n+1)); cmp -s <(sed "s|$1/seed1|<ROUTE>|g" "$1/$f") <(sed "s|$2/seed1|<ROUTE>|g" "$2/$f" 2>/dev/null) || d="$d $f"
  done
  echo "$(basename "$2") vs $(basename "$1"): $n files, differ:${d:- none}; wall $(cat "$2"/time_*.txt | awk '{s+=$2} END {print s}') s"
}
CO=(--py-round --line-order cpython --set-order cpython); FL=(--line-order canonical --set-order canonical)
for id in tm_r1 tm_r4 tm_r1_dead rv_t0; do
  echo "== $id"
  if [ $id != rv_t0 ]; then run $O/$id/co_full $id --mode full --threads 1 "${CO[@]}"; same $C8/$id $O/$id/co_full; fi
  run $O/$id/co_incr1 $id --mode incr --threads 1 "${CO[@]}"; same $C8/$id $O/$id/co_incr1
  run $O/$id/co_incr2 $id --mode incr --threads 2 "${CO[@]}"; same $C8/$id $O/$id/co_incr2
  run $O/$id/fl_incr1 $id --mode incr --threads 1 "${FL[@]}"
  if [ $id != rv_t0 ]; then run $O/$id/fl_full $id --mode full --threads 1 "${FL[@]}"; same $O/$id/fl_incr1 $O/$id/fl_full; fi
  run $O/$id/fl_incr2 $id --mode incr --threads 2 "${FL[@]}"; same $O/$id/fl_incr1 $O/$id/fl_incr2
done
