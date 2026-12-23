#!/bin/bash
# the same for cells/hw/build_hw.sh ro_top (BD_NO_TIGHTEN=1), yosys a stub
T=/tmp/bot/tmp/fasm_tmp/tcneg
for tc in good bad; do for arm in old new; do
  case $arm in old) WT=/tmp/bot/tmp/wt_fasm_old;; new) WT=/tmp/bot/tmp/wt_fasm;; esac
  O=$T/hw_${arm}_$tc; rm -rf "$O"; mkdir -p "$O"; rm -rf "$WT/cells/build/hw/ro_top"
  ( cd "$WT/cells" && taskset -c 47 env TC=$T/$tc BD_TOOLCHAIN_LOG=$O/tclog.txt BD_NPNR_REQUIRE=a21 BD_NO_TIGHTEN=1 \
      ./hw/build_hw.sh ro_top > $O/stdout.txt 2> $O/stderr.txt; echo $? > $O/rc.txt )
  cp "$WT/cells/build/hw/ro_top/toolchain.txt" "$O/" 2>/dev/null
  echo "build_hw $arm $tc rc=$(cat $O/rc.txt) toolchain.sh runs=$(grep -c . $O/tclog.txt 2>/dev/null) verdicts=$(awk '{print $3}' $O/tclog.txt | tr '\n' ,) toolchain.txt=$([ -f $O/toolchain.txt ] && md5sum < $O/toolchain.txt | cut -c1-8 || echo none) yosys-reached=$(cat $O/stdout.txt $O/stderr.txt | grep -c 'STUB yosys')"
done
diff -q $T/hw_old_$tc/stdout.txt $T/hw_new_$tc/stdout.txt > /dev/null && echo "  $tc stdout identical" || echo "  $tc stdout DIFFERS"
diff -q $T/hw_old_$tc/stderr.txt $T/hw_new_$tc/stderr.txt > /dev/null && echo "  $tc stderr identical" || echo "  $tc stderr DIFFERS"
done
