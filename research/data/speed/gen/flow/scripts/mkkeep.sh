#!/bin/bash
# mkkeep.sh -- export the patches and the evidence to $WD/keep (MANIFEST.txt: each file's repo path)
WD=$SHARED/helpers/gen_flow; K=$WD/keep; cd $WD/wt
mkdir -p $K/scripts $K/evidence
git diff HEAD -- research/tools/eventgraph/bench_gate.sh research/tools/eventgraph/gensim.sh research/tools/ouredge/edge_task.sh \
  research/tools/suite/suite_one.sh research/tools/auto/trim_shrink.sh > $K/gensim_flow_ours.patch
git diff HEAD -- research/tools/dyn38/gls38.sh research/tools/dyn38/sweep38.sh research/tools/dyn38/edge38.sh research/tools/dyn38/run38.sh > $K/gensim_flow_dyn.patch
cp $WD/scripts/{chk_draw.sh,cmp_draw.sh,job_lfsr.sh,job_hor.sh,job_bs1.sh,job_dyn.sh,job_edge.sh,cmp_dyn.sh,cmp_edge.py,mkkeep.sh} $K/scripts/ 2>/dev/null
cp research/tools/eventgraph/bench_gate_vvp_timed.sh research/tools/eventgraph/bench_gate_negctl.sh $K/scripts/
( cd $K && sha256sum gensim_flow_ours.patch gensim_flow_dyn.patch > patches.sha256 )
# evidence (text only)
E=$K/evidence; mkdir -p $E
for rk in lfsr:10101 lfsr:10102 hor2s:10201 hor2s:10202 bs1:10101 bs1:10102; do
  [ -f $WD/routes/${rk%:*}/vvp/d${rk#*:}.verdict ] && $WD/scripts/cmp_draw.sh ${rk%:*} ${rk#*:}; done > $E/draws_cmp.txt 2>&1
python3 $WD/scripts/phases.py > $E/draws_phases.tsv
for r in lfsr hor2s bs1; do for a in gen vvp; do for v in $WD/routes/$r/$a/d*.verdict; do [ -f $v ] && echo "$r $a $(basename $v .verdict): $(cat $v)"; done; done; done > $E/draws_verdicts.txt
cp $WD/routes/lfsr/neg/result.txt $E/negctl_lfsr.txt 2>/dev/null
{ cat $WD/routes/lfsr/refuse/d10101.verdict $WD/routes/lfsr/refuse/d10101.rc; } > $E/refusal_ps_mon_gen.txt 2>/dev/null
for k in binary_search_s1 fill_s1; do [ -d $WD/dyn/$k/vvp/sweep ] && $WD/scripts/cmp_dyn.sh $k; done > $E/dyn_cmp.txt 2>&1
cp $WD/routes/lfsr/refuse/d10101.verdict $E/refusal_ps_mon_gen.txt 2>/dev/null; cat $WD/routes/lfsr/refuse/d10101.rc $WD/routes/lfsr/refuse/d10101.files >> $E/refusal_ps_mon_gen.txt 2>/dev/null
for k in binary_search_s1 fill_s1; do for a in gen vvp; do B=$WD/dyn/$k/$a; [ -d $B ] || continue
  echo "$k $a gls38: $(head -1 $B/gls.time) $(tail -1 $B/gls.time)"; for t in $B/sw_*.time; do [ -f $t ] && echo "$k $a $(basename $t .time): $(head -1 $t)"; done
  [ -f $B/sweep/sweep.tsv ] && sed "s/^/$k $a sweep.tsv: /" $B/sweep/sweep.tsv; done; done > $E/dyn_times.txt 2>&1
[ -f $WD/edge/tm12_s4/result.txt ] && { cat $WD/edge/tm12_s4/result.txt; cat $WD/edge/tm12_s4/rows.tsv; python3 $WD/scripts/cmp_edge.py $WD/edge/tm12_s4 $SHARED/helpers/gen_suite/wt/research/data/speed/gen/suite/ref/val_test_memory_12_s4_x2.ref; } > $E/edge_tm12_s4.txt 2>&1
[ -f $WD/edge/tm12_s4.time ] && grep -E "Elapsed|User time|System time|Maximum resident" $WD/edge/tm12_s4.time > $E/edge_tm12_s4_time.txt
cp $WD/tmp/opt/result.txt $E/gcc_opt.txt 2>/dev/null; cp $WD/tmp/phase_kinds.tsv $E/farm_phase_kinds.tsv 2>/dev/null
cp $WD/scripts/estimate.py $WD/scripts/phases.py $WD/scripts/phase_kinds.py $WD/scripts/seq.sh $WD/scripts/seq2.sh $WD/scripts/job_misc.sh $WD/scripts/job_opt.sh $K/scripts/ 2>/dev/null
