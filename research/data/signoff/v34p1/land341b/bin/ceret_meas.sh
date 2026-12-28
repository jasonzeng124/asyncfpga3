#!/bin/bash
# ceret_meas.sh RCFILE... -- v34.1b ceret_both measurement: on shipped routes (rcache, npnr_a18 8eb763d9512916cd), the
# C-element return gate's two forms and their OR. xray.sdf made at HEAD's xray_delay (c0) and at the stack's (c3: + DI
# arcs, what rejudge_static.sh will make after v34.1b); the gate is the stack's ceret_gate.py --form both (each form's own
# line inside it); also HEAD's ceret_gate.py as the callers ran it (no flag) on c0's sdf, which must equal the band form.
set -uo pipefail
W=/tmp/bot/tmp/l341b; export TMPDIR=$W/tmp PYTHONDONTWRITEBYTECODE=1 COLUMNS=1000
PX=$SHARED/research_tc/npnr_a18/openxc7-src/prjxray; S=/tmp/bot/tmp/wt_l341b
OUTF=$W/ceret_meas.tsv; [ -f $OUTF ] || printf 'route\tsdf\tband\tband_worst\tband_nneg\tcorner\tcorner_worst\tcorner_nneg\tboth\tforms_failed\thead_eq_band\n' > $OUTF
for RC in "$@"; do
  N=$(basename $RC .rc); E=$W/cm/$N; mkdir -p $E; cd $E
  zstd -dc $RC | tar -x --wildcards 'hw/*_routed.json' 'hw/*.sdf' 2>/dev/null
  D=$(cd hw && ls *_routed.json | sed 's/_routed.json$//')
  for v in c0 c3; do
    [ -s $E/xray_$v.sdf ] || PYTHONPATH=$PX taskset -c 16,17 python3 $W/$v/cells/gls/fid/xray_delay.py --routed hw/${D}_routed.json --sdf hw/$D.sdf --out $E/xray_$v.sdf > $E/xray_$v.log 2>&1
    taskset -c 16,17 python3 $S/research/tools/ceret_gate.py hw/${D}_routed.json $E/xray_$v.sdf --form both --tsv $E/ceret_$v.tsv > $E/both_$v.txt 2>&1; echo "rc=$?" >> $E/both_$v.txt
    heq=-
    if [ $v = c0 ]; then
      ( unset CERET_SIGNOFF; taskset -c 16,17 python3 $W/h2/research/tools/ceret_gate.py hw/${D}_routed.json $E/xray_$v.sdf > $E/head_$v.txt 2>&1 )
      taskset -c 16,17 python3 $S/research/tools/ceret_gate.py hw/${D}_routed.json $E/xray_$v.sdf --form band > $E/band_$v.txt 2>&1
      cmp -s $E/head_$v.txt $E/band_$v.txt && heq=yes || heq=NO
    fi
    L=$(grep '^CERET_GATE' $E/both_$v.txt | tail -1)
    python3 - "$N" "$v" "$heq" "$L" >> $OUTF <<'PY'
import re, sys
n, v, heq, l = sys.argv[1:]
def seg(f):
    m = re.search(r"\[%s: (\S+) (.*?)\]" % f, l)
    if not m: return ("?", "?", "?")
    s = m.group(2); g = re.search(r" guarded=(\S+)", s); k = re.search(r"n_neg_guarded=(\d+)", s)
    return (m.group(1), g.group(1) if g else "-", k.group(1) if k else "0")
m = re.match(r"CERET_GATE (\S+)(?: forms_failed=(\S+))?", l)
b, c = seg("band"), seg("corner")
print("\t".join([n, v, *b, *c, m.group(1) if m else "?", (m.group(2) or "?") if m else "?", heq]))
PY
  done
  rm -f $E/hw/*.json
  tail -2 $OUTF
done
