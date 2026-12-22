#!/bin/bash
# mk_ab.sh CWSHA: np_cw_a.sh (tasks 1-24: seeds 1-2) and np_cw_b.sh (25-48: seeds 3-4) from ab_body.draft
cd "$(dirname "$0")/../../.."; S=$1; [ ${#S} = 16 ] || { echo "CWSHA: 16 hex"; exit 1; }
for p in a b; do off=$([ $p = a ] && echo 0 || echo 24)
  { echo '#!/bin/bash'; echo '#CLUSTER array=1-24 cores=2 mem=16G time=720'
    echo "# np_cw_$p (npnr): part $p of the cycle-weight farm A/B, tasks $((off + 1))-$((off + 24)) of 48. Prediction and design:"
    echo "# npnr/data/cyc/README.md (\"Farm A/B\"). The body is npnr/data/cyc/ab_body.draft with tc/cw's sha filled."
    sed -e "s/CWSHA/$S/g" -e "s/^OFF=0$/OFF=$off/" npnr/data/cyc/ab_body.draft; } > npnr/cluster/requests/np_cw_$p.sh
done; grep -c "$S" npnr/cluster/requests/np_cw_[ab].sh
