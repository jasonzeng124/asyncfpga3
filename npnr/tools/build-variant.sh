#!/usr/bin/env bash
# npnr/tools/build-variant.sh VARIANT [GIT-REF]: build nextpnr-xilinx from the npnr worktree (or a ref of it) into
# build/VARIANT with the installed native build's configuration, then make the shadow toolchain tc/VARIANT.
set -euo pipefail
V=$1; REF=${2:-}
D=$HOME/dev2/proj/afpga-npnr
SRC=$D/nextpnr
if [ -n "$REF" ]; then
  SRC=$D/build/src-$V
  rm -rf "$SRC"; mkdir -p "$SRC"
  git -C $D/nextpnr archive "$REF" | tar -x -C "$SRC"
fi
B=$D/build/$V
mkdir -p "$B"
cd "$B"
nice -n 10 cmake -S "$SRC" -B "$B" -G "Unix Makefiles" -DARCH=xilinx -DBUILD_GUI=OFF -DBUILD_HEAP=ON -DBUILD_PYTHON=ON \
  -DBUILD_TESTS=OFF -DUSE_OPENMP=ON -DSERIALIZE_CHIPDB=ON -DEXTERNAL_CHIPDB=OFF -DSTATIC_BUILD=OFF \
  -DPython3_EXECUTABLE=/usr/bin/python3.12 -DPython3_LIBRARY=/usr/lib/x86_64-linux-gnu/libpython3.12.so \
  -DCMAKE_INSTALL_PREFIX=$D/tc/$V/openxc7
nice -n 10 make -j4 nextpnr-xilinx
# shadow toolchain: the installed layout as symlinks, our binary in place of nextpnr-xilinx
I=$(readlink -f $HOME/dev2/lib/fpgatoolchain)
T=$D/tc/$V
rm -rf "$T"; mkdir -p "$T/openxc7/bin"
for f in "$I"/*; do [ "$(basename "$f")" = openxc7 ] || ln -s "$f" "$T/"; done
for f in "$I"/openxc7/* "$I"/openxc7/.patches.sha; do
  case "$(basename "$f")" in bin|export.sh) ;; *) ln -s "$f" "$T/openxc7/";; esac; done
# export.sh hard-codes the installed toolchain's paths (TC, PATH); lane2.sh sources it, so a symlink would put the
# installed nextpnr back on PATH and TC: write ours with this toolchain's path instead
sed "s|$I|$T|g" "$I/openxc7/export.sh" > "$T/openxc7/export.sh"
for f in "$I"/openxc7/bin/*; do [ "$(basename "$f")" = nextpnr-xilinx ] || ln -s "$f" "$T/openxc7/bin/"; done
cp "$B/nextpnr-xilinx" "$T/openxc7/bin/nextpnr-xilinx"
sha256sum "$T/openxc7/bin/nextpnr-xilinx"
echo "built $V"
