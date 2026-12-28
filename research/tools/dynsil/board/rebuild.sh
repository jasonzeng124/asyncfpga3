#!/usr/bin/env bash
# rebuild.sh SEED OUT -- for the board agent: (1) check the COMMITTED bitstream research/data/dynsil/board/sS/dynb_top.bit
# against the md5 of the bits the GLS was run on (from the sync word on: bitmd5.py; research/data/dynsil/board/sS/md5.txt)
# -> "BIT OK seed S"; (2) re-route the seed from the COMMITTED Verilog (research/data/dynsil/board/src/: board_wrap.py's
# dynb_top.v + Dynamatic's exported collatz, hw.mlir md5 in src/hw_mlir_md5.txt; no Dynamatic needed) with route.sh
# (cells/verify/toolchain.sh first; nextpnr --seed SEED --freq 250, dyn_route.sh's flags) and check that its FASM and
# bitstream are the same -> "REBUILD OK seed S". Exit 0 iff both; 1 if the committed bit is not the GLS'd one; 2 if the
# rebuild failed or differs (then the committed bit, if BIT OK, is still the right file to program -- say so).
set -uo pipefail
S=$1; mkdir -p "$2"; O=$(cd "$2" && pwd)
R=$(cd "$(dirname "$0")/../../../.." && pwd); BD=$R/research/tools/dynsil/board; DD=$R/research/data/dynsil/board
want_f=$(grep -oP '^fasm\s+\K\S+' "$DD/s$S/md5.txt"); want_b=$(grep -oP '^bit_from_sync\s+\K\S+' "$DD/s$S/md5.txt")
cb=$(python3 "$BD/bitmd5.py" "$DD/s$S/dynb_top.bit" | cut -d' ' -f1)
if [ "$cb" = "$want_b" ]; then echo "BIT OK seed $S: research/data/dynsil/board/s$S/dynb_top.bit = the GLS'd bits ($cb)"
else echo "BIT MISMATCH seed $S: committed bit $cb, GLS'd $want_b -- do not program it"; exit 1; fi
"$BD/route.sh" "$DD/src" "$O" "$S" > "$O/rebuild.log" 2>&1 || { echo "REBUILD FAILED seed $S: $(tail -2 "$O/rebuild.log")"; exit 2; }
gf=$(md5sum < "$O/dynb_top.fasm" | cut -c1-32); gb=$(python3 "$BD/bitmd5.py" "$O/dynb_top.bit" | cut -d' ' -f1)
echo "seed $S: rebuilt fasm $gf bit $gb; recorded fasm $want_f bit $want_b; $(head -1 "$O/toolchain.txt")"
if [ "$gf" = "$want_f" ] && [ "$gb" = "$want_b" ]; then
  echo "REBUILD OK seed $S: fasm $gf bit $gb (= the GLS'd route)"
else
  echo "REBUILD MISMATCH seed $S: the rebuild is not the GLS'd route (the committed bit is: program that one)"; exit 2
fi
