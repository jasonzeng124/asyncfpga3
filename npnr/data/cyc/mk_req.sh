#!/bin/bash
# mk_req.sh BODY NAME CWSHA: npnr/cluster/requests/NAME_a.sh (tasks 1-24: seeds 1-2) and NAME_b.sh (25-48: seeds 3-4)
cd "$(dirname "$0")/../../.."; B=$1; N=$2; S=$3; [ ${#S} = 16 ] && [ -f "$B" ] || { echo "usage: BODY NAME CWSHA"; exit 1; }
for p in a b; do off=$([ $p = a ] && echo 0 || echo 24)
  { echo '#!/bin/bash'; echo '#CLUSTER array=1-24 cores=2 mem=16G time=720'
    echo "# ${N}_$p (npnr): part $p, tasks $((off + 1))-$((off + 24)) of 48. Design and prediction: npnr/data/cyc/README.md."
    echo "# The body is $B with tc/cw's sha filled."
    sed -e "s/CWSHA/$S/g" -e "s/^OFF=0$/OFF=$off/" "$B"; } > npnr/cluster/requests/${N}_$p.sh
  bash -n npnr/cluster/requests/${N}_$p.sh || exit 1
done; grep -c "^OFF=24" npnr/cluster/requests/${N}_b.sh
