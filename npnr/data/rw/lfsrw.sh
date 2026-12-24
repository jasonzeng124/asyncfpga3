#!/usr/bin/env bash
# lfsrw.sh -- rw check 2 on lfsrfind x2 s1 iteration 1 (umux3 is a bdc_muxn, 3 bd_mux): rounds 1-3 of the a21 lane
# (runs/lfsr/a21/sizer/rN; r4's round dir is gone) replayed at the patched tree with scratch/rw/rprw.sh (research's
# size_step.sh, its commands through so_dump.py, rulec_round_compat, rulec_round, rulec_size --signoff both ways), the
# same round-common dip / race inputs as scratch/lfsr's py_rN; then rprows.sh (rows, family W) and scratch/lfsr/rp_cmp.py.
# Waits for the negative controls (runs/rw/neg.log, 2 lines) so CPUs 6-7 are not over-subscribed.  Log runs/rw/lfsr.log.
set -u
N=$HOME/dev2/proj/afpga-npnr; S=$N/scratch/rw; O=$N/runs/rw; L=$N/runs/lfsr
. ~/.venvs/afpga/bin/activate; export PYTHONDONTWRITEBYTECODE=1
while [ "$(grep -c ' done ' $O/neg.log 2>/dev/null)" -lt 2 ]; do sleep 30; done
bash $S/rprw.sh py_r1 1 $L/a21/sizer/r1 - - - >> $O/lfsr.log 2>&1
bash $S/rprw.sh py_r2 2 $L/a21/sizer/r2 - $L/snapa/001_dip.tsv - >> $O/lfsr.log 2>&1
bash $S/rprw.sh py_r3 3 $L/a21/sizer/r3 - $L/snapa/001_dip.tsv - >> $O/lfsr.log 2>&1
for i in 1 2 3; do
  bash $S/rprows.sh py_r$i > $O/rp/rows_py_r$i.txt 2>&1
  python3 $N/scratch/lfsr/rp_cmp.py $O/rp/py_r$i $i $L/a21/sizer/r$i > $O/rp/cmp_py_r$i.txt 2>&1
  echo "py_r$i: rows $(grep -c 'RESULT SAME' $O/rp/rows_py_r$i.txt) RESULT SAME / $(grep -c 'RESULT' $O/rp/rows_py_r$i.txt); W: $(grep '^W ' $O/rp/rows_py_r$i.txt | awk '{s=s" "$4"/"$7} END{print s}'); rp_cmp DIFFER lines $(grep -c DIFFER $O/rp/cmp_py_r$i.txt)" >> $O/lfsr.log
  find $O/rp/py_r$i -name 'signoff_m*.sdf' -delete 2>/dev/null
done
echo "#### lfsr done" >> $O/lfsr.log
