#!/bin/bash
# snapgraphs.sh WORKTREE DEST -- every 60 s copy the worktree's flow event graphs (su_* / u4_*, incl. _fold) to DEST,
# so the flow's own clean-up cannot lose them; exits when WORKTREE/../done_<name> appears.
W=$1; D=$2; mkdir -p "$D"
while [ ! -f "$D/STOP" ]; do
  for g in "$W"/research/data/eventgraph/graphs/su_* "$W"/research/data/eventgraph/graphs/u4_*; do
    [ -f "$g/check.txt" ] && [ -f "$g/arcs.tsv" ] && rsync -a "$g" "$D/" 2>/dev/null
  done
  sleep 60
done
