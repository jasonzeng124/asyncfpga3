#!/bin/bash
# pairs.sh OUT ROW K S -> OUT/pairs.tsv: re-make the --arcs TSV (dynsta_route.sh deletes it), check its SDF = the STA SDF, then holdpairs.py
O=$1; ROW=$2; K=$3; S=$4; W=/tmp/bot/tmp/sta/hc/awt; B=$O/dyn38/${K}_s$S
X=$B/gls/xray_sta.sdf; [ -f $X ] || X=$B/gls/xray.sdf
( export PYTHONPATH=$SHARED/research_tc/npnr_a21/openxc7-src/prjxray XRAY_DB_ORDER=1 TMPDIR=/tmp/bot/tmp/sta/tmp
  nice python3 $W/cells/gls/fid/xray_delay.py --routed $B/gls/san_routed.json --sdf $B/gls/san.sdf --out $O/xray_again.sdf --arcs $O/arcs_again.tsv ) > $O/xray_again.log 2>&1 || { echo "$ROW xray_delay FAILED"; exit 1; }
cmp -s $O/xray_again.sdf $X || { echo "$ROW: re-made SDF differs from $X"; exit 1; }
ARCS=$O/arcs_again.tsv python3 /tmp/bot/tmp/sta/hc/tools/static/holdpairs.py $O $ROW $K $S > $O/pairs.tsv 2> $O/pairs.err || { echo "$ROW holdpairs FAILED: $(tail -1 $O/pairs.err)"; exit 1; }
rm -f $O/xray_again.sdf
echo "$ROW $K s$S: $(wc -l < $O/pairs.tsv) failing pairs; $(cut -f4 $O/pairs.tsv | sort | uniq -c | tr '\n' ' ')"
