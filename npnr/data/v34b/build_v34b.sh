#!/usr/bin/env bash
# build_v34b.sh [v34b|v34bc|v34bt] -- nextpnr-xilinx from runs/v34b/npnr (branch npnr-v34b) into build/V with build/dev's
# configuration (build/build-variant.sh's cmake line, as data/m6/build_m6.sh; -j3, nice 10), then the shadow toolchain
# tc/V (as scratch/rcsz/mk_tc_rcsz.sh).
# v34b: the flow build (full precision, canonical orders, no test hooks); v34bc: the harness build (-DRULEC_PY_COMPAT=ON:
# the Python's roundings and CPython's orders, for the port check against the Python step); v34bt: the test-hook build
# (-DRULEC_PY_COMPAT=ON -DNPNR_TEST_HOOKS=ON: v34bc plus the forced failures, planted errors and diagnostics, read from
# the environment).
set -euo pipefail
V=${1:-v34b}
case $V in v34b) X=OFF; H=OFF;; v34bc) X=ON; H=OFF;; v34bt) X=ON; H=ON;; *) echo "build_v34b.sh: v34b, v34bc or v34bt" >&2; exit 2;; esac
D=$HOME/dev2/proj/afpga-npnr; SRC=$D/runs/v34b/npnr; B=$D/build/$V; T=$D/tc/$V
mkdir -p "$B"
[ -f "$B/CMakeCache.txt" ] || nice -n 10 cmake -S "$SRC" -B "$B" -G "Unix Makefiles" -DARCH=xilinx -DBUILD_GUI=OFF \
  -DBUILD_HEAP=ON -DBUILD_PYTHON=ON -DBUILD_TESTS=OFF -DUSE_OPENMP=ON -DSERIALIZE_CHIPDB=ON -DEXTERNAL_CHIPDB=OFF \
  -DSTATIC_BUILD=OFF -DPython3_EXECUTABLE=/usr/bin/python3.12 -DPython3_LIBRARY=/usr/lib/x86_64-linux-gnu/libpython3.12.so \
  -DCMAKE_INSTALL_PREFIX=$T/openxc7 -DRULEC_PY_COMPAT=$X -DNPNR_TEST_HOOKS=$H > "$B/cmake.log" 2>&1
nice -n 10 cmake -S "$SRC" -B "$B" -DRULEC_PY_COMPAT=$X -DNPNR_TEST_HOOKS=$H >> "$B/cmake.log" 2>&1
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
