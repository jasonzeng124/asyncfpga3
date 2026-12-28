#!/usr/bin/env bash
# prep.sh NAME HWDIR K -- per route, once: the route's four-value prjxray SDF (cells/gls/ps/gls_cache.sh's gls_xray_sdf, as
# bench_gate.sh makes it; FAST_MAX comments from xray_fastmax) -> res/NAME/xray.sdf, and the expected values from the C
# (gls.sh's oracle block: oracle_mem.sh with ORACLE_RUNS=2 for benchvec files) -> res/NAME/exp.txt, memexp.txt, vec.txt
set -uo pipefail
R=/tmp/bot/tmp/wt_sofast_h; n=$1 HW=$2 K=$3 O=/tmp/bot/tmp/sof/res/$1; mkdir -p "$O"; cd "$R"
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/sof_tmp COLUMNS=1000 PYTHONHASHSEED=1
G=$R/cells/gls; PX=$TC/openxc7-src/prjxray; . "$G/ps/gls_cache.sh"
D=${K}_bench_gen
gls_xray_sdf "$HW" "$D" "$O/xray.sdf" "$O/xray.log" || { echo "$n NO-XRAY"; exit 1; }
V=kernels/$K/vec.hex; [ -f "$R/$V" ] || V=research/data/suite/vec/$K.hex
ME=""
if head -1 "$R/$V" | grep -q '^// benchvec'; then
  ORACLE_RUNS=2 ORACLE_MEMOUT="$O/memexp.txt" research/tools/suite/oracle_mem.sh "$K" "$V" > "$O/exp.txt" 2> "$O/oracle.err" || { echo "$n NO-ORACLE"; exit 1; }
  ME=$O/memexp.txt
else
  research/tools/suite/oracle.sh "$K" < "$V" > "$O/exp.txt" 2> "$O/oracle.err" || { echo "$n NO-ORACLE"; exit 1; }
fi
echo "$n vec $V ($(md5sum < $R/$V | cut -c1-8)) exp $(grep -c . $O/exp.txt) lines ($(md5sum < $O/exp.txt | cut -c1-8)) memexp ${ME:+$(grep -c . $ME)}" > "$O/vec.txt"
{ echo "$n md5 sdf $(md5sum < $HW/$D.sdf | cut -c1-8) fasm $(md5sum < $HW/$D.fasm | cut -c1-8) routed $(md5sum < $HW/${D}_routed.json | cut -c1-8) xray $(md5sum < $O/xray.sdf | cut -c1-8)"
  echo "FAST_MAX comments: $(grep -c 'FAST_MAX' $O/xray.sdf)"; } > "$O/md5.txt"
cat "$O/vec.txt" "$O/md5.txt"
