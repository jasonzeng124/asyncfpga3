#!/usr/bin/env bash
# eq_fix2.sh OUT [JOB...] -- fix2's equality check: fa4b9d09's rulec drivers (runs/fix2/base_src, M5b) against
# npnr-fix2's, hooks on (the Makefile, runs/fix2/npnr) and hooks off (runs/fix2/nohooks_src: what nextpnr's flow /
# compat builds compile of the library), on M5b's kept inputs (runs/m5b/in), byte for byte.
#   size:NAME   rulec_size in check 1's compat semantics (cmp_m5b.sh compat: --py-round, CPython orders, CHECK
#               every 8th) per band on corner SDFs made once (rulec_round --corner, m36, as the specs' CA_CELL_BAND),
#               then --merge; every file but timing.txt compared
#   round:NAME  rulec_round_compat (the harness round) and rulec_round (the flow round), the spec's environment (SZ_R
#               runs/m5b/resR1, as negctl_m5b.sh; races off), in one fixed round dir; every file and link compared;
#               in ca_<band>.txt and inproc.txt (the round's timing lines) decimal numbers are masked, the rest exact
# EQ_COMPARE_ONLY=1: no runs, only the merges (if missing) and the comparisons of an earlier run's outputs
set -u
D=$HOME/dev2/proj/afpga-npnr; F=$D/runs/fix2; mkdir -p "$1"; O=$(readlink -f "$1"); shift   # O absolute: the drivers run in its subfolders
. ~/.venvs/afpga/bin/activate
declare -A BIN=([base]=$F/base_src/xilinx/rulec [fix2]=$F/npnr/xilinx/rulec [nohooks]=$F/nohooks_src/xilinx/rulec)
src() { # NAME -> xray json sizes arcs spec
  case $1 in
    tm_r1|tm_r4) P=$D/runs/m5b/in/$1/seed1/pnr; A=$D/runs/m5b/in/$1/arcs.tsv; S=$D/runs/m5b/resR1/research/data/suite/board/tree/test_memory_10_s2.spec; RN=${1#tm_r} ;;
    tm_r1_dead|tm_r3_sneg) P=$D/runs/m5b/in/$1/pnr; A=; S=; RN= ;;
    rv_t*) P=$D/runs/m5b/in/$1/pnr; A=$D/runs/m5/cl_fk/lane/sizer/bq_countloop_1/r4/arcs.tsv; S=$D/repo/npnr/data/cyc/specs/countloop_s1.spec; RN=4 ;;
  esac
}
cmpdirs() { # A B label: every file and link of A and B, byte for byte (timing files skipped; timing lines masked)
  local a=$1 b=$2 f bad="" masked=0 n=0
  local skip='^(timing\.txt|time(_[0-9.]+)?\.txt|stdout_[0-9.]+\.err|err\.txt|out\.txt)$'
  local la lb; la=$(cd "$a" && find . \( -type f -o -type l \) | sort); lb=$(cd "$b" && find . \( -type f -o -type l \) | sort)
  [ "$la" = "$lb" ] || bad="$bad [file lists differ: $(diff <(echo "$la") <(echo "$lb") | grep '^[<>]' | head -3 | tr '\n' ' ')]"
  while read -r f; do
    [ -n "$f" ] || continue; [[ $(basename "$f") =~ $skip ]] && continue; n=$((n+1))
    if [ -L "$a/$f" ]; then [ "$(readlink "$a/$f")" = "$(readlink "$b/$f")" ] || bad="$bad [link $f]"; continue; fi
    cmp -s "$a/$f" "$b/$f" && continue
    case $(basename "$f") in
      ca_*.txt|inproc.txt)
        if cmp -s <(sed -E 's/[0-9]+\.[0-9]+/N/g' "$a/$f") <(sed -E 's/[0-9]+\.[0-9]+/N/g' "$b/$f"); then
          masked=$((masked+1)); continue; fi ;;
    esac
    bad="$bad [$f]"
  done <<< "$la"
  [ "$n" -gt 0 ] || bad="$bad [no files compared]"
  if [ -z "$bad" ]; then echo "SAME $3 ($n files and links; $masked with timing lines only differing)"; else echo "DIFF $3:$bad"; fi
}
for job in "$@"; do
  kind=${job%%:*}; n=${job#*:}; src "$n"; W=$O/$kind/$n
  [ "${EQ_COMPARE_ONLY:-0}" = 1 ] || { rm -rf "$W"; mkdir -p "$W"; }
  if [ "$kind" = size ]; then
    [ "${EQ_COMPARE_ONLY:-0}" = 1 ] || for b in 0.20 0.31; do nice -n 10 "${BIN[base]}/rulec_round" --corner "$P/soak_xray.sdf" "$P/soak_routed.json" $b "$W/corner_$b.sdf" --m36 > /dev/null 2>&1 || echo "corner $n $b FAILED"; done
    for v in base fix2 nohooks; do
      mkdir -p "$W/$v"
      [ "${EQ_COMPARE_ONLY:-0}" = 1 ] || for b in 0.20 0.31; do
        ( cd "$W/$v" && /usr/bin/time -f "%e s" -o time_$b.txt nice -n 10 "${BIN[$v]}/rulec_size" --sdf "$W/corner_$b.sdf" \
          --json "$P/soak_routed.json" --sizes "$P/sizes.vh" --band $b --out rule_$b --route seed1 --guard-lo 0.90 --guard-hi 1.10 \
          --mode check --check-every 8 --threads 1 --py-round --line-order cpython --set-order cpython > stdout_$b.err 2>&1 ) \
          || echo "$n $v $b rulec_size FAILED: $(tail -1 "$W/$v/stdout_$b.err")"
      done
      [ -f "$W/$v/rule/lines.tsv" ] || ( cd "$W/$v" && mkdir -p rule && "${BIN[$v]}/rulec_size" --merge rule rule_0.20 rule_0.31 > /dev/null 2>&1 ) || echo "$n $v merge FAILED"
    done
    echo "size $n: base $(cat $W/base/time_*.txt | awk '{s+=$1} END {print s}') s; verdicts $(head -1 $W/base/rule_0.20/verdict.tsv 2>/dev/null | cut -c1-60) | $(head -1 $W/base/rule_0.31/verdict.tsv 2>/dev/null | cut -c1-60)"
    cmpdirs "$W/base" "$W/fix2" "size $n base vs fix2 (hooks on)"
    cmpdirs "$W/base" "$W/nohooks" "size $n base vs fix2 (hooks off)"
  else
    get() { sed -n "s/^$1=//p" "$S" | head -1; }
    for drv in rulec_round_compat rulec_round; do
      for v in base fix2 nohooks; do
        [ "${EQ_COMPARE_ONLY:-0}" = 1 ] && continue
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
