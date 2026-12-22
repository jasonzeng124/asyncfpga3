#!/usr/bin/env bash
# ubchk.sh SEED T WORKDIR -- formal A110: the generator's C (gen_w.py, or $GEN) under gcc -fsanitize=undefined on
# harness.c's first T inputs; prints "SEED OK" or "SEED UB <first report>" (the C must be UB-free for the expected
# values to mean anything).
set -u
HERE=$(cd "$(dirname "$0")" && pwd); S=$1; T=$2; W=$3/u$S; mkdir -p "$W"; cd "$W" || exit 2
python3 "$HERE/${GEN:-gen_w.py}" "$S" > K.c
gcc -O0 -w -fsanitize=undefined -fno-sanitize-recover=all K.c "$HERE/harness.c" -o k 2> cc.err || { echo "$S CC $(head -c 200 cc.err)"; exit 0; }
./k "$S" "$T" > /dev/null 2> run.err; rc=$?
if [ $rc = 0 ] && ! grep -q "runtime error" run.err; then cd .. && rm -rf "$W"; echo "$S OK"; else echo "$S UB rc=$rc $(grep -m1 'runtime error' run.err | cut -c1-200)"; fi
