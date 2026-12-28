#!/bin/bash
# dsp_unit_run2.sh DIR (dsp_unit_run.sh with BCOUT lines too) -- run DIR/tb.v + net.v under iverilog/vvp (prims.v as is) and under CVC (cvc_prep.py's prims), and
# compare every P / PC / AC change (time, value), same-time lines ordered by bus. Prints IDENTICAL or DIFFERENT n.
C=/tmp/bot/speed/cvc; G=${G:-/tmp/bot/repo/cells/gls}; D=$1
cd "$D" || exit 1
iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I$G -o ivl.vvp tb.v net.v $G/prims.v 2>&1 | grep -v "procedural continuous" | head -3
vvp -n ivl.vvp > ivl.log 2>&1; rm -f ivl.vvp
python3 -I $C/scripts/cvc_prep.py $G net.v cvc > /dev/null || exit 1
( cd cvc && ${CVC:-$C/cvc_fw/build64/cvc64} +large +suppress_warns+531+ +define+GLS_TRANSPORT_IC +define+GLS_FID +define+CVC_NO_SDF -o cvcsim ../tb.v net.v prims.v > compile.log 2>&1 && ./cvcsim > run.log 2>&1; rm -f cvcsim )
grep -E "^[0-9]+ (P|PC|AC|BC) " ivl.log | sort -s -k1,1n -k2,2 > a.txt; grep -E "^[0-9]+ (P|PC|AC|BC) " cvc/run.log | sort -s -k1,1n -k2,2 > b.txt
if [ ! -s a.txt ]; then echo "NO OUTPUT"; exit 1; fi
diff a.txt b.txt > ab.diff && echo "IDENTICAL $(wc -l < a.txt)" || echo "DIFFERENT $(grep -c '^<' ab.diff) of $(wc -l < a.txt)"
