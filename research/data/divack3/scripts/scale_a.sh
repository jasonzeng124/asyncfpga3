#!/bin/bash
# scale_a.sh SDF BASE FACTOR OUT: corner_audit worker (rule A from tighten) with one delay line's chain arcs scaled
set -e
SDF=$1 BASE=$2 F=$3 OUT=$4
R=$SHARED/helpers/divack3/wt
export TMPDIR=/tmp/bot/tmp/divack3 PYTHONHASHSEED=1 CA_FAST=0 BD_SKEW_MUXN=1 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 BD_RAM_GUARD_PS=400
SPEC=$(python3 -c "import json,sys; print(json.dumps({'a_frac':0.03,'a_min':50,'glo':0.9,'ghi':1.1,'drop_const':True,'rule_a_link':False,'osc':[],'cut':[],'drop':[],'scale':({sys.argv[1]:float(sys.argv[2])} if sys.argv[2]!='1' else {}),'keep_logs':True}))" "$BASE" "$F")
python3 $R/research/tools/corner_audit.py --_worker "$SDF" "$SPEC" > $OUT.json
python3 -c "
import json,sys
d=json.load(open(sys.argv[1]))
open(sys.argv[1][:-5]+'.tighten.log','w').write(d.get('tighten_log',''))
" $OUT.json
grep -A4 "udiv.i0  " $OUT.tighten.log | head -8
