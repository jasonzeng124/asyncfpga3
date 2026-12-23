#!/usr/bin/env bash
# srcchk_v34b.sh -- the farm request's source path, checked locally (as v34's runs/v34/srcchk): upstream bfdeaf7c (git
# archive from the local nextpnr repository) + repo/patches/nextpnr-xilinx-*.patch in np_build_v34b.sh's order + the
# v34b patch must give npnr-v34b's tree, file for file (diff -r).  Out: runs/v34b/srcchk/{src,ref,diff.txt}.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/v34b/srcchk; P=$D/repo/patches; NP=$D/repo/npnr/patches/v34b/npnr-async-timing.patch
rm -rf "$O"; mkdir -p "$O/src" "$O/ref"
git -C "$D/nextpnr" archive bfdeaf7c4d674b683bc12c6b90473db7d2061f73 | tar -x -C "$O/src"
cd "$O/src"
for p in lut-pinmap dsp-constpins dsp-areg rloc-group lut-perm-sink place-weight ff-timing pybindings; do
  f=$P/nextpnr-xilinx-$p.patch; [ -f "$f" ] || continue
  git apply --whitespace=nowarn "$f" || { echo "PATCH FAILED: $p"; exit 1; }
done
for f in "$P"/nextpnr-xilinx-*.patch; do
  b=$(basename "$f" .patch); b=${b#nextpnr-xilinx-}
  case " lut-pinmap dsp-constpins dsp-areg rloc-group lut-perm-sink place-weight ff-timing pybindings " in
    *" $b "*) ;; *) git apply --whitespace=nowarn "$f" || { echo "PATCH FAILED: $b"; exit 1; };;
  esac
done
git apply --whitespace=nowarn "$NP" || { echo "npnr patch FAILED"; exit 1; }
git -C "$D/runs/v34b/npnr" archive npnr-v34b | tar -x -C "$O/ref"
diff -r "$O/src" "$O/ref" > "$O/diff.txt" 2>&1; rc=$?
echo "srcchk: diff -r rc $rc, $(find "$O/ref" -type f | wc -l) files in npnr-v34b's tree, $(grep -c . "$O/diff.txt") diff line(s)"
