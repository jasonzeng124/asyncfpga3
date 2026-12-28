#!/bin/bash
# e2e_rule.sh DIR [EXTRA_ENV...]: auto_size.sh rule()'s corner_audit command at band 0.31 on DIR/seed1 (the flow's knobs)
D=$1; shift
R=$SHARED/helpers/divack3/wt
env TMPDIR=/tmp/bot/tmp/divack3 CA_JOBS=1 CA_CELL_BAND=m36 CA_BENCHCAP=1 CA_PAD_STALL_PS=10 BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 \
  PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 "$@" \
  python3 $R/research/tools/corner_audit.py $D/seed1 --prefix bridge_i.udut. --band 0.31 --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' \
  --guard-lo 0.90 --guard-hi 1.10 --out $D/rule_0.31 > $D/ca_0.31.txt 2>&1
echo "exit $?" >> $D/ca_0.31.txt
