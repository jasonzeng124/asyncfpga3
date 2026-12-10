#!/bin/bash
# szreach.sh -- the sizer fix's reach on v20's new routes: (1) rebuild the seed-1 predicated / unrolled routes (szr specs, wt_bq
# = bc6ae9838d, v20's tree, npnr_a18) to their farm sdf; (2) on each route's FINAL sizer round (the shipped route's inputs), rerun
# size_step.sh in wt_bq (ctl) and in wt_sz2 (HEAD + probe2b.patch, fix); compare chains.tsv. Rows: /tmp/bot/szr/rows.tsv
export TC=$SHARED/research_tc/npnr_a18 BQ_RUNS=/tmp/bot/runs/bq BQ_FASM_REPORT=1
W=/tmp/bot/wt_bq; O=/tmp/bot/szr; mkdir -p $O
cd $W
q() { local n=$1; shift; for k in "$@"; do
  r=$(BQ_LANE=sz$n research/tools/suite/board_rebuild.sh research/data/suite/board/szr/$k.spec 2>&1 | tail -1)
  echo "$k $(date -u +%H:%M) $r" >> $O/rebuild.txt; done; }
q 1 collatz_s1 ipow_s1 brhash_s1 fold64_s1 horner_s1 lfsrfind_s1 &
q 2 collatz64_s1 isprime_s2 nest3_s1 nested_s1 quadrec_s1 &
q 3 gcd_s1 sqrtsub_s1 varshift_s1 xorshift_s1 countloop_s1 &
q 4 iterative_division_s1 branchloop_s1 while_loop_3_s1 iterative_sqrt_s1 &
wait; echo "REBUILT $(date -u +%H:%M)" >> $O/rebuild.txt
one() {   # one SPEC SIZERDIR
  local spec=$1 sd=$2 n; n=$(basename $sd)
  local last; last=$(ls -d $sd/r[0-9]* 2>/dev/null | sort -V | tail -1); [ -f "$last/routed.json" ] || { printf '%s\tNO-SIZER\n' $n >> $O/rows.tsv; return; }
  local start; start=$W/$(sed -n 's/^SIZES=//p' $spec); local envl; envl=$(sed -n 's/^ENV=//p' $spec)
  for t in ctl fix; do local T=$W; [ $t = fix ] && T=/tmp/bot/wt_sz2
    local d=$O/$n/$t/r; rm -rf $O/$n/$t; mkdir -p $d
    ln -s $last/routed.json $d/routed.json; ln -s $last/nextpnr.sdf $d/nextpnr.sdf; cp $sd/race_lines.txt $O/$n/$t/ 2>/dev/null
    local t0; t0=$(date +%s)
    env $envl SZ_R=$T SZ_START=$start $T/research/tools/inplace/size_step.sh $d 9 > $O/$n/$t.log 2>&1
    echo $(( $(date +%s) - t0 )) > $O/$n/$t.sec; done
  python3 - $O/$n $n $(basename $last) >> $O/rows.tsv <<'PY'
import sys
o, n, rl = sys.argv[1:]
def rd(t):
    try: return dict((l.split()[0], int(l.split()[1])) for l in open("%s/%s/r/chains.tsv" % (o, t)) if len(l.split()) == 2)
    except Exception: return None
def st(t):
    try: return open("%s/%s/r/status.txt" % (o, t)).read().strip()
    except Exception: return "NA"
a, b = rd("ctl"), rd("fix")
if a is None or b is None: print("%s\t%s\tFAILED\t%s\t%s" % (n, rl, st("ctl"), st("fix"))); sys.exit()
dl = [(k, a.get(k), b.get(k)) for k in sorted(set(a) | set(b)) if a.get(k) != b.get(k)]
sec = [open("%s/%s.sec" % (o, t)).read().strip() for t in ("ctl", "fix")]
print("\t".join([n, rl, st("ctl"), st("fix"), str(len(dl)), str(sum(a.values())), str(sum(b.values())), sec[0], sec[1],
                 " ".join("%s:%s->%s" % (k.replace("BD_SZ_BRIDGE_I_UDUT_", ""), x, y) for k, x, y in dl[:8])]))
PY
}
S=$W/research/data/suite/board
jobs=()
for k in collatz_s1 ipow_s1 brhash_s1 fold64_s1 horner_s1 lfsrfind_s1 collatz64_s1 isprime_s2 nest3_s1 nested_s1 quadrec_s1 gcd_s1 sqrtsub_s1 varshift_s1 xorshift_s1 countloop_s1 iterative_division_s1 branchloop_s1 while_loop_3_s1 iterative_sqrt_s1; do
  jobs+=("$S/szr/$k.spec /tmp/bot/runs/bq/sizer/bq_${k%_s*}_${k##*_s}"); done
for k in spmv_s1 test_flatten_array_s1 fill_s1 binary_search_s1; do jobs+=("$S/v18mem/$k.spec /tmp/bot/runs/bq/sizer/bq_${k%_s*}_1"); done
i=0; for j in "${jobs[@]}"; do one $j & i=$((i+1)); [ $((i % 3)) = 0 ] && wait; done; wait
echo "SZREACH DONE $(date -u +%H:%M)" >> $O/rebuild.txt
