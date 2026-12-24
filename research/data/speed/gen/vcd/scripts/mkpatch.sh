#!/usr/bin/env bash
# mkpatch.sh OUT -- gen_vcd.patch = WT's changes against 0db540a73b (the 4 held patches), via a throwaway index
set -euo pipefail
WT=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_vcd/wt; OUT=$1
export GIT_INDEX_FILE=/tmp/bot/tmp/gen_vcd/mkpatch.idx; rm -f $GIT_INDEX_FILE
cd $WT; find research -name __pycache__ -prune -exec rm -rf {} +
git read-tree 0db540a73b
git add research/data/speed/gen/README.md research/data/speed/gen/gen_sim.py research/data/speed/gen/rt.c \
  research/tools/auto/auto_size.sh research/tools/corner/fullstack_bands.sh research/tools/eventgraph/fullstack_dump.sh \
  research/tools/eventgraph/gensim_dump.sh research/data/speed/gen/vcd
git diff --cached --binary 0db540a73b > "$OUT"
git diff --cached --stat 0db540a73b | tail -3
rm -f $GIT_INDEX_FILE
