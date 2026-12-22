#!/bin/bash
# rerun_ca.sh NAME ROUND_DIR SPEC -- rerun the flow's sizing rule (corner_audit.py, as research/tools/inplace/size_step.sh
# runs it) on the FINAL in-place sizer round of an earlier rebuild of a shipped route (its routed.json, nextpnr.sdf,
# sizes.vh), twice per corner: as the flow ran it ("ctl", must reproduce the round's own lines.tsv) and with
# CA_MUX_PEERS=0 ("nom": rule A'm off, the old behaviour) -> the size each line would get without A'm.  Read only on
# ROUND_DIR; writes $WD/rerun/NAME/.  The rule's code: the worktree $WD/wt (HEAD of claude/research, never edited).
# CA_DEBUG_FOREIGN logs every A' / A'm launch's margin (diagnosis only; no effect on sizes).  2 cores at most.
# MODES (default "ctl nom"): which of the two to run.  SEQ=1: the corners one after the other (1 core).
set -uo pipefail
NAME=$1; RD=$2; SPEC=$3
WD=${WD:-$SHARED/helpers/amscan}; R=$WD/wt; O=$WD/rerun/$NAME; TC=${TC:-$SHARED/research_tc/npnr_a18}
export TMPDIR=$WD/tmp
mkdir -p "$O/seed1/pnr"
XE=$(sed -n 's/^ENV=//p' "$R/$SPEC" | head -1)
echo "rerun_ca $NAME $RD $SPEC $(date -u +%FT%TZ) head $(git -C $R rev-parse --short HEAD) TC $TC" > "$O/provenance.txt"
echo "ENV $XE" >> "$O/provenance.txt"
if [ ! -s "$O/xray.sdf" ]; then
  PYTHONPATH=$TC/openxc7-src/prjxray python3 "$R/cells/gls/fid/xray_delay.py" --routed "$RD/routed.json" \
    --sdf "$RD/nextpnr.sdf" --out "$O/xray.sdf" --arcs "$O/arcs.tsv" > "$O/xray.log" 2>&1 || { echo "xray_delay FAILED"; exit 1; }
fi
ln -sf "$O/xray.sdf" "$O/seed1/pnr/soak_xray.sdf"; ln -sf "$RD/routed.json" "$O/seed1/pnr/soak_routed.json"
cp "$RD/sizes.vh" "$O/seed1/pnr/sizes.vh"
GE=""; AG=$(echo "$XE" | tr ' ' '\n' | sed -n 's/^AUTO_GUARD_E=//p'); [ -n "$AG" ] && GE="--guard-lo ${AG%,*} --guard-hi ${AG#*,}"
for mode in ${MODES:-ctl nom}; do
  for c in 0.20 0.31; do
    [ -s "$O/${mode}_$c/lines.tsv" ] && continue
    MP=""; [ $mode = nom ] && MP="CA_MUX_PEERS=0"
    rm -f "$O/foreign_${mode}_$c.txt"
    ( env $XE CA_JOBS=1 $MP CA_DEBUG_FOREIGN="$O/foreign_${mode}_$c.txt" \
      BD_SKEW_MUXN=${BD_SKEW_MUXN-1} BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 \
      PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
      python3 "$R/research/tools/corner_audit.py" "$O/seed1" --prefix bridge_i.udut. \
        --band "$c" --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' $GE --out "$O/${mode}_$c" > "$O/ca_${mode}_$c.txt" 2>&1
    echo "$mode $c rc=$? $(date -u +%T)" >> "$O/provenance.txt"
    rm -f "$O/${mode}_$c/soak.sdf" "$O/${mode}_$c/soak_routed.json" ) &
    [ "${SEQ:-0}" = 1 ] && wait      # SEQ=1: one corner at a time (1 core)
  done
  wait          # the two corners in parallel, one core each (CA_JOBS=1): 2 cores
done
for c in 0.20 0.31; do
  cmp -s "$O/ctl_$c/lines.tsv" "$RD/ca/rule_$c/lines.tsv" && echo "ctl $c lines.tsv == round's" || echo "ctl $c lines.tsv DIFFERS from round's"
done >> "$O/provenance.txt"
rm -f "$O/xray.sdf" "$O/arcs.tsv"
tail -3 "$O/provenance.txt"
