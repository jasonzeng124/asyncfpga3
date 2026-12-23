#!/bin/bash
# run_row.sh ROUTES_TSV N TAG -- rebuild row N of a dynbuf routes file with my worktree (8cce4be25e + the 9 dynsta
# patches, set md5 b52ce8af1757), the farm's env (npnr_a21, XRAY_DB_ORDER=1, U 3 %, hold U 0), SDF-only GLS cut,
# KEEP_BUILD=1 so the fasm / routed json / SDF stay. Modeled on audit/t272/a4/scripts/run_st.sh.
set -u
RT=$1; N=$2; TAG=$3
T=${TREE:-/tmp/bot/t272/h/rs}; cd $T
NT=$SHARED/research_tc/npnr_a21
[ "$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = e5015ac1c00ecc25 ] || { echo "wrong nextpnr"; exit 1; }
IFS=$'\t' read -r _ K S F FR MF ENV REF _ _ < <(grep -v '^#' "$RT" | awk -F'\t' -v n="$N" '$1 == n')
[ -n "${K:-}" ] || { echo "no row $N"; exit 1; }
mkdir -p research/data/dynbuf/m
grep -F "  ./$FR/$K/" research/data/dynbuf/fronts_manifest.sha256 | sed "s|  \./$FR/|  ./|" > "$MF.$TAG"
MF=$MF.$TAG
export TC=$NT NP_WANT=e5015ac1c00ecc25 XRAY_DB_ORDER=1 DYNSTA_U_FRAC=0.03 DYNSTA_HOLD_U_PS=0 BD_NPNR_REQUIRE=a21 DYN38_J=${J:-2} KEEP_BUILD=1
unset NEXTPNR_ROUTER_CRITW NEXTPNR_ASYNC_PREDICT DYN38_ABC9 XRAY_DSP_REG DYNSTA_FULL_GLS DYNSTA_GLS_CHECK
O=/tmp/bot/t272/h/runs/$TAG
export TMPDIR=/tmp/bot/t272/h/tmp/$TAG; mkdir -p $TMPDIR $O
/usr/bin/time -v nice research/tools/static/dynsta_route.sh "$K" "$S" "$F" "$FR" "$MF" "$ENV" "$O/out" > "$O/run.log" 2>&1
echo "rc=$? $TAG $K $F $FR $ENV"; cat "$O/out/result.txt"
