#!/bin/bash
/tmp/bot/tmp/gen_annot/scripts/dyn_gate.sh A_crcu8_s1_x2 /tmp/bot/vtest_out/vt3_7/runs/dyn38/crcu8_s1
/tmp/bot/tmp/gen_annot/scripts/dyn_gate.sh B_lfsrfind_s3_x4 /tmp/bot/tmp/gen_annot/dyn/B_lfsrfind_s3_x4/dyn38/lfsrfind_s3
/tmp/bot/tmp/gen_annot/scripts/dyn_gate.sh V4_test_memory_12_s1_x4 /tmp/bot/vtest_out/vt3_73/runs/dyn38/test_memory_12_s1
/tmp/bot/tmp/gen_annot/build_dyn.sh C_fibcall_s3_x2 front_val fibcall 3 /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_annot/wt/research/data/validation/dyn/front_val_manifest.sha256
/tmp/bot/tmp/gen_annot/scripts/dyn_gate.sh C_fibcall_s3_x2 /tmp/bot/tmp/gen_annot/dyn/C_fibcall_s3_x2/dyn38/fibcall_s3
/tmp/bot/tmp/gen_annot/scripts/dyn_gate.sh W_xbingcd_s1_x2 /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_dyn/dyn/xbingcd_s1
/tmp/bot/tmp/gen_annot/scripts/dyn_gate.sh IR_image_resize_s1_x2 /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_dyn/dyn/image_resize_s1
echo CHAIN-DONE $(date -u +%FT%TZ)
