#!/usr/bin/env bash
# emitident.sh -- BDC_MEM_BANK unset is byte-identical (and set, on every fixture without a four-accessor controller): every cloud/fixtures/frontend fixture (+ research/data/bank/image_resize_x2.mlir)
# emitted by HEAD's bdc/ and by this tree's, --no-top --host-mem, plain and as the flow emits (bdc/auto.py first, flow
# v21's BDC_ knobs), and flowbank: as flow, this tree's with BDC_MEM_BANK=1 (only image_resize_x2 may differ). Prints one count line per mode; the per-fixture lines go to $T/ident_*.txt.
set -uo pipefail
W=$(cd "$(dirname "$0")/../../.." && pwd); cd "$W"
T=${T:-/tmp/bot/ts/emitident_bank}; rm -rf "$T"; mkdir -p "$T/head" "$T/out"
git archive HEAD bdc | tar -x -C "$T/head"
FLOWENV="BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2"
{ for d in cloud/fixtures/frontend/*/; do n=$(basename $d); f=$d/comp/handshake_transformed.mlir; [ -f $f ] && echo "$n $f"; done
  echo "image_resize_x2 research/data/bank/image_resize_x2.mlir"; } > "$T/list.txt"
export T FLOWENV
cmpone() {  # name mlir mode
  local n=$1 f=$2 m=$3 e="X=1" a b x="X=1"
  if [ $m = flowbank ]; then x="BDC_MEM_BANK=1"; fi
  if [ $m != plain ]; then e=$FLOWENV; python3 "$T/head/bdc/auto.py" "$f" "$T/out/${n}_auto.mlir" > /dev/null 2>&1 || { echo "$n AUTO-FAILED"; return; }; f=$T/out/${n}_auto.mlir; fi
  env $e python3 "$T/head/bdc/emit.py" "$f" --no-top --host-mem -o "$T/out/${n}_${m}_H.v" > /dev/null 2>&1; a=$?
  env $e $x python3 bdc/emit.py "$f" --no-top --host-mem -o "$T/out/${n}_${m}_N.v" > /dev/null 2>&1; b=$?
  if [ $a != $b ]; then echo "$n DIFF-RC $a $b"; elif [ $a = 0 ] && ! cmp -s "$T/out/${n}_${m}_H.v" "$T/out/${n}_${m}_N.v"; then echo "$n DIFF-V"; else echo "$n same rc=$a"; fi; }
export -f cmpone
for m in plain flow flowbank; do
  xargs -P 12 -L 1 bash -c 'cmpone "$0" "$1" '$m < "$T/list.txt" | sort > "$T/ident_$m.txt"
  echo "$m: $(grep -c ' same rc=0' $T/ident_$m.txt) identical, $(grep -c ' same rc=[^0]' $T/ident_$m.txt) refused by both, $(grep -c 'DIFF\|AUTO-FAILED' $T/ident_$m.txt) differ / auto failed: $(grep 'DIFF\|AUTO-FAILED' $T/ident_$m.txt | tr '\n' ' ')"
done
