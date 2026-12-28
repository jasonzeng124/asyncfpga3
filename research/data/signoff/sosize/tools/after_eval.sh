#!/usr/bin/env bash
# after_eval.sh NAME K S START_VH -- the after route af_K_S: route dir, the sign-off verdict (signoff_audit.py, both
# corners), the SLOW_MAX kernel window, md5s
set -uo pipefail
n=$1 K=$2 S=$3 ST=$4; A=/tmp/bot/tmp/ss/after; H=$A/hw/af_${K}_$S
/tmp/bot/tmp/ss/tools/mk_route.sh $n $H $K $ST /tmp/bot/tmp/ss/afterr
echo "$n md5 sdf $(md5sum < $H/${K}_bench_gen.sdf | cut -c1-8) fasm $(md5sum < $H/${K}_bench_gen.fasm | cut -c1-8) bit $(md5sum < $H/${K}_bench_gen.bit | cut -c1-8) routed $(md5sum < $H/${K}_bench_gen_routed.json | cut -c1-8)" > /tmp/bot/tmp/ss/afterr/$n/md5.txt
/tmp/bot/tmp/ss/tools/run_so.sh /tmp/bot/tmp/ss/afterr/$n/seed1 /tmp/bot/tmp/ss/so_after/$n
/tmp/bot/tmp/ss/tools/kwin.sh $n $H $K /tmp/bot/tmp/ss/kw_after/$n
echo "$n eval done $(date -u +%T)"
