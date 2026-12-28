#!/bin/bash
# census_one.sh TAG MLIR OUTROOT: emit one fixture three ways (HEAD bdc knob unset; patched bdc knob unset; patched
# bdc BDC_SEL_RST=1) with the flow's emission env (u8b_v30 / vbuild ENV, BDC_AUTO=1) after the proved-rewrite memo.
TAG=$1; IN=$2; OR=$3
WD=$SHARED/helpers/idxreset; R=/tmp/bot/repo
O=$OR/$TAG; mkdir -p "$O"
export BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 \
  BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1
unset BDC_SEL_RST BDC_LINK_RST
im=$(md5sum < "$IN" | cut -c1-32)
row=$(awk -F'\t' -v m="$im" '$1 == m' $R/research/data/validation/autorw/cache_val.tsv | head -1)
FX=$IN; rw=nomemo
if [ -n "$row" ]; then
  IFS=$'\t' read -r _ _ pv of om fc <<< "$row"
  if [ "$pv" != none ]; then FX=$R/$of; rw=$pv; else rw=none; fi
fi
echo "$TAG $IN md5 $im rw $rw" > "$O/info.txt"
python3 $WD/wt/bdc/auto.py "$FX" "$O/auto.mlir" > "$O/auto.log" 2>&1 || { echo "AUTOFAIL" >> "$O/info.txt"; exit 0; }
python3 $WD/headbdc/bdc/emit.py "$O/auto.mlir" --no-top -o "$O/head.v" > "$O/head.log" 2>&1 || echo "HEADFAIL" >> "$O/info.txt"
python3 $WD/wt/bdc/emit.py "$O/auto.mlir" --no-top -o "$O/off.v" > "$O/off.log" 2>&1 || echo "OFFFAIL" >> "$O/info.txt"
BDC_SEL_RST=1 python3 $WD/wt/bdc/emit.py "$O/auto.mlir" --no-top -o "$O/on.v" > "$O/on.log" 2>&1 || echo "ONFAIL" >> "$O/info.txt"
cmp -s "$O/head.v" "$O/off.v" && echo "OFF=HEAD" >> "$O/info.txt" || echo "OFF!=HEAD" >> "$O/info.txt"
cmp -s "$O/off.v" "$O/on.v" && echo "ON=OFF" >> "$O/info.txt" || echo "ON!=OFF" >> "$O/info.txt"
grep -h "BDC_SEL_RST" "$O/on.log" >> "$O/info.txt"
