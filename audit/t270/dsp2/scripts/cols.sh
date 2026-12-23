#!/bin/bash
# cols.sh SDF NETLIST OUTDIR [extra dyn_sta args]: dynsta_cols.sh's runs on a given SDF + netlist (patched dyn_sta)
X=$1; N=$2; O=$3; shift 3; mkdir -p $O
STA=/tmp/bot/t270/dsp2/wt/research/tools/suite/dyn_sta.py
GC=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30
RC=CARRY4=0.482,SELMUX2_1=0.431,SLICE_FFX=1,RAMB18E1_RAMB18E1=1,DSP48E1_DSP48E1=0.31
p() { grep -oP '(?<=period_ps )\S+' "$1" | head -1; }
python3 /tmp/bot/t270/dsp2/dyn_sta.orig.py "$X" --band 0.2305 --cell $GC --paths 0 > $O/orig_meas.txt 2>/dev/null &
python3 $STA "$X" --netlist $N --band 0.2305 --cell $GC --dsp off --paths 0 "$@" > $O/meas_old.txt 2>/dev/null &
python3 $STA "$X" --netlist $N --band 0.2305 --cell $GC --paths 3 "$@" > $O/meas.txt 2>/dev/null &
python3 $STA "$X" --netlist $N --band 0.2305 --cell $GC --dsp-setup max --paths 3 "$@" > $O/meas_dmax.txt 2>/dev/null &
wait
python3 $STA "$X" --netlist $N --band 0.31 --cell $RC --setup-add RAMB18E1_RAMB18E1=400 --paths 1 "$@" > $O/rule.txt 2>/dev/null &
python3 $STA "$X" --netlist $N --band 1 --dsp off --paths 0 "$@" > $O/smax_old.txt 2>/dev/null &
python3 $STA "$X" --netlist $N --band 1 --paths 1 "$@" > $O/smax.txt 2>/dev/null &
python3 $STA "$X" --netlist $N --signoff slow --paths 1 "$@" > $O/so_slow.txt 2>/dev/null &
wait
for f in orig_meas meas_old meas meas_dmax rule smax_old smax so_slow; do printf '%s\t%s\t%s\n' $f "$(p $O/$f.txt)" "$(head -1 $O/$f.txt | grep -oP 'launch.*')"; done | tee $O/summary.tsv
