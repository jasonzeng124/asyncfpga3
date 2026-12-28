#!/bin/bash
B=/tmp/bot/tmp/gen_annot/dynb/A_crcu8_s1_x2
for k in missing_instance celltype missing_port no_path ic_dropped ic_missing_target ic_dup negative edge_iopath cond empty_triple tc_other sh_dropped value a_missing_instance a_celltype a_missing_port a_syntax a_negative a_pulse a_timingcheck a_star a_fourvals a_cond a_missing_file; do
  /tmp/bot/tmp/gen_annot/scripts/neg.sh $k $B > /dev/null 2>&1
done
cat /tmp/bot/tmp/gen_annot/neg/A_crcu8_s1_x2/*/summary.txt > /tmp/bot/tmp/gen_annot/neg/A_summary.txt
echo NEG-DONE $(date -u +%FT%TZ)
