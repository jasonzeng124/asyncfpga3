#!/bin/bash
# valslow2 usqrt s1 r1 band 0.20: USELECT7 156 -> 60 links (f = 16825/44104). Old verify bumped it to 61, the fix keeps 60.
# Re-time the proposal's scale on the corner SDF with old / new (fork) and new (fresh) and print uselect7's A rows.
cd /tmp/bot/t270/divack3
until grep -q done runs/probe/us_all.log 2>/dev/null; do sleep 10; done
D=runs/sr/valslow2_bq_usqrt_s1_bq_usqrt_1_r1
BANDS=0.20 KEEP_SDF=1 scripts/ca_round.sh old $D $D/keep
SDF=$D/keep/rule_0.20/soak.sdf; L=bridge_i.udut.uselect7.udly
E="TMPDIR=/tmp/bot/t270/divack3/tmp BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36"
F="0.381484 0.387924"
env $E CA_FAST=1 timeout 3000 python3 scripts/scale_probe.py trees/old fork $SDF $L runs/probe/vs2_old_fork $F > runs/probe/vs2_old_fork.txt 2>&1
env $E CA_FAST=1 CA_SCALE_EXACT=1 timeout 3000 python3 scripts/scale_probe.py trees/new fork $SDF $L runs/probe/vs2_new_fork $F > runs/probe/vs2_new_fork.txt 2>&1
env $E CA_SCALE_EXACT=1 timeout 3000 python3 scripts/scale_probe.py trees/new fresh $SDF $L runs/probe/vs2_new_fresh $F > runs/probe/vs2_new_fresh.txt 2>&1
echo done
