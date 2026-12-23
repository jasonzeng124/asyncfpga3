#!/usr/bin/env bash
# final_md5.sh LANE_HW_DIR K -- the final route's md5s: sdf, fasm, routed.untrimmed.json raw and without its "creator"
# line (nextpnr's version string, which differs between builds of the same route).
H=$1; B=${2}_bench_gen
echo "sdf $(md5sum < "$H/$B.sdf" | cut -c1-8) fasm $(md5sum < "$H/$B.fasm" | cut -c1-8) routed.untrimmed $(md5sum < "$H/${B}_routed.untrimmed.json" | cut -c1-8) (without creator $(sed '0,/^  "creator": /{s/^  "creator": .*/  "creator": "<nextpnr>",/}' "$H/${B}_routed.untrimmed.json" | md5sum | cut -c1-8))"
