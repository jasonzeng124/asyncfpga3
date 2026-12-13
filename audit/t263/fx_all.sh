#!/usr/bin/env bash
# T263: rebuild T262's fixtures (all kernels of audit/t262/kernels.py incl. fuzz2_kernels.py, form x2, plain + fmc) in a
# fresh job: oracle (gen.py), then the frontend (fe.sh) at research HEAD (frontend code unchanged since c27d149049).
T=/tmp/bot/repo/audit/t262; export W=${W:-/tmp/bot/t262} RS=${RS:-/tmp/bot/rs}; P=${P:-14}
mkdir -p $W; cd $T; [ -e $RS/dynamatic ] || ln -s /home/afpga/dynamatic $RS/dynamatic   # the cluster's Dynamatic build
python3 $T/gen.py $RS $W 2 > $W/gen.log 2>&1 || { echo GEN-FAILED; tail -3 $W/gen.log; exit 1; }
ks=$(python3 -c "import sys; sys.path.insert(0,'$T'); from kernels import K; print(' '.join(K))")
for k in $ks; do echo $k; done | xargs -P $P -I{} bash $T/fe.sh {} x2 > $W/fe_all.txt 2>&1
echo "FXDONE $(ls $W/fx | wc -l) fixtures" >> $W/fe_all.txt
