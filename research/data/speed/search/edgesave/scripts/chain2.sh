#!/bin/bash
# chain2.sh -- the record-stub replays of the FINAL patches (edgesave, second helper): every farm task through
#   base (8acc13adfc's edge38.sh), scan_f (edge38_scan.patch; a run the record lacks answered FAIL), scan_p (the same,
#   answered PASS; only tasks where scan_f asked for one), early_f (negative control: the walk stopping one row early),
#   cachescan_f (edge38_cache.patch + edge38_scan.patch, no resume); then resume_all (resume_one.sh on every reproduced task).
WD=$SHARED/helpers/edgesave; L=/tmp/bot/edgesave; S=$WD/keep/scripts/stubrec
export STUB_P=${STUB_P:-2}
cd $L/rs
one() { local n=$1 c=$2 td=$3; shift 3
  echo "$(date -u +%FT%TZ) $n start" >> $L/rs/chain.out
  $S/all_tasks.sh $n $L/co/$c $td $L/rs "$@" > $L/rs/$n.out 2>&1
  python3 $S/compact.py $L/rs $n && rm -rf $L/rs/$n
  cat $L/rs/$n.out >> $L/rs/chain.out; mkdir -p $WD/keep/results/stub && cp $L/rs/$n.out $L/rs/$n.tsv $WD/keep/results/stub/ 2>/dev/null; }
one base base $L/tasks STUB_MISSING=fail
one scan_f scan $L/tasks STUB_MISSING=fail
python3 -c "
import json; J=json.load(open('$L/rs/scan_f.json')); print('\n'.join(sorted(k for k,v in J.items() if v.get('missing.txt','').strip())))" > $L/miss_tasks.txt
rm -rf $L/tasks_miss; mkdir -p $L/tasks_miss; for t in $(cat $L/miss_tasks.txt); do ln -s $L/tasks/$t $L/tasks_miss/$t; done
echo "scan_p on $(wc -l < $L/miss_tasks.txt) tasks (those where scan_f asked for an unrecorded run)" >> $L/rs/chain.out
one scan_p scan $L/tasks_miss STUB_MISSING=pass
one early_f early $L/tasks STUB_MISSING=fail
one cachescan_f cachescan $L/tasks STUB_MISSING=fail
python3 - <<PY
import json, os
L = "$L"
J = json.load(open(L + "/rs/scan_f.json"))
for t, r in J.items():
    d = os.path.join(L, "ref", t, "sweep"); os.makedirs(d, exist_ok=True)
    open(os.path.join(L, "ref", t, "edge.txt"), "w").write(r.get("edge.txt", ""))
    open(os.path.join(d, "sweep.tsv"), "w").write(r.get("sweep.tsv", ""))
PY
echo "$(date -u +%FT%TZ) resume_all start" >> $L/rs/chain.out
rm -rf $L/res; mkdir -p $L/res/A $L/res/B $L/res/C
for t in $(ls $L/tasks); do grep -q yes $L/tasks/$t/reproduced && echo $t; done | xargs -P $STUB_P -I{} $S/resume_one.sh $L/co $L/tasks/{} $L/res $L/ref > $L/resume_all.txt 2>&1
grep -v "^Terminated" $L/resume_all.txt > $WD/keep/results/stub/resume_all.txt
echo "$(date -u +%FT%TZ) CHAIN_DONE" >> $L/rs/chain.out
