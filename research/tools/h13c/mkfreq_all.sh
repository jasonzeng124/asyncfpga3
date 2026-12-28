#!/bin/bash
# mkfreq_all.sh -- header-execution counts (freq_vec.csv format) on OUR fixture of every in_best kernel, from the suite
# vectors (research/tools/dynbuf/mkfreq.py); compared with the Dynamatic pick's milp_in file of the same front.
H=/tmp/bot/tmp/h13c; W=/tmp/bot/tmp/wt_h13c; SH=/orcd/scratch/orcd/012/zjason/afpga/shared
mkdir -p $H/freq_all
python3 - <<'PY' > $H/freq_all/rows.txt
import csv, os
W='/tmp/bot/tmp/wt_h13c'
VR=W+'/research/data/validation/fixtures'; VK=set(os.listdir(VR+'/frontend'))
for r in csv.DictReader(open(W+'/research/data/v34/table_v341b/kernel_table.tsv'), delimiter='\t'):
    if r.get('in_best') != 'True': continue
    k, f = r['kernel'], r['ours_form']
    suf = {'x2': '', 'u4': '_u4', 'x4': '_u4', 'u8': '_u8', 'p8': '_p8'}[f]
    root = (VR if k in VK else W + '/cloud/fixtures') + '/frontend' + suf
    print(k, f, root, ('front_val' if k in VK else 'front') + suf)
PY
while read -r K F ROOT FR; do
  VEC=$SH/dyn38/$FR/$K/vec.hex; [ -s $VEC ] || VEC=$W/research/data/suite/vec/$K.hex
  O=$H/freq_all/$K@$FR.csv
  ( cd $W && timeout 900 python3 research/tools/dynbuf/mkfreq.py $K $ROOT $O $VEC ) > $H/freq_all/$K.log 2>&1
  M=$SH/dyn38/milp_in/$K@$FR/freq_vec.csv
  if [ ! -s $O ]; then v=FAILED; elif [ -s $M ]; then cmp -s $O $M && v=IDENTICAL || v=DIFFERS; else v=no-milp_in; fi
  echo "$K $F $FR $v $(head -1 $H/freq_all/$K.log | cut -c1-100)"
done < $H/freq_all/rows.txt > $H/freq_all/summary.txt
