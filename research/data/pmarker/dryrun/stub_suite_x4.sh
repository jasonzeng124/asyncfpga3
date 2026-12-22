#!/bin/bash
# STUB for a dry run of pm_ab.sh (research 2026-12-22): for f in u4:x4 p8:p8   <- the line pm_ab.sh greps
K=$1; S=$2; mkdir -p "$RUNS/suite/${K}_$S"
{ echo "status=STUB kernel=$K seed=$S"
  echo "head $(git rev-parse --short HEAD) | $(git log -1 --format=%s | cut -c1-70)"
  echo "pmark.py $([ -f research/tools/auto/pmark.py ] && echo present || echo absent); auto_size $(md5sum < research/tools/auto/auto_size.sh | cut -c1-8)"
  echo "build/frontend/$K $(md5sum < build/frontend/$K/comp/handshake_transformed.mlir | cut -c1-8)"
  for f in u4 p8; do [ -f cloud/fixtures/frontend_$f/$K/comp/handshake_transformed.mlir ] && echo "cloud $f $(md5sum < cloud/fixtures/frontend_$f/$K/comp/handshake_transformed.mlir | cut -c1-8)"; done
  echo "vec $(md5sum < research/data/suite/vec/$K.hex 2>/dev/null | cut -c1-8)"; } > "$RUNS/suite/${K}_$S/result.txt"
