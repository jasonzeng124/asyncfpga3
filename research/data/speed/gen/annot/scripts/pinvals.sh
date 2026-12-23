#!/bin/bash
# pinvals.sh -- the pin38 values of the worktree's content (held base + gen_annot), on a scratch index (no commit)
WT=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_annot/wt; cd $WT
export GIT_INDEX_FILE=/tmp/bot/tmp/gen_annot/idx_pin
git read-tree 189dc84e8b7b9654690d2b2299ee3af234338ac3
git add -A research/data/speed/gen research/tools/dyn38 research/tools/eventgraph research/tools/dyn38c cells
T=$(git write-tree)
F="research/data/speed/gen/gen_sim.py research/data/speed/gen/netparse.py research/data/speed/gen/ext.py research/data/speed/gen/rt.c research/data/speed/gen/rt_ext.c research/data/speed/gen/bench.c research/data/speed/gen/bench_dyn.c research/tools/eventgraph/gensim.sh research/data/speed/gen/annot_gate.py"
echo "tree $T"
echo "PIN38_DYN38 $(git rev-parse $T:research/tools/dyn38)"
echo "PIN38_GLS $(git rev-parse $T:cells/gls)"
echo "PIN38_GEN $(for f in $F; do git rev-parse -q --verify $T:$f || echo missing:$f; done | sha1sum | cut -c1-16)"
echo "eventgraph $(git rev-parse $T:research/tools/eventgraph) (base $(git rev-parse 189dc84e8b7b9654690d2b2299ee3af234338ac3:research/tools/eventgraph))"
rm -f $GIT_INDEX_FILE
