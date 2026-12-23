#!/bin/bash
# probe_all.sh: the verify re-timing of the stand-in SET route (dv3_m50 corner SDF at 0.31) at a few factors on UDIVUI0's chain,
# old / new / neg_cafast trees forked (CA_FAST=1, as main() runs it) and new fresh (CA_FAST=0)
cd /tmp/bot/t270/divack3; SDF=runs/dv3_m50/old/rule_0.31/soak.sdf; L=bridge_i.udut.udivui0.udly
E="TMPDIR=/tmp/bot/t270/divack3/tmp BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36"
F="1.0010949 1.0021898 1.0109488 0.95 1.05 0"
env $E CA_FAST=1 timeout 3000 python3 scripts/scale_probe.py trees/old fork $SDF $L runs/probe/old_fork $F > runs/probe/old_fork.txt 2>&1
env $E CA_FAST=1 CA_SCALE_EXACT=1 timeout 3000 python3 scripts/scale_probe.py trees/new fork $SDF $L runs/probe/new_fork $F > runs/probe/new_fork.txt 2>&1
env $E CA_SCALE_EXACT=1 timeout 3000 python3 scripts/scale_probe.py trees/new fresh $SDF $L runs/probe/new_fresh 1.0010949 0.95 > runs/probe/new_fresh.txt 2>&1
env $E CA_FAST=1 CA_SCALE_EXACT=1 timeout 3000 python3 scripts/scale_probe.py trees/neg_cafast fork $SDF $L runs/probe/negcafast_fork $F > runs/probe/negcafast_fork.txt 2>&1
echo done
