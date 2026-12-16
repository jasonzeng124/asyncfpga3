#!/usr/bin/env bash
# emitcheck.sh -- bdc's deps rule (bdc/emit.py _check_deps_on_chain) on the force-mc fixtures (build/forcemc/, from
# survey.sh), in the bench's mode (--no-top --host-mem) twice: plain, and as flow v18 emits (bdc/auto.py first, the
# flow's BDC_ knobs); then byte-identity of every build/frontend fixture against HEAD's bdc/ (the rule only refuses).
set -uo pipefail
W=$(cd "$(dirname "$0")/../../.." && pwd); cd "$W"
T=${EMITCHECK_TMP:-/tmp/bot/mo_emitcheck}; rm -rf "$T"; mkdir -p "$T/head" "$T/out"
FLOWENV="BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2"
one() {  # name mlir tag env...
  local n=$1 f=$2 tag=$3; shift 3
  ( env "$@" python3 bdc/emit.py "$f" --no-top --host-mem -o "$T/out/${n}_$tag.v" ) > "$T/out/${n}_$tag.log" 2>&1
  local rc=$?
  if [ $rc = 0 ]; then echo "EMITS $(grep -c '^emit: deps:' "$T/out/${n}_$tag.log") deps-ok $(grep -oE 'BDC_[A-Z_]+: [^:]*: (no latch|per-block join kept)' "$T/out/${n}_$tag.log" | sort -u | wc -l) knob-refusals"
  else echo "REFUSED: $(tail -1 "$T/out/${n}_$tag.log" | sed 's/^.*Error: //' | cut -c1-600)"; fi
}
for n in $(awk 'NR>1{print $1}' research/data/suite/dyn/forcemc.tsv); do
  F=build/forcemc/$n/handshake_transformed.mlir
  python3 bdc/auto.py "$F" "$T/out/${n}_auto.mlir" > "$T/out/${n}_auto.log" 2>&1 || echo "$n AUTO FAILED"
  echo "$n | plain: $(one $n $F plain X=1) | flow: $(one $n $T/out/${n}_auto.mlir flow $FLOWENV)"
done
# byte-identity on the default fixtures (no deps in any of them)
git archive HEAD bdc | tar -x -C "$T/head"
ls build/frontend | xargs -P 16 -I{} sh -c '
  f=build/frontend/{}/comp/handshake_transformed.mlir; [ -f $f ] || exit 0
  python3 '"$T"'/head/bdc/emit.py $f --no-top --host-mem -o '"$T"'/out/{}_H.v > /dev/null 2>&1; a=$?
  python3 bdc/emit.py $f --no-top --host-mem -o '"$T"'/out/{}_N.v > /dev/null 2>&1; b=$?
  if [ $a != $b ]; then echo "{} DIFF-RC $a $b"; elif [ $a = 0 ] && ! cmp -s '"$T"'/out/{}_H.v '"$T"'/out/{}_N.v; then echo "{} DIFF-V"; else echo "{} same rc=$a"; fi' > "$T/ident.txt"
echo "byte-identity, build/frontend x --no-top --host-mem: $(grep -c ' same rc=0' $T/ident.txt) identical, $(grep -c ' same rc=[^0]' $T/ident.txt) refused by both, $(grep -c DIFF $T/ident.txt) differ: $(grep DIFF $T/ident.txt | tr '\n' ' ')"
