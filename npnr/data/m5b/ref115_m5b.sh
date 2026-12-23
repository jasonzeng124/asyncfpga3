#!/usr/bin/env bash
# ref115_m5b.sh WORKER JOBFILE -- ref_m5b.sh at research a3cb05fa07 (A115; runs/m5b/res115), out runs/m5b/ref115: corner_audit.py (both bands) + merge_rules.py
# (runs/m5b/res), with the flow's environment (size_step.sh's at f095e385ee + the lane's CA_BENCHCAP=1 CA_CELL_BAND=m36
# CA_PAD_STALL_PS=10 AUTO_GUARD_E=0.90,1.10), CA_JOBS=1, nice 10, on the subset fixed in PREDICT.txt.  The xray SDF of
# each round is made again by xray_delay.py at f095e385ee from the round's nextpnr.sdf + routed.json (the steps deleted
# theirs); its arcs.tsv is compared with the round's (xray_fastmax changes no value).  Jobs from jobs.txt, taken in
# order by any number of workers (flock).  Out: runs/m5b/ref/<id>/{seed1/pnr, rule_0.20, rule_0.31, rule, time_*.txt}.
set -u
W=$1; D=$HOME/dev2/proj/afpga-npnr; R=${REF_RES:-$D/runs/m5b/res115}; O=${REF_OUT:-$D/runs/m5b/ref115}; J=$(readlink -f "$2")   # REF_RES / REF_OUT: another research tree (R1: runs/m5b/resR1, runs/m5b/refR1)
mkdir -p "$O"; . ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 PYTHONDONTWRITEBYTECODE=1
tc=$(readlink -f $HOME/dev2/lib/fpgatoolchain)
log() { echo "$(date -u +%FT%TZ) w$W $*" >> "$O/ref.log"; }
take() { flock "$O/.lock" bash -c 'n=$(cat "$1/.next" 2>/dev/null || echo 0); l=$(sed -n "$((n+1))p" "$2"); [ -n "$l" ] && echo $((n+1)) > "$1/.next"; echo "$l"' _ "$O" "$J"; }
while :; do
  line=$(take); [ -z "$line" ] && break
  set -- $line; id=$1 src=${2/#\~/$HOME} kind=$3     # kind: round (a sizer round dir: nextpnr.sdf, routed.json, sizes.vh) | seed1 (a ready seed1 dir)
  c=$O/$id; rm -rf "$c"; mkdir -p "$c/seed1/pnr"
  if [ "$kind" = round ]; then
    ln -s "$src/routed.json" "$c/seed1/pnr/soak_routed.json"; cp "$src/sizes.vh" "$c/seed1/pnr/sizes.vh"
    PYTHONPATH=$tc/openxc7-src/prjxray nice -n 10 python3 "$R/cells/gls/fid/xray_delay.py" --routed "$src/routed.json" \
      --sdf "$src/nextpnr.sdf" --out "$c/seed1/pnr/soak_xray.sdf" --arcs "$c/arcs.tsv" > "$c/xray.log" 2>&1 \
      || { log "$id xray_delay FAILED"; continue; }
    if cmp -s "$c/arcs.tsv" "$src/arcs.tsv"; then log "$id arcs.tsv SAME as the round's"; else log "$id arcs.tsv DIFFERS from the round's"; fi
  else
    ln -s "$src/pnr/soak_routed.json" "$c/seed1/pnr/soak_routed.json"; cp "$src/pnr/sizes.vh" "$c/seed1/pnr/sizes.vh"
    ln -s "$(readlink -f "$src/pnr/soak_xray.sdf")" "$c/seed1/pnr/soak_xray.sdf"
  fi
  for b in 0.20 0.31; do
    log "$id band $b start"
    env BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 \
      BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 \
      CA_PAD_STALL_PS=10 CA_JOBS=1 \
      /usr/bin/time -f "wall %e user %U sys %S maxrss_kb %M" -o "$c/time_$b.txt" \
      nice -n 10 python3 "$R/research/tools/corner_audit.py" "$c/seed1" --prefix bridge_i.udut. --band $b \
        --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out "$c/rule_$b" > "$c/ca_$b.txt" 2>&1 < /dev/null
    log "$id band $b rc $?: $(tail -1 "$c/time_$b.txt") $(grep -m1 'verdict:' "$c/rule_$b/report.txt" 2>/dev/null | cut -c1-150)"
  done
  python3 "$R/research/tools/auto/merge_rules.py" "$c/rule" "$c/rule_0.20" "$c/rule_0.31" > "$c/merge.txt" 2>&1
  printf 'name %s\nrun_root %s\nreference_tree %s\nbands 0.20 0.31\n' "$id" "$c" "$R" > "$c/knobs.txt"
  log "$id done: merged rows $(tail -n +2 "$c/rule/negative_sized.tsv" | grep -c .)"
done
log "worker done"
