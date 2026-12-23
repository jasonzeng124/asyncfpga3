#!/usr/bin/env bash
# check1_m7b.sh STEP -- M7b check 1: the compat semantics give M5b's outputs byte for byte, on the M5b check-1 inputs
# that still exist (runs/m5b/in: rv_t0..t3 = countloop s1 r4 and the review's three faults, tm_r1, tm_r1_dead, tm_r4).
#   corner  the corner SDFs of each input, both bands (rulec_round --corner, CA_CELL_BAND=m36 as the references), into
#           runs/m7b/c1/in/ID/rule_B/soak.sdf; md5 vs scratch/m5b/bulk_deleted.md5 (the SDFs M5b's runs read)
#   m7b     M7b's rulec_size, compat (cmp_m5b.sh's: --py-round, CPython orders, CHECK every 8th sensitivity run and
#           every verify run also FULL, 1 thread) -> runs/m7b/c1/m7b/ID
#   m5b     M5b's rulec_size (fa4b9d09) the same -> runs/m7b/c1/m5b/ID (the inputs rcRV does not cover)
#   cmp     byte comparison of every output file (timing.txt aside; the --route dir named in the sizes.vh / report.txt
#           headers replaced by "<ROUTE>") with M5b's (rcRV or c1/m5b), and rulec_cmp.py /
#           cmp4.py / verdict.tsv against research's reference rows where they survive (refRV, refR1, refR1x)
set -u
D=$HOME/dev2/proj/afpga-npnr; C1=$D/runs/m7b/c1; S4=$D/scratch/rulec4
M7=$D/runs/m7b/npnr/xilinx/rulec; M5=$D/runs/m5/npnr/xilinx/rulec
. ~/.venvs/afpga/bin/activate
declare -A X J SZ REFD M5D
for t in rv_t0 rv_t1 rv_t2 rv_t3; do
  X[$t]=$D/runs/m5b/in/$t/pnr/soak_xray.sdf; J[$t]=$D/runs/m5b/in/$t/pnr/soak_routed.json; SZ[$t]=$D/runs/m5b/in/$t/pnr/sizes.vh
  REFD[$t]=$D/runs/m5b/refRV/$t; M5D[$t]=$D/runs/m5b/rcRV/$t
done
X[tm_r1_dead]=$D/runs/m5b/in/tm_r1_dead/pnr/soak_xray.sdf; J[tm_r1_dead]=$D/runs/m5b/in/tm_r1_dead/pnr/soak_routed.json
SZ[tm_r1_dead]=$D/runs/m5b/in/tm_r1_dead/pnr/sizes.vh; REFD[tm_r1_dead]=$D/runs/m5b/refR1x/tm_r1_dead; M5D[tm_r1_dead]=$C1/m5b/tm_r1_dead
for t in tm_r1 tm_r4; do
  X[$t]=$D/runs/m5b/in/$t/seed1/pnr/soak_xray.sdf; J[$t]=$D/runs/m5b/in/$t/seed1/pnr/soak_routed.json
  SZ[$t]=$D/runs/m5b/in/$t/seed1/pnr/sizes.vh; M5D[$t]=$C1/m5b/$t
