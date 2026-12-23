#!/bin/bash
# probe_prime.sh: amscan prime s1 r1 band 0.31: UDIVUI0 (138 links, D 39092 ps) proposed 594 by today's code, 595 by the fix.
# D_new(594) = 98372, D_new(595) = 98502 (lines.tsv). Re-time UDIVUI0 alone at f = D_new(m)/D for m = 594, 595 on the corner
# SDF, old (fork) / new (fork) / new (fresh), and print its A rows.
cd /tmp/bot/t270/divack3
D=runs/sr/amscan_bq_prime_1_r1
BANDS=0.31 KEEP_SDF=1 scripts/ca_round.sh old $D $D/keep
SDF=$D/keep/rule_0.31/soak.sdf; L=bridge_i.udut.udivui0.udly
E="TMPDIR=/tmp/bot/t270/divack3/tmp BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36"
F="$(python3 -c 'print(98372/39092, 98502/39092)')"
mkdir -p runs/probe
env $E CA_FAST=1 timeout 3000 python3 scripts/scale_probe.py trees/old fork $SDF $L runs/probe/prime_old_fork $F > runs/probe/prime_old_fork.txt 2>&1
env $E CA_FAST=1 CA_SCALE_EXACT=1 timeout 3000 python3 scripts/scale_probe.py trees/new fork $SDF $L runs/probe/prime_new_fork $F > runs/probe/prime_new_fork.txt 2>&1
env $E CA_SCALE_EXACT=1 timeout 3000 python3 scripts/scale_probe.py trees/new fresh $SDF $L runs/probe/prime_new_fresh $F > runs/probe/prime_new_fresh.txt 2>&1
rm -f $SDF
echo "probe_prime done $(date -u +%T)"
