#!/usr/bin/env bash
# rtl1.sh TREE SEED VEC.hex -- one scalar kernel gk<SEED> (gen.py mode s) through TREE's bdc/frontend.sh (TREE: a
# scratch worktree of claude/research with ifconv.patch applied and dynamatic -> the Dynamatic build), then
# bdc/simcheck.py --c-oracle on VEC.hex (bdc's emitted Verilog, zero-delay RTL sim, expected values from the C via
# gcc -O1 -fwrapv; the testbench bound raised to 400 us of simulated time: 32 vectors of a 20-pattern kernel took
# 45.8 us, over the default 40). Prints: SEED VERDICT :: the 4f line. VERDICT: PASS / FAIL / NOCONV (nothing converted: not simmed) /
# ERR-<step>. Writes kernels/gk<SEED>/ and build/frontend/gk<SEED>/ in TREE (scratch; never committed).
set -u
T=$1; S=$2; V=$3; K=gk$S; HERE=$(cd "$(dirname "$0")" && pwd)
cd "$T" || exit 2
mkdir -p kernels/$K && python3 "$HERE/gen.py" "$S" 0 s $K > kernels/$K/$K.c
printf '#ifndef GK_H\n#define GK_H\ntypedef int in_int_t;\nint %s(in_int_t p, in_int_t q);\n#endif\n' $K > kernels/$K/$K.h
bash bdc/frontend.sh $K > build/fe_$K.log 2>&1 || { echo "$S ERR-frontend"; exit 0; }
line=$(grep '^fe_ifconv:' build/fe_$K.log | head -1)
case "$line" in *"pattern(s) converted"*) ;; *) echo "$S NOCONV :: $line"; exit 0;; esac
python3 bdc/simcheck.py build/frontend/$K/comp/handshake_transformed.mlir --c-oracle --vecfile "$V" --timeout-us 400 > build/sc_$K.log 2>&1
rc=$?
why=$(grep -o 'FAIL ([^)]*)[^:]*\|FAIL vector [0-9]*\|COMPILE FAIL' build/sc_$K.log | head -1)
if grep -q "^PASS " build/sc_$K.log && [ $rc = 0 ]; then echo "$S PASS :: $line"; else echo "$S FAIL(rc=$rc; $why) :: $line"; fi