done
REFD[tm_r1]=$D/runs/m5b/refR1/tm_r1; REFD[tm_r4]=
IDS=${IDS:-"tm_r1 tm_r4 tm_r1_dead rv_t0 rv_t1 rv_t2 rv_t3"}
A=(--mode check --check-every 8 --threads 1 --py-round --line-order cpython --set-order cpython)
run() { # BIN OUT ID
  local B=$1 O=$2 id=$3; rm -rf "$O"; mkdir -p "$O"
  for b in 0.20 0.31; do
    /usr/bin/time -f "wall %e user %U sys %S maxrss_kb %M" -o "$O/time_$b.txt" \
      nice -n 10 "$B" --sdf "$C1/in/$id/rule_$b/soak.sdf" --json "${J[$id]}" --sizes "${SZ[$id]}" \
      --band $b --out "$O/rule_$b" --route "$O/seed1" --guard-lo 0.90 --guard-hi 1.10 "${A[@]}" > "$O/stdout_$b.err" 2>&1 \
      || echo "$id $b rulec_size FAILED: $(tail -1 "$O/stdout_$b.err")"
  done
  mkdir -p "$O/rule"; "$B" --merge "$O/rule" "$O/rule_0.20" "$O/rule_0.31" > /dev/null 2>&1
  echo "$id $(basename "$(dirname "$O")"): wall $(cat "$O"/time_*.txt | awk '{s+=$2} END {print s}') s"
}
case ${1:-} in
  corner)
    for id in $IDS; do
      for b in 0.20 0.31; do
        mkdir -p "$C1/in/$id/rule_$b"
        nice -n 10 "$M7/rulec_round" --corner "${X[$id]}" "${J[$id]}" $b "$C1/in/$id/rule_$b/soak.sdf" --m36 > /dev/null
        m=$(md5sum < "$C1/in/$id/rule_$b/soak.sdf" | cut -c1-32)
        want=$(grep -E "  (refRV|refR1x|ref)/$id/rule_$b/soak.sdf$" "$D/scratch/m5b/bulk_deleted.md5" | head -1 | cut -c1-32)
        [ -z "$want" ] && [ -f "$D/runs/m5b/ref/$id/rule_$b/soak.sdf" ] && want=$(md5sum < "$D/runs/m5b/ref/$id/rule_$b/soak.sdf" | cut -c1-32)
        echo "$id $b corner $m  M5b's input: ${want:-none recorded} $( [ -z "$want" ] && echo '' || { [ "$m" = "$want" ] && echo SAME || echo DIFF; })"
      done
    done ;;
  m7b) for id in $IDS; do run "$M7/rulec_size" "$C1/m7b/$id" $id; done ;;
  m5b) for id in $IDS; do case $id in rv_t*) continue;; esac; run "$M5/rulec_size" "$C1/m5b/$id" $id; done ;;
  cmp)
    for id in $IDS; do
      O=$C1/m7b/$id; P=${M5D[$id]}; n=0; d=0; dl=""
      for f in $(cd "$P" && find rule rule_0.20 rule_0.31 -type f ! -name timing.txt | sort); do
        n=$((n+1)); cmp -s <(sed "s|$P/seed1|<ROUTE>|g" "$P/$f") <(sed "s|$O/seed1|<ROUTE>|g" "$O/$f") || { d=$((d+1)); dl="$dl $f"; }
      done
      for f in $(cd "$O" && find rule rule_0.20 rule_0.31 -type f ! -name timing.txt | sort); do [ -f "$P/$f" ] || { d=$((d+1)); dl="$dl +$f"; }; done
      chk=$(cat "$O"/stdout_*.err | grep -c "CHECK: the incremental")
      ran=$(grep -ho "runs checked against full [0-9]*" "$O"/stdout_*.err | awk '{s+=$5} END {print s}')
      echo "$id vs M5b ($(basename "$(dirname "$P")")/$id): $n files, $d differ${dl:+:$dl}; CHECK: $ran runs compared with FULL, $chk differ"
      R=${REFD[$id]}
      if [ -n "$R" ]; then
        { python3 "$S4/rulec_cmp.py" "$R" "$O" --exact -v; python3 "$S4/cmp4.py" "$R" "$O"
          for b in 0.20 0.31; do cmp -s "$R/rule_$b/verdict.tsv" "$O/rule_$b/verdict.tsv" && echo "VERDICT $b SAME" || echo "VERDICT $b DIFF"; done
        } > "$O/cmp_ref.txt" 2>&1
        echo "   vs research ($(basename "$(dirname "$R")")): $(grep -m1 -oE "OUTCOME=([^ ]+|[^ ]+ [^ ]+\)) EXACT=[^ ]+" "$O/cmp_ref.txt") | $(grep -E 'VERIFY=' "$O/cmp_ref.txt" | tr '\n' ' ' | cut -c1-90) | $(grep -c 'VERDICT .* SAME' "$O/cmp_ref.txt")/2 verdict SAME"
      fi
    done ;;
  *) echo "check1_m7b.sh corner|m7b|m5b|cmp"; exit 2 ;;
esac
