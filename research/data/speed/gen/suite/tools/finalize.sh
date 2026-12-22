#!/bin/bash
# finalize.sh -- fill late results (work/fill.json) into the request notes, regenerate the 4 requests, assemble
# REPORT.md and refresh keep/
WD=$SHARED/helpers/gen_suite
python3 - <<'PY' || exit 1
import json, os
W = os.environ['SHARED'] + '/helpers/gen_suite/work/'
s = open(W + 'reqnotes.py').read()
for k, v in sorted(json.load(open(W + 'fill.json')).items(), key=lambda kv: -len(kv[0])):
    s = s.replace(k, v)
open(W + 'reqnotes_filled.py', 'w').write(s)
PY
cd $WD/wt4 || exit 1
python3 $WD/work/mkreq.py research/data/speed/gen/suite/routes.tsv research/cluster/requests $WD/work/reqnotes_filled.py || exit 1
for f in research/cluster/requests/gensuite_*.sh; do bash -n $f || { echo "SYNTAX $f"; exit 1; }; done
grep -l 'BRLSTATUS\|TM12FSTATUS' research/cluster/requests/gensuite_*.sh && { echo "unfilled placeholder"; exit 1; }
python3 $WD/work/assemble.py
$WD/work/mkkeep.sh $(ls -d $WD/local/{tm12_s4,tm12_s4b,tm12_s4f,tm12_s4g,tm12_s4h,lfsr_s1c_neg,lfsr_s1b,lfsr_s1d,dot2_s4,brl_s4_c} 2>/dev/null)
