#!/bin/bash
# scan.sh LIST OUT -- bdc/frontend.sh with fe_prefetch.patch applied and FE_PREFETCH=1 (steps 1-8, x2 form) on every kernel
# of LIST (one name per line: the 125 kernels of research/data/ifconv/scan_out.txt = cloud/fixtures/frontend's 111 + the
# suite's kernels.txt + the validation's), in one scratch tree from HEAD's bdc + kernels; per kernel one line: the
# frontend's rc and step 4g's LAST line (the final pass, after any 4d fallback). Needs Dynamatic's build (DYN).
L=$(readlink -f "$1"); O=$(readlink -f "$2" 2>/dev/null || echo "$2")
R=$(cd "$(dirname "$0")/../../.." && pwd)
DYN=$(readlink -f "${DYN:-/tmp/bot/repo/dynamatic}")
W=${TMPDIR:-/tmp}/pf_scan; rm -rf "$W"; mkdir -p "$W"; git -C "$R" archive HEAD bdc kernels | tar -x -C "$W"; ln -s "$DYN" "$W/dynamatic"
cd "$W" && git apply -p1 "$R/research/data/prefetch/fe_prefetch.patch" || { echo "PATCH-FAILED"; exit 1; }
: > "$O"
while read -r K; do
  [ -n "$K" ] || continue
  FE_PREFETCH=1 bash bdc/frontend.sh "$K" > "log_$K.txt" 2>&1; rc=$?
  l=$(grep -h '^fe_prefetch' "log_$K.txt" | tail -1)
  echo "$K rc=$rc :: ${l:-(step 4g not reached: $(tail -1 "log_$K.txt" | cut -c1-120))}" >> "$O"
  rm -rf "build/frontend/$K"
done < "$L"
echo done >> "$O"
