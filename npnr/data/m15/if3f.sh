#!/usr/bin/env bash
# if3f.sh -- check 3, the flow build on 3a's lane: if_loop_3 x2 s3 with tc/m15 (full precision, canonical orders) in
# runs/m15/v2/if3s3_f, against tc/m15c's lane if3s3_c round by round (the text files prune_lane keeps: status, chains,
# sizes.vh, sizer.log, ca/rule_*/sizes.vh, negative_sized) and the final md5s.  Log runs/m15/v2/lanes.log.
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m15/v2; R=$D/runs/m15/res2
log() { echo "$(date -u +%T) $*" >> $O/lanes.log; }
log "#### if3f start ($(uptime | sed 's/.*load/load/'))"
LANE_CPUS=4,5 bash $D/scratch/m15pre/lane_m15.sh $R/research/data/validation/specs/x2/if_loop_3_s3.spec v2/if3s3_f $D/tc/m15 $R > $O/if3f_lane.out 2>&1
log "if3f lane rc=$?: $(grep -E '^final' $O/if3s3_f/info.txt) (tc/m15c: $(grep -E '^final' $O/if3s3_c/info.txt))"
grep -E "^round" $O/if3s3_f/info.txt | while read -r l; do log "  f: $l"; done
log "  $(grep -h 'in-process rounds: ' $O/if3s3_f/pnr.log | tail -1 | sed "s#$D/##g" | cut -c1-200)"
W=$O/if3s3_f/lane/wt/vb_lane; [ -d $W ] && git -C $D/repo worktree remove --force $W && log "  removed the lane checkout of if3s3_f"
A=$O/if3s3_c/lane/sizer/bq_if_loop_3_3; B=$O/if3s3_f/lane/sizer/bq_if_loop_3_3
for r in $(ls -d $B/r[0-9]* | xargs -n1 basename); do
  s=""; for f in status.txt chains.tsv sizes.vh ca/rule_slow/sizes.vh ca/rule_fast/sizes.vh ca/rule_slow/negative_sized.tsv ca/rule_fast/negative_sized.tsv ca/rule_slow/lines.tsv; do
    if [ -f $A/$r/$f ] && [ -f $B/$r/$f ]; then cmp -s <(grep -v '^//' $A/$r/$f) <(grep -v '^//' $B/$r/$f) && s="$s $f ==;" || s="$s $f DIFFER ($(diff <(grep -v '^//' $A/$r/$f) <(grep -v '^//' $B/$r/$f) | grep -c '^[<>]') lines);"; else s="$s $f absent;"; fi; done
  log "  c vs f $r:$s"
done
bash $D/repo/npnr/tools/prune_lane.sh $O/if3s3_f 2>&1 | sed "s#$D/##g" | while read -r l; do log "  $l"; done
log "#### if3f done"
