#!/bin/bash
# scan_v2.sh TREE LANE KLIST OUTDIR [ENV...] -- (exitwide helper 2026-12-22) every kernel of KLIST through TREE's
# bdc/frontend.sh with the given environment (x2 form, the flow's own path incl. 4d's fallback), one line per kernel:
# rc, md5 of comp/handshake_transformed.mlir, md5 of comp/clang.opt.ll less its line 1 (the ModuleID line names
# fe_exitmerge's temp dir), cond_br count, step 4h's own line. The final IR and handshake are kept in OUTDIR/LANE/K/.
# TREE: a scratch tree with HEAD's bdc + kernels (+ the patch under test), dynamatic linked (as scan.sh's).
T=$1; LANE=$2; KL=$3; O=$4; shift 4
mkdir -p "$O/$LANE"; cd "$T" || exit 1
while read -r K; do
  env "$@" bash bdc/frontend.sh "$K" > "$O/$LANE/log_$K.txt" 2>&1; rc=$?
  C=build/frontend/$K/comp; H=$C/handshake_transformed.mlir
  if [ -s "$H" ]; then hm=$(md5sum < $H | cut -c1-8); im=$(tail -n +2 $C/clang.opt.ll | md5sum | cut -c1-8); nb=$(grep -c ' = cond_br ' $H)
    mkdir -p "$O/$LANE/$K"; cp $H $C/clang.opt.ll "$O/$LANE/$K/"; else hm=none; im=none; nb=-; fi
  l=$(tail -1 $C/exitmerge.txt 2>/dev/null); [ -n "$l" ] || l="(no 4h line)"
  printf '%s\trc=%s\ths=%s\tir=%s\tcond_br=%s\t%s\n' "$K" "$rc" "$hm" "$im" "$nb" "$l"
  rm -rf build/frontend/$K
done < "$KL" > "$O/$LANE.tsv"
echo "$LANE done $(date -u +%H:%M:%S)" >> "$O/$LANE.tsv.done"
