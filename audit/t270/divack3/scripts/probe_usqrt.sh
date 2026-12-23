#!/bin/bash
# fork vs fresh exactness of CA_SCALE_EXACT on a bigger route (usqrt corpus r1, band 0.31, ~89 constraints); and neg_cafast
cd /tmp/bot/t270/divack3
BANDS=0.31 KEEP_SDF=1 scripts/ca_round.sh old corpus/usqrt_s1_x2_r1 runs/usqrt_r1/keep
SDF=runs/usqrt_r1/keep/rule_0.31/soak.sdf; L=bridge_i.udut.uselect3.udly
E="TMPDIR=/tmp/bot/t270/divack3/tmp BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36"
F="1.0061 0.4 0.97"
env $E CA_FAST=1 CA_SCALE_EXACT=1 timeout 3000 python3 scripts/scale_probe.py trees/new fork $SDF $L runs/probe/us_new_fork $F > runs/probe/us_new_fork.txt 2>&1
env $E CA_SCALE_EXACT=1 timeout 3000 python3 scripts/scale_probe.py trees/new fresh $SDF $L runs/probe/us_new_fresh $F > runs/probe/us_new_fresh.txt 2>&1
env $E CA_FAST=1 CA_SCALE_EXACT=1 timeout 3000 python3 scripts/scale_probe.py trees/neg_cafast fork $SDF $L runs/probe/us_negcafast_fork $F > runs/probe/us_negcafast_fork.txt 2>&1
echo done
