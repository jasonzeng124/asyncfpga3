#!/bin/bash
# T269 ecount: per rebuilt route, sdf md5 (ours vs the spec's), trimmed fasm md5 (ours vs the spec's FASM, and vs the
# trimmed fasm the headline's edge task rebuilt from the same spec: routes.tsv source REQ/TASK/rebuild.txt)
cd /tmp/bot/t269/ecount
RS=/tmp/bot/w/research; FR=/tmp/bot/w/cluster/results
echo -e "route\tspec\tsdf_ours\tsdf_spec\tsdf\tfasm_trimmed_ours\tfasm_spec\tedge_task\tfasm_edge_rebuild\tfasm_vs_edge"
for x in $(cat routes_b.txt); do n=${x%%:*}; grep -q DONE logs/$n.log 2>/dev/null || continue
  sp=$(sed -n 's/^T269 [^ ]* [^ ]*; spec \([^;]*\);.*/\1/p' logs/$n.log); spr=${sp#$RS/}
  so=$(sed -n 's/^sdf \([0-9a-f]*\) (want \([0-9a-f]*\)).*/\1/p' logs/$n.log); sw=$(sed -n 's/^sdf \([0-9a-f]*\) (want \([0-9a-f]*\)).*/\2/p' logs/$n.log)
  fo=$(sed -n 's/^trimmed fasm \([0-9a-f]*\) (spec FASM \([0-9a-f]*\)).*/\1/p' logs/$n.log); fw=$(sed -n 's/^trimmed fasm \([0-9a-f]*\) (spec FASM \([0-9a-f]*\)).*/\2/p' logs/$n.log)
  src=$(awk -F'\t' -v s="$spr" '$6==s {print $8}' $RS/research/data/speed/gen/suite/routes.tsv | head -1 | sed -n 's#^origin/claude/cluster:results/##p')
  fe=$( [ -n "$src" ] && sed -n 's/.*trimmed fasm \([0-9a-f]*\).*/\1/p' $FR/$src/rebuild.txt 2>/dev/null | head -1)
  echo -e "$n\t$spr\t${so:-none}\t$sw\t$([ "$so" = "$sw" ] && echo MATCH || echo MISMATCH)\t${fo:-none}\t$fw\t${src:--}\t${fe:--}\t$([ -n "$fe" ] && { [ "$fe" = "$fo" ] && echo same || echo DIFF; } || echo -)"
done
