#!/usr/bin/env bash
# T235 negative control: item 56's test_stdint two-port route (own rebuild tp_test_stdint) with port B's setup line
# BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM0_USETUP_B trimmed to 1 element (LUT INITs only, research's trim_lines.py
# --partial on the spec's other trims), the bit remade, then the patched GLS (t235/gls.sh) -- it must fail.
set -u
R=/tmp/bot/wt-r235; B=/tmp/bot/t205_bld/tp_test_stdint/cells/build/hw/test_stdint_bench_gen; D=test_stdint_bench_gen; TC=${TC:?}
SPEC=$R/research/data/suite/board/twoport/test_stdint.spec; TR=$R/$(sed -n 's/^TRIMS=//p' $SPEC); XE=$(sed -n 's/^ENV=//p' $SPEC)
O=/tmp/bot/t205_out/tpneg_test_stdint; mkdir -p $O; rm -rf /tmp/bot/t205_bld/tpneg_test_stdint; cp -r /tmp/bot/t205_bld/tp_test_stdint /tmp/bot/t205_bld/tpneg_test_stdint
P=xc7z010clg400-1; DB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7; PX=$TC/openxc7-src/prjxray
TL=$(mktemp); { grep -v '^BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM0_USETUP_B=' $TR; echo "BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM0_USETUP_B=1"; } > $TL
( cd $R && env $XE python3 research/tools/auto/trim_lines.py --partial $B/${D}_routed.json $B/$D.fasm $O/${D}_routed.json $O/$D.fasm $(cat $TL) ) > $O/trim.log 2>&1
echo "trim rc $? refused $(grep -c '^REFUSED' $O/trim.log)"; rm -f $TL; cp $B/$D.sdf $O/
PYTHONPATH=$PX:$TC/openxc7/lib/python python3 $PX/utils/fasm2frames.py --db-root $DB --part $P $O/$D.fasm > $O/$D.frames 2> $O/frames.log
$TC/openxc7/bin/xc7frames2bit --part_file $DB/$P/part.yaml --part_name $P --frm_file $O/$D.frames --output_file $O/$D.bit > $O/bit.log 2>&1
J=/tmp/bot/t205_out/tp_test_stdint/$D.fasm
echo "fasm $(md5sum < $O/$D.fasm | cut -c1-8); diff vs the shipped trimmed fasm $(diff <(sort $J) <(sort $O/$D.fasm) | grep -c '^[<>]') lines, non-INIT $(diff <(sort $J) <(sort $O/$D.fasm) | grep '^[<>]' | grep -vc 'LUT.INIT')"
bash /tmp/bot/repo/audit/t235/gls.sh test_stdint tpneg_test_stdint neg
