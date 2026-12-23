#!/usr/bin/env bash
# negctl_m5d.sh BIN OUT [FAULT...] -- M5d: negctl_m5b.sh with NOREV=1 passing --no-rev-check (the band test tree runs/m5d/pinband is not the pin's step, so the hash check refuses it). M5b check 2: the verdict's negative controls in the C++ round (rulec_round_test:
# the round of the flow, built with -DRULEC_TEST_HOOKS, RULEC_INJECT=FAULT) on a CLEAN route: test_memory_10 s2 round 3
# (runs/m5b/ref/tm_r3: its routed.json, arcs.tsv and the xray SDF xray_delay.py at f095e385ee made; research's verdict
# CLEAN in both bands).  The faults are research/data/signoff/tests/inject_ca.py's and icap/tests/s_inject.py's; each
# must turn the control's CLEAN into NOT CLEAN with the named row in ca/rule/negative_sized.tsv (gates_test.sh's
# regexes), status.txt "short N".  Plus the race step's failures (race_pad_test.sh's find_failed / kappa_failed / R!
# on race_pad.py failing) via a copy of the research tree whose race script exits 1 (SZ_R; the race scripts are not
# hashed).  PASS / FAIL per fault.
set -u
BIN=$(readlink -f "$1"); mkdir -p "$2"; OUT=$(readlink -f "$2"); shift 2
D=$HOME/dev2/proj/afpga-npnr; RES=${RES_DIR:-$D/runs/m5b/res}; R=${TEST_R:-$D/runs/m5b/ref/tm_r3}; RN=${TEST_ROUND:-3}   # TEST_R / TEST_ROUND: another clean round (runs/m5b/in/tm_r4, 4: ref/tm_r3's JSON link is gone)   # RES_DIR: research's tree (A115: runs/m5b/res115)
SPEC=$RES/research/data/suite/board/tree/test_memory_10_s2.spec
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
for kv in $(get ENV); do export "$kv"; done
export SZ_R=$RES SZ_START=$RES/$(get SIZES)
. ~/.venvs/afpga/bin/activate
mkdir -p "$OUT"
FAULTS=("$@"); [ ${#FAULTS[@]} -eq 0 ] && FAULTS=(none skew_rc2 arb_raise j_neg j_unres f_gap unknown_rule ch_short c_cannot ch_nopath none_race race_find race_pad none_kappa race_kappa)
# the rule's faults run without the race step (AUTO_RACE_Z unset: round 3 is rule-clean, so the races would run and
# this route's own split-kappa rows would hide the control); race_find / race_pad with the z-score check only
# (AUTO_RACE_KAPPA unset: the control none_race is clean); race_kappa with both (its control none_kappa is the route's
# own 6 kappa rows: the fault must add its R! row)
declare -A RX=(
  [skew_rc2]='^X	-1	X skew exit 2	unfixable'
  [arb_raise]='^X	-1	X arb_fork exit 2	unfixable'
  [j_neg]='^J	-5	J bridge_i.udut.injected_merge.uarb1 c1	unfixable'
  [j_unres]='^G	-1	G J-unresolved bridge_i.udut.injected_merge.uarb1	unfixable'
  [f_gap]='^G	-1	G F-unmeasured bridge_i.udut.injected_fastfall.udly	unfixable'
  [unknown_rule]='^U	-7	U Z Z bridge_i.udut.injected_cell	unfixable'
  [ch_short]='^Ch	-[0-9]+	Ch bridge_i.udut.*	unfixable'
  [c_cannot]='^G	-1	G I-capture bridge_i.udut.*	unfixable'
  [ch_nopath]='^G	-1	G \? bridge_i.udut.*uco	unfixable'
  [race_find]='^R!	-1	R! race_find failed'
  [race_kappa]='^R!	-1	R! race_kappa failed'
  [race_pad]='^R!	-1	R! race_pad.py failed	unfixable'
)
bad=0
for f in "${FAULTS[@]}"; do
  W=$OUT/$f; rm -rf "$W"; mkdir -p "$W/r3"; rm -f "$W/race_lines.txt"
  ln -s "$R/seed1/pnr/soak_routed.json" "$W/r3/routed.json"; cp "$R/arcs.tsv" "$W/r3/arcs.tsv"
  sr=$RES
  case $f in race_*)   # a research tree whose race step fails (only the race scripts differ; they are not hashed)
    sr=$OUT/res_$f; rm -rf "$sr"; mkdir -p "$sr/research/tools/auto" "$sr/research/tools/inplace"
    for x in "$RES"/*; do [ "$(basename "$x")" = research ] || ln -s "$x" "$sr/"; done   # a symlink farm, two levels
    for x in "$RES"/research/*; do [ "$(basename "$x")" = tools ] || ln -s "$x" "$sr/research/"; done
    for x in "$RES"/research/tools/*; do case $(basename "$x") in auto|inplace) ;; *) ln -s "$x" "$sr/research/tools/" ;; esac; done
    for x in "$RES"/research/tools/auto/*; do ln -s "$x" "$sr/research/tools/auto/"; done
    for x in "$RES"/research/tools/inplace/*; do ln -s "$x" "$sr/research/tools/inplace/"; done
    s=$sr/research/tools/race_find.py; [ $f = race_kappa ] && s=$sr/research/tools/race_kappa.py
    [ $f = race_pad ] && s=$sr/research/tools/auto/race_pad.py
    rm -f "$s"; printf 'import sys\nprint("injected failure")\nsys.exit(1)\n' > "$s" ;;
  esac
  ( export SZ_R=$sr
    case $f in
      none_kappa|race_kappa) ;;
      none_race|race_find|race_pad) unset AUTO_RACE_KAPPA ;;
      *) unset AUTO_RACE_Z AUTO_RACE_KAPPA; [ "$f" != none ] && export RULEC_INJECT=$f ;;
    esac
    /usr/bin/time -f "%e s wall" -o "$W/time.txt" nice -n 10 "$BIN" --dir "$W/r3" --round $RN --json "$W/r3/routed.json" \
      --xray "$R/seed1/pnr/soak_xray.sdf" --threads 1 ${NOREV:+--no-rev-check} > "$W/out.txt" 2> "$W/err.txt" )
  rc=$?
  st=$(cat "$W/r3/status.txt" 2>/dev/null); vd=$(head -1 "$W/r3/ca/rule_0.20/verdict.tsv" 2>/dev/null | cut -c1-110)
  if [ "$f" = none ] || [ "$f" = none_race ]; then
    if [ "$st" = "clean 0" ]; then echo "CONTROL $f: rc $rc status '$st'; 0.20 $vd"; else echo "CONTROL $f NOT CLEAN: rc $rc status '$st'; $vd"; bad=1; fi
    continue
  fi
  if [ "$f" = none_kappa ]; then echo "CONTROL $f (the route's own kappa rows): rc $rc status '$st'"; continue; fi
  row=$(tail -n +2 "$W/r3/ca/rule/negative_sized.tsv" 2>/dev/null | grep -E "${RX[$f]}" | head -1 | cut -c1-150)
  if [ -n "$row" ] && [ "${st%% *}" = short ]; then echo "PASS $f: status '$st'; $row"
  else echo "FAIL $f: rc $rc status '$st' no row /${RX[$f]}/ ($(tail -1 "$W/err.txt" | cut -c1-120))"; bad=1; fi
done
exit $bad
