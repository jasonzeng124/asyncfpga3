#!/usr/bin/env bash
# scgen.sh TREE MODE GEN SEED PREFIX -- formal A110: writes kernel PREFIX<SEED> (GEN = gen.py or gen_w.py, mode s) into
# TREE/kernels/ and runs samecond.sh TREE MODE on it (one frontend run; prints samecond.sh's line, prefixed by GEN).
set -u
T=$1; M=$2; G=$3; S=$4; P=$5; K=$P$S; HERE=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$T/kernels/$K" && python3 "$HERE/$G" "$S" s "$K" > "$T/kernels/$K/$K.c"
printf '#ifndef GX_H\n#define GX_H\ntypedef int in_int_t;\nint %s(in_int_t p, in_int_t q);\n#endif\n' "$K" > "$T/kernels/$K/$K.h"
echo "$G $(FE_UNROLL_N=${FE_UNROLL_N:-1} bash "$HERE/samecond.sh" "$T" "$M" "$K")"
