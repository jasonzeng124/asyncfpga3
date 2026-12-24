#!/bin/bash
# chain3.sh -- the record-stub replays of the FINAL patches on SAMPLES (edgesave, second helper; the node's load was ~100
#   on 16 CPUs, too slow for every task x every variant). base and scan_f on all 355 tasks were run by the first helper
#   with 8acc13adfc's edge38.sh and edge38_scan.patch v1, whose code lines equal v2's (only comments differ):
#   keep/results/stub/{base,scan_f}.{out,tsv}. Here:
#   early2_f  (negative control: the walk's last batch loses its last row and the walk ends) on every 4th task (89);
#   resume    resume_one.sh (A: cache+walk killed at k, k+5, finished; B: 8acc13adfc killed at k, finished by cache+walk;
#             C: walk without the cache killed at k and resumed by 8acc13adfc's resume) on every 7th reproduced task (50);
#   scan_p    the walk with every unrecorded run answered PASS, on every 4th task where scan_f asked for one (52);
#   cachescan_f  cache+walk without DYN38_RESUME, on the resume sample (50).
WD=$SHARED/helpers/edgesave; L=/tmp/bot/edgesave; S=$WD/keep/scripts/stubrec; K=$WD/keep/results/stub
export STUB_P=${STUB_P:-2}; mkdir -p $K; cd $L/rs
sub() { rm -rf $L/tasks_$1; mkdir -p $L/tasks_$1; for t in $(cat $2); do ln -s $L/tasks/$t $L/tasks_$1/$t; done; }
one() { local n=$1 c=$2 td=$3; shift 3
  echo "$(date -u +%FT%TZ) $n start ($(ls $td | wc -l) tasks)" >> $L/rs/chain.out
  $S/all_tasks.sh $n $L/co/$c $td $L/rs "$@" > $L/rs/$n.out 2>&1
  python3 $S/compact.py $L/rs $n && rm -rf $L/rs/$n
  cat $L/rs/$n.out >> $L/rs/chain.out; cp $L/rs/$n.out $L/rs/$n.tsv $L/rs/$n.json $K/ 2>/dev/null; }
sub early $L/sample_early.txt; sub res $L/sample_res.txt; sub p $L/sample_p.txt
one early2_f early2 $L/tasks_early STUB_MISSING=fail
python3 - <<PY
import json, os
L = "$L"
J = json.load(open(L + "/rs_v1/scan_f.json"))
for t, r in J.items():
    d = os.path.join(L, "ref", t, "sweep"); os.makedirs(d, exist_ok=True)
    open(os.path.join(L, "ref", t, "edge.txt"), "w").write(r.get("edge.txt", ""))
    open(os.path.join(d, "sweep.tsv"), "w").write(r.get("sweep.tsv", ""))
PY
echo "$(date -u +%FT%TZ) resume start ($(wc -l < $L/sample_res.txt) tasks)" >> $L/rs/chain.out
rm -rf $L/res; mkdir -p $L/res/A $L/res/B $L/res/C
cat $L/sample_res.txt | xargs -P $STUB_P -I{} $S/resume_one.sh $L/co $L/tasks/{} $L/res $L/ref > $L/resume.txt 2>&1
grep -v "^Terminated" $L/resume.txt > $K/resume_sample.txt
echo "$(date -u +%FT%TZ) resume done: $(grep -vc '^Terminated' $L/resume.txt) lines" >> $L/rs/chain.out
one scan_p scan $L/tasks_p STUB_MISSING=pass
one cachescan_f cachescan $L/tasks_res STUB_MISSING=fail
echo "$(date -u +%FT%TZ) CHAIN_DONE" >> $L/rs/chain.out
