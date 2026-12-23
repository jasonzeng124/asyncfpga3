#!/bin/bash
# ca_round.sh VARIANT ROUND_DIR OUT_DIR: corner_audit at bands 0.20 / 0.31 + merge_rules, exactly the corpus knobs.txt env/argv.
# VARIANT: old (unpatched tree), newset (patched tree, CA_SCALE_EXACT=1), newunset (patched tree, knob unset),
#          newset_nofast (patched, CA_SCALE_EXACT=1, CA_FAST=0)
V=$1; RD=$2; O=$3
B=/tmp/bot/t270/divack3
case $V in old) T=$B/trees/old; X="";; newset) T=$B/trees/new; X="CA_SCALE_EXACT=1";; newunset) T=$B/trees/new; X="";;
  newset_nofast) T=$B/trees/new; X="CA_SCALE_EXACT=1 CA_FAST=0";; oldnofast) T=$B/trees/old; X="CA_FAST=0";;
  neg*) T=$B/trees/$V; X="CA_SCALE_EXACT=1";; *) echo bad; exit 2;; esac
mkdir -p "$O"
for band in ${BANDS:-0.20 0.31}; do
  /usr/bin/time -f "wall %e user %U sys %S" -o "$O/time_$band.txt" env TMPDIR=$B/tmp BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 CA_JOBS=1 $X \
    timeout 3000 python3 $T/research/tools/corner_audit.py $RD/in/seed1 --prefix bridge_i.udut. --band $band --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out $O/rule_$band > $O/stdout_$band.txt 2>&1
  echo "rc $?" >> $O/stdout_$band.txt
  [ -n "${KEEP_SDF:-}" ] || rm -f $O/rule_$band/soak.sdf $O/rule_$band/soak_routed.json
done
python3 $T/research/tools/auto/merge_rules.py $O/rule $O/rule_0.20 $O/rule_0.31 > $O/merge.txt 2>&1; echo "rc $?" >> $O/merge.txt
