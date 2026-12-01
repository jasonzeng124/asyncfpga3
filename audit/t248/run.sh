#!/usr/bin/env bash
# T248 (item 59), T246 (items 60 / 60b), T249 (item 61): post-run audit of claude/board 6eb0c11fdf.
# Own C oracle on every board.log (t195/mem_check.py, t195/scalar_check.py), latmin per call from the logs, own ring
# ratio (tools/board_ring_own.py), rebuild hashes against the audit's own rebuilds: item 59 = T245's (835a70b5aa);
# items 60 / 60b = own rebuilds at 47ac4af3bf here, tfc with the audit's own build of npnr's READY patch (t246/build_npnr.sh);
# item 61 = own base rebuild at 0e3a2cbe03 + own step trims (research's trim_lines.py --partial as margin_step.sh, T229's
# method), md5 against the programmed bits, sorted diff against the judged fasm (only LUT INITs may differ).
set -u
A=/tmp/bot/repo/audit; O=$A/t248; B=/tmp/bot/wt-b/results; INC=$HOME/dynamatic/include; W=/tmp/bot/t248; mkdir -p $W
AUG=/tmp/bot/wt-r/research/board/ro_many_aug/raw
I59=$B/2026-11-30-item59-twoport-26-routes; I60=$B/2026-11-30-item60-npnr-patched-routes; I61=$B/2026-11-30-item61-margin-lfsrfind-ucmpi0
src_of() { local k=$1; if [ -f /tmp/bot/wt-r/kernels/$k/$k.c ]; then echo /tmp/bot/wt-r/kernels/$k/$k.c; else ls $HOME/dynamatic/integration-test/$k/$k.c $HOME/dynamatic/integration-test/*/$k/$k.c 2>/dev/null | head -1; fi; }
vecof() { grep -o 'xsdb_bench_vec: bit [^ ]* vec [^ ]*' $1 | head -1 | awk '{print $NF}' | sed 's#^\(\.\./\)*##'; }
mkroot() { local C=$1 R=$2 L=$3 v; v=$(vecof $L); [ -f $R/$v ] && return; mkdir -p $R/$(dirname $v); git -C /tmp/bot/repo show $C:$v > $R/$v; }
chk() { local k=$1 L=$2 R=$3 wd=$4 v src r; v=$(vecof $L); src=$(src_of $k)
  if head -1 $R/$v | grep -q benchvec && ! head -1 $R/$v | grep -q 'mems=0'; then python3 -I $A/t195/mem_check.py $k $src $INC $L $R $wd 2 > $wd.out 2>&1
  else python3 -I $A/t195/scalar_check.py $k $src $INC $L $wd > $wd.out 2>&1; fi; r=$(tail -1 $wd.out)
  echo "$(echo "$r" | grep -o 'own C oracle [0-9]* / [0-9]* calls right.*' || echo "$r" | cut -c1-200) | latmin $(grep -o 'latmin=[0-9]*' $L | cut -d= -f2 | tr '\n' ' ')| HANG lines $(grep -c HANG $L)"; }
# ---- phase B first (background builds) ----
( bash $A/t246/build_npnr.sh > $W/npnr_build.log 2>&1
  for k in test_stdint mul_example; do TC=/tmp/bot/tc_ready bash $A/t205/build.sh t246_tfc_$k 47ac4af3bf /tmp/bot/wt-t205-47ac4af3bf/research/data/suite/board/twoport_tfc/$k.spec; done
  for k in test_stdint mul_example; do echo "tfc $k: $(grep -E '^sdf|^fasm' $A/t205/t246_tfc_$k.log | sed 's/untrimmed fasm [0-9a-f]*//' | tr '\n' ' ' | cut -c1-200)"; done > $A/t246/tfc_rebuilds.txt; echo done > $W/tfc.done ) &
( for k in test_stdint mul_example; do bash $A/t205/build.sh t246_ref_$k 47ac4af3bf /tmp/bot/wt-t205-47ac4af3bf/research/data/suite/board/twoport/$k.spec & done; wait
  for k in test_stdint mul_example; do echo "ref $k: $(grep -E '^sdf|^fasm' $A/t205/t246_ref_$k.log | sed 's/untrimmed fasm [0-9a-f]*//' | tr '\n' ' ' | cut -c1-200)"; done > $A/t246/ref_rebuilds.txt; echo done > $W/ref.done ) &
( R=/tmp/bot/wt-t205-0e3a2cbe03; SPEC=$R/research/data/suite/board/v14_1a/lfsrfind.spec
  bash $A/t205/build.sh t249_lfbase 0e3a2cbe03 $SPEC
  D=lfsrfind_bench_gen; BB=/tmp/bot/t205_bld/t249_lfbase/cells/build/hw/$D; J=/tmp/bot/t205_out/t249_lfbase/$D.fasm
  TR=$(sed -n 's/^TRIMS=//p' $SPEC); [ "$TR" = - ] && TR=/dev/null || TR=$R/$TR; XE=$(sed -n 's/^ENV=//p' $SPEC)
  { echo "base: $(grep -E '^sdf|^fasm' $A/t205/t249_lfbase.log | sed 's/untrimmed fasm [0-9a-f]*//' | tr '\n' ' ' | cut -c1-200)"
  for L in 11 9 8 7 6 5 4 3; do OO=$W/lf_$L; mkdir -p $OO; TL=$(mktemp)
    { grep -v '^BD_SZ_BRIDGE_I_UDUT_UCMPI0=' $TR; echo "BD_SZ_BRIDGE_I_UDUT_UCMPI0=$L"; } > $TL
    ( cd $R && env $XE python3 research/tools/auto/trim_lines.py --partial $BB/${D}_routed.json $BB/$D.fasm $OO/${D}_routed.json $OO/$D.fasm $(cat $TL) ) > $OO/trim.log 2>&1; rc=$?; rm -f $TL
    diff <(sort $J) <(sort $OO/$D.fasm) | grep '^[<>]' > $OO/diff.txt
    echo "UCMPI0=$L trim rc $rc refused $(grep -c '^REFUSED' $OO/trim.log) own fasm $(md5sum < $OO/$D.fasm | cut -c1-8) programmed $(grep fasm $I61/steps/$L/md5.txt | cut -c1-8) diff-lines-vs-judged $(wc -l < $OO/diff.txt) non-INIT $(grep -vc 'LUT.INIT' $OO/diff.txt) LUTs $(cut -c3- $OO/diff.txt | cut -d. -f1-2 | sort -u | tr '\n' ' ')"
  done; } > $A/t249/steps_own.txt 2>&1; echo done > $W/lf.done ) &
# ---- phase A: oracles, latency, rings ----
{ echo "# item 59: own C oracle per board.log | board rebuild line vs T245 own rebuild (835a70b5aa)"
  for d in $I59/kernels/*/; do r=$(basename $d); k=$(echo $r | sed 's/_s[1-4]$//'); mkroot 835a70b5aa $W/v59 $d/board.log
    bs=$(grep -o 'sdf [0-9a-f]*' $d/rebuild.txt | head -1 | cut -c5-); bf=$(grep -o 'trimmed fasm [0-9a-f]*' $d/rebuild.txt | head -1 | cut -c14-)
    os=$(grep "^$r:" $A/t245/rebuilds.txt | grep -oE '^[a-z0-9_]+: sdf [0-9a-f]{8}' | awk '{print $3}'); of=$(grep "^$r:" $A/t245/rebuilds.txt | grep -oE ';  fasm [0-9a-f]{8}' | awk '{print $3}')
    echo "$r: $(chk $k $d/board.log $W/v59 $W/wd59_$r) | board $bs/$bf own $os/$of $([ "$bs/$bf" = "$os/$of" ] && echo MATCH || echo DIFF)"; done; } > $O/item59_own.txt 2>&1
{ echo "# items 60 / 60b: own C oracle per board.log | board rebuild line"
  for x in ref_test_stdint/test_stdint ref_mul_example/mul_example tfc_test_stdint/test_stdint tfc_mul_example/mul_example; do k=$(basename $x); d=$I60/$x; mkroot 47ac4af3bf $W/v60 $d/board.log
    echo "$x: $(chk $k $d/board.log $W/v60 $W/wd60_${x%%/*}) | board $(grep -o 'sdf [0-9a-f]*, trimmed fasm [0-9a-f]*' $d/rebuild.txt | head -1)"; done; } > $A/t246/item60_own.txt 2>&1
{ echo "# item 61: own C oracle per step board.log"
  for s in 11 9 8 7 6 5 4 3; do d=$I61/steps/$s; mkroot 0e3a2cbe03 $W/v61 $d/board.log; echo "UCMPI0=$s: $(chk lfsrfind $d/board.log $W/v61 $W/wd61_$s) | programmed fasm $(grep fasm $d/md5.txt | cut -c1-8)"; done; } > $A/t249/item61_own.txt 2>&1
for it in $I59 $I60 $I61; do for e in ring-start ring-end; do echo "$(basename $it) $e: $(python3 -I $A/tools/board_ring_own.py ratio $AUG $it/$e/raw 2>&1 | grep -E '^all:')"; done; done > $O/rings_own.txt 2>&1
echo phaseA > $W/A.done
wait; echo ALL > $W/all.done
