#!/usr/bin/env bash
# build_m6.sh [m6|m6c] -- nextpnr-xilinx from runs/m6/npnr (branch npnr-m6) into build/V with build/dev's configuration
# (build/build-variant.sh's cmake line; -j3, nice 10), then the shadow toolchain tc/V (as scratch/rcsz/mk_tc_rcsz.sh).
# m6: the flow build (the in-process round at full precision, canonical orders); m6c: the harness build
# (-DRULEC_PY_COMPAT=ON: the Python's roundings and CPython's orders, for the port check against the Python step).
set -euo pipefail
V=${1:-m6}; case $V in m6) X=OFF;; m6c) X=ON;; *) echo "build_m6.sh: m6 or m6c" >&2; exit 2;; esac
D=$HOME/dev2/proj/afpga-npnr; SRC=$D/runs/m6/npnr; B=$D/build/$V; T=$D/tc/$V
mkdir -p "$B"
[ -f "$B/CMakeCache.txt" ] || nice -n 10 cmake -S "$SRC" -B "$B" -G "Unix Makefiles" -DARCH=xilinx -DBUILD_GUI=OFF \
  -DBUILD_HEAP=ON -DBUILD_PYTHON=ON -DBUILD_TESTS=OFF -DUSE_OPENMP=ON -DSERIALIZE_CHIPDB=ON -DEXTERNAL_CHIPDB=OFF \
  -DSTATIC_BUILD=OFF -DPython3_EXECUTABLE=/usr/bin/python3.12 -DPython3_LIBRARY=/usr/lib/x86_64-linux-gnu/libpython3.12.so \
  -DCMAKE_INSTALL_PREFIX=$T/openxc7 -DRULEC_PY_COMPAT=$X > "$B/cmake.log" 2>&1
nice -n 10 cmake -S "$SRC" -B "$B" -DRULEC_PY_COMPAT=$X >> "$B/cmake.log" 2>&1
nice -n 10 make -C "$B" -j${JOBS:-3} nextpnr-xilinx > "$B/make.log" 2>&1
I=$(readlink -f $HOME/dev2/lib/fpgatoolchain)
rm -rf "$T"; mkdir -p "$T/openxc7/bin"
for f in "$I"/*; do [ "$(basename "$f")" = openxc7 ] || ln -s "$f" "$T/"; done
for f in "$I"/openxc7/* "$I"/openxc7/.patches.sha; do
  case "$(basename "$f")" in bin|export.sh) ;; *) ln -s "$f" "$T/openxc7/";; esac; done
sed "s|$I|$T|g" "$I/openxc7/export.sh" > "$T/openxc7/export.sh"
for f in "$I"/openxc7/bin/*; do [ "$(basename "$f")" = nextpnr-xilinx ] || ln -s "$f" "$T/openxc7/bin/"; done
cp "$B/nextpnr-xilinx" "$T/openxc7/bin/nextpnr-xilinx"
sha256sum "$T/openxc7/bin/nextpnr-xilinx"
