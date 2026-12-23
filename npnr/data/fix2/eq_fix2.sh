#!/usr/bin/env bash
# eq_fix2.sh OUT [JOB...] -- fix2's equality check: fa4b9d09's rulec drivers (runs/fix2/base_src, M5b) against
# npnr-fix2's, hooks on (the Makefile, runs/fix2/npnr) and hooks off (runs/fix2/nohooks_src: what nextpnr's flow /
# compat builds compile of the library), on M5b's kept inputs (runs/m5b/in), byte for byte.
#   size:NAME   rulec_size in check 1's compat semantics (cmp_m5b.sh compat: --py-round, CPython orders, CHECK
#               every 8th) per band on corner SDFs made once (rulec_round --corner, m36, as the specs' CA_CELL_BAND),
#               then --merge; every file but timing.txt compared
#   round:NAME  rulec_round_compat (the harness round) and rulec_round (the flow round), the spec's environment (SZ_R
#               runs/m5b/resR1, as negctl_m5b.sh; races off), in one fixed round dir; every file compared
set -u
D=$HOME/dev2/proj/afpga-npnr; F=$D/runs/fix2; O=$1; shift; mkdir -p "$O"
. ~/.venvs/afpga/bin/activate
declare -A BIN=([base]=$F/base_src/xilinx/rulec [fix2]=$F/npnr/xilinx/rulec [nohooks]=$F/nohooks_src/xilinx/rulec)
src() { # NAME -> xray json sizes arcs spec
  case $1 in
    tm_r1|tm_r4) P=$D/runs/m5b/in/$1/seed1/pnr; A=$D/runs/m5b/in/$1/arcs.tsv; S=$D/runs/m5b/resR1/research/data/suite/board/tree/test_memory_10_s2.spec; RN=${1#tm_r} ;;
    tm_r1_dead|tm_r3_sneg) P=$D/runs/m5b/in/$1/pnr; A=; S=; RN= ;;
    rv_t*) P=$D/runs/m5b/in/$1/pnr; A=$D/runs/m5/cl_fk/lane/sizer/bq_countloop_1/r4/arcs.tsv; S=$D/repo/npnr/data/cyc/specs/countloop_s1.spec; RN=4 ;;
  esac
}
cmpdirs() { # A B label
  local d; d=$(diff -rq "$1" "$2" 2>&1 | grep -v -E '/(timing\.txt|stdout_[0-9.]+\.err|err\.txt|out\.txt|time\.txt)( |$)')
  if [ -z "$d" ]; then echo "SAME $3 ($(find "$1" -type f | wc -l) files)"; else echo "DIFF $3"; echo "$d" | head -20; fi
}
for job in "$@"; do
  kind=${job%%:*}; n=${job#*:}; src "$n"; W=$O/$kind/$n; rm -rf "$W"; mkdir -p "$W"
  if [ "$kind" = size ]; then
    for b in 0.20 0.31; do nice -n 10 "${BIN[base]}/rulec_round" --corner "$P/soak_xray.sdf" "$P/soak_routed.json" $b "$W/corner_$b.sdf" --m36 > /dev/null 2>&1 || echo "corner $n $b FAILED"; done
    for v in base fix2 nohooks; do
      mkdir -p "$W/$v"
      for b in 0.20 0.31; do
        ( cd "$W/$v" && /usr/bin/time -f "%e s" -o time_$b.txt nice -n 10 "${BIN[$v]}/rulec_size" --sdf "$W/corner_$b.sdf" \
          --json "$P/soak_routed.json" --sizes "$P/sizes.vh" --band $b --out rule_$b --route seed1 --guard-lo 0.90 --guard-hi 1.10 \
          --mode check --check-every 8 --threads 1 --py-round --line-order cpython --set-order cpython > stdout_$b.err 2>&1 ) \
          || echo "$n $v $b rulec_size FAILED: $(tail -1 "$W/$v/stdout_$b.err")"
      done
      ( cd "$W/$v" && "${BIN[$v]}/rulec_size" --merge rule rule_0.20 rule_0.31 > /dev/null 2>&1 ) || echo "$n $v merge FAILED"
    done
    echo "size $n: base $(cat $W/base/time_*.txt | awk '{s+=$1} END {print s}') s; verdicts $(head -1 $W/base/rule_0.20/verdict.tsv 2>/dev/null | cut -c1-60) | $(head -1 $W/base/rule_0.31/verdict.tsv 2>/dev/null | cut -c1-60)"
    cmpdirs "$W/base" "$W/fix2" "size $n base vs fix2 (hooks on)"
    cmpdirs "$W/base" "$W/nohooks" "size $n base vs fix2 (hooks off)"
  else
    get() { sed -n "s/^$1=//p" "$S" | head -1; }
    for drv in rulec_round_compat rulec_round; do
      for v in base fix2 nohooks; do
        R=$W/run; rm -rf "$R"; mkdir -p "$R/r$RN"
        cp "$P/soak_routed.json" "$R/r$RN/routed.json"; cp "$A" "$R/r$RN/arcs.tsv"
        ( for kv in $(get ENV); do export "$kv"; done
          export SZ_R=$D/runs/m5b/resR1 SZ_START=$D/runs/m5b/resR1/$(get SIZES)
          unset AUTO_RACE_Z AUTO_RACE_KAPPA
          cd "$R" && /usr/bin/time -f "%e s" -o time.txt nice -n 10 "${BIN[$v]}/$drv" --dir "$R/r$RN" --round $RN \
            --json "$R/r$RN/routed.json" --xray "$P/soak_xray.sdf" --threads 1 > out.txt 2> err.txt )
        echo "round $n $drv $v: rc $? status $(cat "$R/r$RN/status.txt" 2>/dev/null) ($(cat "$R/time.txt"))"
        mv "$R" "$W/${drv}_$v"
      done
      cmpdirs "$W/${drv}_base" "$W/${drv}_fix2" "round $n $drv base vs fix2 (hooks on)"
      cmpdirs "$W/${drv}_base" "$W/${drv}_nohooks" "round $n $drv base vs fix2 (hooks off)"
    done
  fi
done
