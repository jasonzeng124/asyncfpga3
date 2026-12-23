#!/bin/bash
# census.sh REPO OUT.tsv : per fixture (kernel, form), emit under flow v32/v33's bdc env, count muxes.
REPO=$1; OUTF=$2
cd "$REPO" || exit 2
: > "$OUTF"
for fx in cloud/fixtures/frontend/*/comp/handshake_transformed.mlir cloud/fixtures/frontend_u4/*/comp/handshake_transformed.mlir cloud/fixtures/frontend_u8/*/comp/handshake_transformed.mlir cloud/fixtures/frontend_p8/*/comp/handshake_transformed.mlir research/data/validation/fixtures/frontend*/*/comp/handshake_transformed.mlir; do
  [ -f "$fx" ] || continue
  k=$(echo "$fx" | awk -F/ '{print $(NF-2)}'); d=$(echo "$fx" | awk -F/ '{print $(NF-3)}')
  case "$fx" in research/data/validation/*) src=val;; *) src=cloud;; esac
  form=x2; case $d in frontend_u4) form=u4;; frontend_u8) form=u8;; frontend_p8) form=p8;; frontend_*) form=${d#frontend_};; esac
  W=$(mktemp -d /tmp/bot/tmp/sel/em.XXXXXX)
  ( for v in $(compgen -e | grep '^BDC_'); do unset "$v"; done
    export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 \
      BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1
    python3 bdc/auto.py "$fx" "$W/auto.mlir" > "$W/log" 2>&1 \
      && BDC_AUTO=1 python3 bdc/emit.py "$W/auto.mlir" --no-top -o "$W/kernel.v" >> "$W/log" 2>&1 )
  if [ -s "$W/kernel.v" ]; then
    md5=$(tail -n +2 "$W/kernel.v" | md5sum | cut -c1-8)
    m2=$(grep -c '^    bd_mux #(' "$W/kernel.v")
    ff=$(grep '^    bd_mux #(' "$W/kernel.v" | grep -c 'FASTFALL(1)')
    mn=$(grep -oE '^    bdc_muxn[0-9]+_[0-9]+ ' "$W/kernel.v" | sed -E 's/ *bdc_muxn([0-9]+)_.*/\1/' | sort | uniq -c | awk '{printf "%sx%s,", $1, $2}')
    nmn=$(grep -cE '^    bdc_muxn[0-9]+_[0-9]+ ' "$W/kernel.v")
    nin=$(grep -oE '^    bdc_muxn[0-9]+_[0-9]+ ' "$W/kernel.v" | sed -E 's/ *bdc_muxn([0-9]+)_.*/\1/' | awk '{s+=$1} END {print s+0}')
    leg=$(grep -cE 'uleg[0-9]' "$W/kernel.v")
    insts=$(grep -oE '^    (bd_mux|bdc_muxn[0-9]+_[0-9]+) #\(.*\) (u[a-z0-9_]+) \(' "$W/kernel.v" | awk '{print $NF=="(" ? $(NF-1) : $NF}' | tr '\n' ',' )
    printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$k" "$form" "$src" "$md5" "$m2" "$ff" "$nmn" "${mn:--}" "$((m2*2+nin))" "${insts:--}" >> "$OUTF"
  else
    printf '%s\t%s\t%s\tFAIL\t-\t-\t-\t-\t-\t-\n' "$k" "$form" "$src" >> "$OUTF"
  fi
  rm -rf "$W"
done
