#!/usr/bin/env bash
# run_one.sh LABEL TREE KERNEL [ENV=VAL ...]: runs TREE/bdc/frontend.sh KERNEL with the env given (and nothing else set
# by us), copies the comp dir to flow/out/LABEL_KERNEL, prints one summary line.
LABEL=$1 TREE=$2 K=$3; shift 3
A=/tmp/bot/t270/a110
O=$A/flow/out/${LABEL}_$K; rm -rf "$O"; mkdir -p "$O"
( cd "$TREE" && env -u FE_EXITMERGE -u FE_EXITMERGE_A110 -u FE_UNROLL_N "$@" timeout 900 bash bdc/frontend.sh "$K" ) > "$O/log.txt" 2>&1; rc=$?
cp -r "$TREE/build/frontend/$K/comp/." "$O/" 2>/dev/null
hs=$( [ -f "$O/handshake_transformed.mlir" ] && md5sum < "$O/handshake_transformed.mlir" | cut -c1-8 || echo none)
sc=$( [ -f "$O/cf_mem_interface_marked.mlir" ] && { python3 -I $A/checker/samecond_check.landed.py "$O/cf_mem_interface_marked.mlir" >/dev/null; echo $?; } || echo -)
mx=$( [ -f "$O/handshake.mlir" ] && python3 -I $A/lower/muxside.py "$O/handshake.mlir" | grep -o 'hits=[0-9]*' || echo -)
em=$( [ -f "$O/exitmerge.txt" ] && cut -c1-90 "$O/exitmerge.txt" | head -1 || echo "(no exitmerge.txt)")
fb=$(grep -c "compiling again without 4h" "$O/log.txt")
printf '%-10s %-14s rc=%-3s hs=%s samecond_rc=%s muxside_%s fallback_msgs=%s | %s | %s\n' "$LABEL" "$K" "$rc" "$hs" "$sc" "$mx" "$fb" "$*" "$em"
