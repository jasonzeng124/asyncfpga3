#!/bin/bash
# dynrun.sh ENGINE PERIOD META [TAG] -- one Dynamatic host run of the fibcall s1 route with sweep38.sh's plusargs.
#   ENGINE: vvp (the 8acc13adfc image run_baked.vvp, as the farm ran it) | gen (gen_sim at 29c8542ff9, merged wire+pin)
#           | genF (gen, -faithful) | cvc (cvcsim built by cvcbuild.sh: my prep of the 8acc13adfc sources)
#           | genX (gen with delays file $GENX_DLY) | vvph / cvch (vvp / CVC from HEAD's cells/gls + research's cvc_prep.py: cvcbuild_head.sh)
#           | cvcn (CVC with the CVC helper's NEWER, uncommitted cvc_prep.py: localparams inlined; snapshot in snap_cvc/)
# Writes $RUNS/ENGINE/pPERIOD_mMETA[TAG].{log,judge,time}; the judge is the 8acc13adfc judge38.py, as sweep38.sh runs it.
set -uo pipefail
E=$1; P=$2; MS=$3; TAG=${4:-}
B=/tmp/bot/t267/bar; W=${W:-$B/dyn/fibcall_s1}; T8=$B/t8; GLSD=${GLSD:-gls}; DR=${DR:-$B/dyn/runs}
GB=${GB:-$B/dyn/genbin}; CB=${CB:-$B/dyn/cvcbin}
NW=$(cat "$W/nwords"); TCM=$(python3 -c "print(max(int(x, 16) for x in open('$W/tcall.hex').read().split()))")
O=$DR/$E; mkdir -p "$O"; L=$O/p${P}_m$MS$TAG.log; M=$O/mem_p${P}_m$MS$TAG; rm -rf "$M"; mkdir -p "$M"
PA="+FCLK_PS=$P +NWORDS=$NW +VECFILE=$W/vec.hex +TCFILE=$W/tcall.hex +TCALL=$TCM +MEMDIR=$W/mem +MEMOUT=$M +META_SEED=$MS +TEND=200000000 ${XPA:-}"
TF="%e wall %U user %S sys %M KB"
case $E in
  vvp)  ( cd "$W/$GLSD" && /usr/bin/time -f "$TF" -o "${L%.log}.time" vvp -n run_baked.vvp $PA > "$L" 2>&1 );;
  gen)  ( cd "$W/$GLSD" && GENSIM_BENCH_SRC=$W/host/dynsil_ps7.v /usr/bin/time -f "$TF" -o "${L%.log}.time" "$GB/gensim" -d "$GB/delays.bin" $PA > "$L" 2>&1 );;
  genF) ( cd "$W/$GLSD" && GENSIM_BENCH_SRC=$W/host/dynsil_ps7.v /usr/bin/time -f "$TF" -o "${L%.log}.time" "$GB/gensim" -d "$GB/delays.bin" -faithful $PA > "$L" 2>&1 );;
  genX) ( cd "$W/$GLSD" && GENSIM_BENCH_SRC=$W/host/dynsil_ps7.v /usr/bin/time -f "$TF" -o "${L%.log}.time" "$GB/gensim" -d "$GENX_DLY" $PA > "$L" 2>&1 );;
  vvph) ( cd "$W/$GLSD" && /usr/bin/time -f "$TF" -o "${L%.log}.time" vvp -n "$B/dyn/vvphead/run_baked.vvp" $PA > "$L" 2>&1 );;
  cvch) CH=${CVCH_DIR:-$B/dyn/cvchead}; ( cd "$CH" && /usr/bin/time -f "$TF" -o "${L%.log}.time" "$CH/cvcsim" $PA > "$L" 2>&1 );;
  cvcn) CN=${CVCN_DIR:-$B/dyn/cvcnew}; ( cd "$CN" && /usr/bin/time -f "$TF" -o "${L%.log}.time" "$CN/cvcsim" $PA > "$L" 2>&1 );;
  cvc)  ( cd "$CB" && /usr/bin/time -f "$TF" -o "${L%.log}.time" "$CB/cvcsim" $PA > "$L" 2>&1 );;
  *) echo "engine?"; exit 2;;
esac
python3 "$T8/research/tools/dyn38/judge38.py" "$L" "$W" "$W/est.txt" --memout "$M" > "${L%.log}.judge" 2>&1
echo "$E p$P m$MS$TAG: $(head -1 "${L%.log}.judge" | grep -oP 'right=\d+.*') | $(cat "${L%.log}.time" | tail -1)"
