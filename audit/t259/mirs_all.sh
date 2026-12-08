#!/usr/bin/env bash
# T259: MIRS (current code, and without the 12-07 handoff links) on research's xblock fixtures, kmp, the audit's kernels
T=/tmp/bot/repo/audit/t259; RS=/tmp/bot/rs; O=/tmp/bot/t259/mirs_all.txt; : > $O
{ for d in /tmp/bot/t259/rfx/*/; do k=$(basename $d); case $k in au_*|video_filter) continue;; esac; echo "$k $d/comp/handshake_transformed.mlir"; done
  echo "kmp /tmp/bot/t259/fmc/kmp/handshake_transformed.mlir"
  for d in $RS/build/frontend/au_* $RS/build/frontend/fz*; do k=$(basename $d); [ -s $d/comp/hs_plain.mlir ] && echo "$k $d/comp/handshake_transformed.mlir"; done
} | xargs -P ${P:-2} -L1 sh -c 'bash '$T'/mirs_run.sh '$RS' $1 cur_$0 | tail -1; MIRS_NOHANDOFF=1 bash '$T'/mirs_run.sh '$RS' $1 nh_$0 | tail -1' >> $O 2>&1
echo DONE >> $O
