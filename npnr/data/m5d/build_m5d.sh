#!/usr/bin/env bash
# build_m5d.sh [m5d|m5dc] -- M5d: nextpnr-xilinx from runs/m5d/npnr (branch npnr-m5d) into the NEW build dirs build/m5d
# (the flow build) or build/m5dc (the harness build, -DRULEC_PY_COMPAT=ON), with build/dev's configuration (build_m5b.sh's
# cmake line; -j2, nice 10), then the shadow toolchain tc/V (tc/m5b's symlink layout: every file of the installed toolchain
# linked, nextpnr-xilinx copied from the build).  Prints the binary's sha256.
set -euo pipefail
V=${1:-m5d}; case $V in m5d) X=OFF;; m5dc) X=ON;; *) echo "build_m5d.sh: m5d or m5dc" >&2; exit 2;; esac
D=$HOME/dev2/proj/afpga-npnr; SRC=$D/runs/m5d/npnr; B=$D/build/$V; T=$D/tc/$V
mkdir -p "$B"
[ -f "$B/CMakeCache.txt" ] || nice -n 10 cmake -S "$SRC" -B "$B" -G "Unix Makefiles" -DARCH=xilinx -DBUILD_GUI=OFF \
  -DBUILD_HEAP=ON -DBUILD_PYTHON=ON -DBUILD_TESTS=OFF -DUSE_OPENMP=ON -DSERIALIZE_CHIPDB=ON -DEXTERNAL_CHIPDB=OFF \
  -DSTATIC_BUILD=OFF -DPython3_EXECUTABLE=/usr/bin/python3.12 -DPython3_LIBRARY=/usr/lib/x86_64-linux-gnu/libpython3.12.so \
  -DCMAKE_INSTALL_PREFIX=$T/openxc7 -DRULEC_PY_COMPAT=$X > "$B/cmake.log" 2>&1
nice -n 10 cmake -S "$SRC" -B "$B" -DRULEC_PY_COMPAT=$X >> "$B/cmake.log" 2>&1
nice -n 10 make -C "$B" -j${J:-2} nextpnr-xilinx > "$B/make.log" 2>&1
I=$(readlink -f $HOME/dev2/lib/fpgatoolchain)
rm -rf "$T"; mkdir -p "$T/openxc7/bin"
for f in "$I"/*; do [ "$(basename "$f")" = openxc7 ] || ln -s "$f" "$T/"; done
for f in "$I"/openxc7/* "$I"/openxc7/.patches.sha; do
  case "$(basename "$f")" in bin|export.sh) ;; *) ln -s "$f" "$T/openxc7/";; esac; done
sed "s|$I|$T|g" "$I/openxc7/export.sh" > "$T/openxc7/export.sh"
for f in "$I"/openxc7/bin/*; do [ "$(basename "$f")" = nextpnr-xilinx ] || ln -s "$f" "$T/openxc7/bin/"; done
cp "$B/nextpnr-xilinx" "$T/openxc7/bin/nextpnr-xilinx"
sha256sum "$T/openxc7/bin/nextpnr-xilinx"
