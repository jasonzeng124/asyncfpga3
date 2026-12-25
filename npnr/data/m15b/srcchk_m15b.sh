#!/usr/bin/env bash
# srcchk_m15b.sh -- (m15b copy: runs/m15b/srcchk, the regenerated patch at npnr-m15 06d434c8) srcchk_m15.sh -- (m15pre copy of scratch/m14/srcchk_m14.sh: the m15pre patch, npnr-m15's tree, runs/m15/srcchk) (m14 copy of scratch/m13/srcchk_m13.sh: the m14 patch, npnr-m14's tree, runs/m14/srcchk) (m12 copy of scratch/m11/srcchk_m11.sh) (m11 copy of scratch/m10/srcchk_m10.sh; m10 copy of scratch/v34b/srcchk_v34b.sh) the farm request's source path, checked locally (as v34's runs/v34/srcchk): upstream bfdeaf7c (git
# archive from the local nextpnr repository) + repo/patches/nextpnr-xilinx-*.patch in np_build_m11.sh's order + the
# m10 patch must give npnr-m11's tree, file for file (diff -r).  Out: runs/m12/srcchk/{src,ref,diff.txt}.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m15b/srcchk; P=$D/repo/patches; NP=$D/repo/npnr/patches/m15pre/npnr-async-timing.patch
rm -rf "$O"; mkdir -p "$O/src" "$O/ref"
trap 'rm -rf "$O/src" "$O/ref"' EXIT   # keep only diff.txt (runs/ is capped)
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
git -C "$D/runs/m15/npnr" archive npnr-m15 | tar -x -C "$O/ref"
diff -r "$O/src" "$O/ref" > "$O/diff.txt" 2>&1; rc=$?
echo "srcchk: diff -r rc $rc, $(find "$O/ref" -type f | wc -l) files in npnr-m15's tree, $(grep -c . "$O/diff.txt") diff line(s)"
