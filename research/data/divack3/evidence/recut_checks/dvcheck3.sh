#!/bin/bash
# dvcheck3.sh NAME PNR BAND (VARS = subset of rc_on rc_off head v2_on; default all): auto_size.sh rule()'s corner_audit command (the flow's knobs, guards 0.90/1.10, CA_FAST,
# CA_JOBS=1) on one routed design (PNR = a ca/seed1/pnr dir), four ways, each in its own fresh seed1 (pnr linked):
#   rc_on  = divack_recut.patch's corner_audit (over gates), ACKCUT on, CA_DEBUG_FOREIGN (the cut's reasons)
#   rc_off = the same, CA_ACKCUT=0
#   head   = HEAD 63b6bca298's corner_audit (gates, no divack)
#   v2_on  = divack.patch v2's corner_audit (before gates; /tmp/bot/runs/divack_wt2)
RC=/tmp/bot/tmp/heldab/run/d17/runs/wt_dv3; HD=/tmp/bot/tmp/heldab/pw; V2=/tmp/bot/runs/divack_wt2
N=$1 P=$2 B=${3:-0.31}; O=/tmp/bot/tmp/heldab/dv/$N; mkdir -p $O; export TMPDIR=/tmp/bot/tmp/heldab
run() { local tag=$1 T=$2; shift 2; rm -rf $O/$tag; mkdir -p $O/$tag/ca/seed1; ln -sfn $P $O/$tag/ca/seed1/pnr
  local t0=$(date +%s)
  ( cd $O/$tag && env "$@" BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 \
    BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_JOBS=1 \
    python3 $T/research/tools/corner_audit.py ca/seed1 --prefix bridge_i.udut. --band $B --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' \
      --guard-lo 0.90 --guard-hi 1.10 --out $O/$tag/rule > $O/$tag.txt 2>&1 )
  echo "$tag rc=$? $(( $(date +%s) - t0 )) s $(date -u +%H:%M:%SZ)" >> $O/done.txt; }
rm -f $O/done.txt $O/dbg_on.txt
for v in ${VARS:-rc_on rc_off head v2_on}; do case $v in rc_on) run rc_on $RC CA_DEBUG_FOREIGN=$O/dbg_on.txt;; rc_off) run rc_off $RC CA_ACKCUT=0;; head) run head $HD;; v2_on) run v2_on $V2;; esac; done
{ echo "# $N: pnr=$P band=$B ($(date -u +%FT%TZ)); route md5s: $(md5sum $P/*.json 2>/dev/null | cut -c1-8 | tr '\n' ' ')"
  cat $O/done.txt
  echo "== ACKCUT reasons (rc_on, CA_DEBUG_FOREIGN):"; grep -h "^ACKCUT" $O/dbg_on.txt 2>/dev/null | sed 's/ at [^:]*:/:/' | sort | uniq -c | sort -rn | head -12
  echo "== proposal lines:"; for t in ${VARS:-rc_on rc_off head v2_on}; do echo "$t: $(grep -h '^proposal' $O/$t.txt)"; done
  for pr in "rc_on v2_on" "rc_off head" "rc_on rc_off"; do set -- $pr; [ -d $O/$1/rule ] && [ -d $O/$2/rule ] || continue
    for f in lines.tsv negative_sized.tsv; do echo "== $f: $1 vs $2"; diff $O/$1/rule/$f $O/$2/rule/$f && echo "IDENTICAL"; done; done
} > $O/summary.txt
