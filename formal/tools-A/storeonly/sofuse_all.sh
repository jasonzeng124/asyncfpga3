#!/usr/bin/env bash
# sofuse_all.sh RESEARCH_TREE OUTDIR [JOBS] -- formal A111: bdc/auto.py on every handshake fixture under the tree's
# cloud/fixtures/frontend* and research/data/*/fixtures* (flow v30's bdc ENV, as research's em_land.sh), then
# sofuse.py on all of them with BDC_AUTO=1 in both forms (f: no host port; h: BDC_HOST_MEM=1). Prints sofuse's lines.
set -u
T=$(cd "$1" && pwd); O=$2; J=${3:-8}; HERE=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$O"
for v in $(compgen -e | grep '^BDC_'); do unset "$v"; done
export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1
find "$T"/cloud/fixtures/frontend* "$T"/research/data/*/fixtures* -name handshake_transformed.mlir 2>/dev/null | sort > "$O/inputs.txt"
while read -r f; do
  t=$(echo "${f#$T/}" | sed 's|/comp/handshake_transformed.mlir||; s|[/]|_|g')
  echo "$f $t"
done < "$O/inputs.txt" | xargs -P "$J" -n 2 sh -c 'cd "'"$T"'/bdc" && python3 auto.py "$0" "'"$O"'/$1.mlir" > "'"$O"'/$1.auto.log" 2>&1 || rm -f "'"$O"'/$1.mlir"'
ls "$O"/*.mlir | sed 's|.*/||; s|\.mlir$||' | while read -r t; do echo "$O/$t.mlir:$t"; done > "$O/args.txt"
BDC_AUTO=1 python3 "$HERE/sofuse.py" "$T" $(cat "$O/args.txt") 2>/dev/null | sed 's/^/f /'
BDC_AUTO=1 BDC_HOST_MEM=1 python3 "$HERE/sofuse.py" "$T" $(cat "$O/args.txt") 2>/dev/null | sed 's/^/h /'
