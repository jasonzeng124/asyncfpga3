#!/usr/bin/env bash
# after rb_p8.sh: board_rebuild's own bitstream lines on the checked route (sdf = spec, every trim applied), as for lfsr_s2
while kill -0 2319899 2>/dev/null; do sleep 15; done
H=/tmp/bot/runs/gen_vcd/bq/hw/bq_branchloop_4; D=branchloop_bench_gen; TC=/orcd/scratch/orcd/012/zjason/afpga/shared/research_tc/npnr_a18
P=xc7z010clg400-1; DB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7; PX=$TC/openxc7-src/prjxray
sdf=$(md5sum < $H/$D.sdf | cut -c1-8); fa=$(md5sum < $H/$D.fasm | cut -c1-8)
echo "$(date -u +%FT%TZ) sdf $sdf fasm $fa refused $(grep -c '^REFUSED' $H/trim.log)"
[ "$sdf" = a7054015 ] && ! grep -q '^REFUSED' $H/trim.log && [ ! -f $H/$D.bit ] || { echo "not making the bit"; exit 1; }
cd $H && PYTHONPATH="$PX:$TC/openxc7/lib/python" python3 "$PX/utils/fasm2frames.py" --db-root "$DB" --part "$P" "$H/$D.fasm" \
  > "$H/$D.frames" 2> "$H/frames.log" && "$TC/openxc7/bin/xc7frames2bit" --part_file "$DB/$P/part.yaml" --part_name "$P" \
  --frm_file "$H/$D.frames" --output_file "$H/$D.bit" > "$H/bit.log" 2>&1
echo "$(date -u +%FT%TZ) bit rc=$? $(md5sum < $H/$D.bit | cut -c1-8)"
