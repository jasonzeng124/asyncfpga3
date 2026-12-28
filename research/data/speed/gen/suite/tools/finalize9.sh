#!/bin/bash
# finalize9.sh -- the requests at 9ec2733f40: fill work/fill9.json into work/reqnotes9.py, write gensuite_{a,b,c,v,x}.sh into
# the worktree's research/data/speed/gen/suite/requests_NOT_FILED/, check them, and refresh $WD/keep (requests/, suite/
# routes_x.tsv, gen_sha256.txt, tools/, local/farm9_dot2_s4/, REPORT.md, MANIFEST.txt)
WD=$SHARED/helpers/gen_suite; W=${GS_W:-/tmp/bot/runs/gen_suite/wt9}; S=research/data/speed/gen/suite
python3 - <<'PY' || exit 1
import json, os
W = os.environ['SHARED'] + '/helpers/gen_suite/work/'
s = open(W + 'reqnotes9.py').read()
for k, v in sorted(json.load(open(W + 'fill9.json')).items(), key=lambda kv: -len(kv[0])):
    s = s.replace(k, v)
open(W + 'reqnotes9_filled.py', 'w').write(s)
PY
cd $W || exit 1
python3 $WD/work/mkreq.py $S/routes.tsv $S/requests_NOT_FILED $WD/work/reqnotes9_filled.py || exit 1
for f in $S/requests_NOT_FILED/gensuite_*.sh; do bash -n $f || { echo "SYNTAX $f"; exit 1; }; done
grep -l 'FARMDOT2\|FARMWALL\|TIME_A\|TIMENOTE_A' $S/requests_NOT_FILED/gensuite_*.sh && { echo "unfilled placeholder"; exit 1; }
K=$WD/keep; rm -rf $K.new; cp -r $K $K.new || exit 1
rm -f $K.new/requests/*; cp $S/requests_NOT_FILED/gensuite_*.sh $K.new/requests/
cp $S/routes_x.tsv $S/gen_sha256.txt $K.new/suite/
for f in mkreq.py reqnotes9.py reqnotes9_filled.py finalize9.sh assemble.py; do cp $WD/work/$f $K.new/suite/tools/; done
cp /tmp/bot/runs/gen_suite/run_farm9.sh $K.new/suite/tools/
L=$WD/local/farm9_dot2_s4; D=$K.new/suite/local/farm9_dot2_s4; rm -rf $D; mkdir -p $D
cp $L/wall.txt $D/ 2>/dev/null; cp -r $L/out $D/out 2>/dev/null; find $D -type f -size +1M -delete
[ -f $WD/REPORT.md ] && cp $WD/REPORT.md $K.new/REPORT.md
M=$K.new/MANIFEST.txt
awk '/^# --- finalized/ {exit} {print}' $M > $M.t && mv $M.t $M
{ echo "# --- finalized $(date -u +%FT%TZ) at 9ec2733f40 (worktree $W): requests regenerated (gensuite_x.sh added, NOT to be filed"
  echo "#     until the generator covers the x merge); mkroutes.py rerun against 9ec2733f40's census.tsv: the same routes (0 moved)"
  for p in a b c v x; do echo "requests/gensuite_$p.sh -> research/cluster/requests/gensuite_$p.sh (when filed; until then $S/requests_NOT_FILED/)"; done
  echo "suite/routes_x.tsv -> $S/routes_x.tsv"
  echo "suite/gen_sha256.txt -> $S/gen_sha256.txt"
  echo "suite/tools/{mkreq.py,reqnotes9.py,reqnotes9_filled.py,finalize9.sh,run_farm9.sh} -> $S/tools/"
  echo "suite/local/farm9_dot2_s4/ -> $S/local/farm9_dot2_s4/ (the farm-like task: gensuite_a.sh task 86 at 9ec2733f40)"; } >> $M
grep -v '^requests/gensuite_[abcv].sh -> research/cluster/requests/gensuite_[abcv].sh$' $M > $M.t && mv $M.t $M
rm -rf $K; mv $K.new $K; echo "keep: $(find $K -type f | wc -l) files, $(du -sh $K | cut -f1)"; ls $K/requests
