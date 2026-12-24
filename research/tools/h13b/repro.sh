#!/usr/bin/env bash
# repro.sh SEED -- rebuild pipe phase 2's pipe4 route of straight at SEED from its kept final sizes (helper h13b).
# The final route of tight.sh is a fresh flow_pipe.sh run with sizes_final.vh and NEXTPNR_SEED=SEED, so routing once
# with the same top.v + sizes + seed must reproduce it; the check is the STREAM lines (per_call to the ps) against
# phase 2's summary.txt.  Writes /tmp/bot/tmp/h13b/pt/pipe4_s$SEED/.
set -u
S=$1
W=/tmp/bot/tmp/wt_h13b; P=/tmp/bot/repo/research/data/pipe/phase2/phase2/pt/pipe4_s$S
O=/tmp/bot/tmp/h13b/pt/pipe4_s$S; mkdir -p $O
export TC=$SHARED/research_tc/npnr_a21 TMPDIR=/tmp/bot/tmp/h13b COLUMNS=1000 BD_NPNR_REQUIRE=a21
[ "$(sha256sum $TC/openxc7/bin/nextpnr-xilinx | cut -c1-16)" = e5015ac1c00ecc25 ] || { echo "NOT a21"; exit 1; }
M=$W/cloud/fixtures/frontend/straight/comp/handshake_transformed.mlir; VEC=$W/research/data/pipe/straight48.hex
python3 $W/research/tools/pipe/mk_top.py $M pipe4 $O/top.v > $O/mk_top.txt 2> $O/mk_top.err
cp $P/sizes_final.vh $O/sizes_final.vh
TOPM=$(sed -n 's/^module \(bdc_[A-Za-z0-9_]*_top\) .*/\1/p' $O/top.v | head -1)
(cd $W/cells && BD_TOP_V=$O/top.v BD_TOP_M=$TOPM BD_OUT=$O/pnr BD_SIZES=$O/sizes_final.vh NEXTPNR_SEED=$S ./flow_pipe.sh > $O/route.log 2>&1) || { echo "ROUTE FAILED"; exit 1; }
md5sum $O/pnr/*.fasm $O/pnr/soak.sdf $O/top.v > $O/md5.txt 2>/dev/null
for c in max min; do python3 $W/research/tools/pipe/gls_stream.py $O $M $VEC $c > $O/stream_$c.txt 2>&1; done
grep -h STREAM $O/stream_max.txt $O/stream_min.txt | sed 's/ setup_ps.*//' > $O/stream_now.txt
grep '^STREAM' $P/summary.txt | sed 's/ setup_ps.*//' > $O/stream_p2.txt
if cmp -s $O/stream_now.txt $O/stream_p2.txt; then echo "REPRO OK s$S"; else echo "REPRO DIFF s$S"; diff $O/stream_p2.txt $O/stream_now.txt; fi
