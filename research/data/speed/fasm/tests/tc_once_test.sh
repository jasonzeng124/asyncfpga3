#!/bin/bash
# tc_once_test.sh -- cells/hw/build_bench.sh OLD (0d67f4aebb) vs NEW (patched) up to synthesis (yosys is a stub that
# exits 1), on a fake TC with the a21 binary (good) and with a21 whose 'REG_INIT_FF' fingerprint is corrupted (bad).
# Counts toolchain.sh runs by the lines it appends to BD_TOOLCHAIN_LOG; compares stdout and toolchain.txt.
T=/tmp/bot/tmp/fasm_tmp/tcneg; K=xorshift
for tc in good bad; do for arm in old new; do
  case $arm in old) WT=/tmp/bot/tmp/wt_fasm_old;; new) WT=/tmp/bot/tmp/wt_fasm;; esac
  O=$T/out_${arm}_$tc; rm -rf "$O"; mkdir -p "$O"; rm -rf "$WT/cells/build/hw/${K}_bench_gen"
  ( cd "$WT/cells" && taskset -c 47 env TC=$T/$tc BD_TOOLCHAIN_LOG=$O/tclog.txt BD_NPNR_REQUIRE=a21 BDC_AUTO=1 NEXTPNR_SEED=1 BD_DSP=1 \
      BD_NO_TIGHTEN=1 BD_SIZES=none /usr/bin/time -f "%U %S %e" -o $O/time.txt ./hw/build_bench.sh $K > $O/stdout.txt 2> $O/stderr.txt; echo $? > $O/rc.txt )
  cp "$WT/cells/build/hw/${K}_bench_gen/toolchain.txt" "$O/" 2>/dev/null
  echo "$arm $tc rc=$(cat $O/rc.txt) toolchain.sh runs=$(grep -c . $O/tclog.txt 2>/dev/null) verdicts=$(awk '{print $3}' $O/tclog.txt | tr '\n' ,) toolchain.txt=$([ -f $O/toolchain.txt ] && md5sum < $O/toolchain.txt | cut -c1-8 || echo none) yosys-reached=$(grep -c 'STUB yosys' $O/stdout.txt $O/stderr.txt | awk -F: '{s+=$2} END {print s}') cpu=$(cat $O/time.txt | tail -1)"
done; done
for tc in good bad; do
  echo "== $tc: stdout old vs new (MISSING/ok lines and the rest)"; diff $T/out_old_$tc/stdout.txt $T/out_new_$tc/stdout.txt > $T/diff_stdout_$tc.txt && echo "  stdout identical" || { echo "  stdout differs:"; head -20 $T/diff_stdout_$tc.txt; }
  diff $T/out_old_$tc/stderr.txt $T/out_new_$tc/stderr.txt > /dev/null && echo "  stderr identical" || echo "  stderr differs"
  [ -f $T/out_old_$tc/toolchain.txt ] && { cmp $T/out_old_$tc/toolchain.txt $T/out_new_$tc/toolchain.txt && echo "  toolchain.txt identical"; }
done
grep -n "MISSING" $T/out_new_bad/stdout.txt | head -3
