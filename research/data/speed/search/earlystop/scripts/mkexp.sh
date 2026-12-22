#!/bin/bash
# mkexp.sh K OUT: edge_task.sh step 2 (the C oracle through suite_one.sh's case table), in the earlystop worktree.
R=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/earlystop/wt; K=$1
CASE=$(sed -n '/^case \$K in$/,/^esac$/p' "$R/research/tools/suite/suite_one.sh")
V=""; OC=""
read -r V OC <<< "$(eval "$CASE"; echo "$V ${OR// /@}")"; OC=${OC//@/ }
head -1 "$R/$V" | grep -q '^// benchvec' && { echo "benchvec: needs oracle_mem.sh"; exit 1; }
( cd "$R" && $OC < "$V" ) > "$2" 2> "$2.err"; echo "rc=$? V=$V OC=$OC lines $(grep -c . "$2") vs $(grep -c . "$R/$V")"
