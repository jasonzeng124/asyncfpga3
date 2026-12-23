#!/usr/bin/env bash
# rtl1.sh TREE SEED VEC.hex -- one scalar kernel gx<SEED> (gen.py mode s) through TREE's bdc/frontend.sh with
# FE_EXITMERGE=1 (TREE: a scratch worktree of claude/research with fe_exitmerge.patch applied and dynamatic -> the
# Dynamatic build; extra env such as FE_UNROLL_N or FE_EXITMERGE_NEG passes through), then bdc/simcheck.py --c-oracle on
# VEC.hex (bdc's Verilog, zero-delay RTL sim; expected values from the C via gcc -O1 -fwrapv; testbench bound 400 us).
# Prints: SEED VERDICT :: the 4h line. VERDICT: PASS / FAIL / NOMERGE (nothing rewritten: not simmed) / ERR-<step>.
# Writes kernels/gx<SEED>/ and build/frontend/gx<SEED>/ in TREE (scratch; never committed).
set -u
T=$1; S=$2; V=$3; K=gx$S; HERE=$(cd "$(dirname "$0")" && pwd)
cd "$T" || exit 2
mkdir -p kernels/$K && python3 "$HERE/${GEN:-gen.py}" "$S" s $K > kernels/$K/$K.c
printf '#ifndef GX_H\n#define GX_H\ntypedef int in_int_t;\nint %s(in_int_t p, in_int_t q);\n#endif\n' $K > kernels/$K/$K.h
FE_EXITMERGE=1 bash bdc/frontend.sh $K > build/fe_$K.log 2>&1 || { echo "$S ERR-frontend :: $(grep -m1 FAILED build/fe_$K.log)"; exit 0; }
line=$(grep '^fe_exitmerge:' build/fe_$K.log | tail -1)
case "$line" in *"given one exit"*) ;; *) echo "$S NOMERGE :: $line"; exit 0;; esac
python3 bdc/simcheck.py build/frontend/$K/comp/handshake_transformed.mlir --c-oracle --vecfile "$V" --timeout-us 400 > build/sc_$K.log 2>&1
rc=$?
why=$(grep -o 'FAIL ([^)]*)[^:]*\|FAIL vector [0-9]*\|COMPILE FAIL' build/sc_$K.log | head -1)
if grep -q "^PASS " build/sc_$K.log && [ $rc = 0 ]; then echo "$S PASS :: $line"; else echo "$S FAIL(rc=$rc; $why) :: $line"; fi
