#!/usr/bin/env bash
# T219: board item 54's margin steps, built by the audit from its own item-49 rebuild (/tmp/bot/t205_bld/item49: the
# route of research/data/suite/board/v14p/collatz.spec, sdf 2a5c5247 = spec): trims = the spec's recorded trims with
# BD_SZ_BRIDGE_I_UDUT_UCMPI2 set to L (research's trim_lines.py --partial, as the board's margin_step.sh does), then
# frames / bit; md5s and the FASM diff against the judged bits (only LUT INITs may differ).
set -u
R=/tmp/bot/wt-rhead; B=/tmp/bot/t205_bld/item49/cells/build/hw/collatz_bench_gen; D=collatz_bench_gen; TC=${TC:?}
SPEC=$R/research/data/suite/board/v14p/collatz.spec; TR=$R/$(sed -n 's/^TRIMS=//p' $SPEC); XE=$(sed -n 's/^ENV=//p' $SPEC)
J=/tmp/bot/t205_out/item49/$D.fasm   # the judged (trimmed) fasm 90341a4b
P=xc7z010clg400-1; DB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7; PX=$TC/openxc7-src/prjxray
for L in 9 7 5 4 3 2 1; do O=/tmp/bot/t205_out/mg_$L; mkdir -p $O; ln -sfn /tmp/bot/t205_bld/item49 /tmp/bot/t205_bld/mg_$L
  TL=$(mktemp); { grep -v '^BD_SZ_BRIDGE_I_UDUT_UCMPI2=' $TR; echo "BD_SZ_BRIDGE_I_UDUT_UCMPI2=$L"; } > $TL
  ( cd $R && env $XE python3 research/tools/auto/trim_lines.py --partial $B/${D}_routed.json $B/$D.fasm $O/${D}_routed.json $O/$D.fasm $(cat $TL) ) > $O/trim.log 2>&1
  rc=$?; rm -f $TL; cp $B/$D.sdf $O/
  PYTHONPATH=$PX:$TC/openxc7/lib/python python3 $PX/utils/fasm2frames.py --db-root $DB --part $P $O/$D.fasm > $O/$D.frames 2> $O/frames.log
  $TC/openxc7/bin/xc7frames2bit --part_file $DB/$P/part.yaml --part_name $P --frm_file $O/$D.frames --output_file $O/$D.bit > $O/bit.log 2>&1
  nd=$(diff <(sort $J) <(sort $O/$D.fasm) | grep -c '^[<>]'); other=$(diff <(sort $J) <(sort $O/$D.fasm) | grep '^[<>]' | grep -vc 'LUT.INIT')
  echo "UCMPI2=$L trim rc $rc refused $(grep -c '^REFUSED' $O/trim.log) fasm $(md5sum < $O/$D.fasm | cut -c1-8) diff-lines-vs-judged $nd non-INIT $other"
done
