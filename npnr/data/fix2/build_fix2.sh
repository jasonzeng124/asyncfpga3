#!/usr/bin/env bash
# build_fix2.sh fix2|fix2t|fix2c [TARGET...] -- fix2: nextpnr-xilinx from runs/fix2/npnr (branch npnr-fix2) into
# build/V with build/dev's configuration (build_m5b.sh's cmake line; -j2, nice 10).  fix2: the flow build (test hooks
# off, the default); fix2t: -DNPNR_TEST_HOOKS=ON; fix2c: -DRULEC_PY_COMPAT=ON (hooks off).  TARGET defaults to
# nextpnr-xilinx; an object such as CMakeFiles/nextpnr-xilinx.dir/xilinx/line_size.cc.o builds that object only.
set -euo pipefail
V=$1; shift
case $V in fix2) C=OFF H=OFF;; fix2t) C=OFF H=ON;; fix2c) C=ON H=OFF;; *) echo "fix2|fix2t|fix2c" >&2; exit 2;; esac
D=$HOME/dev2/proj/afpga-npnr; SRC=$D/runs/fix2/npnr; B=$D/build/$V
mkdir -p "$B"
[ -f "$B/CMakeCache.txt" ] || nice -n 10 cmake -S "$SRC" -B "$B" -G "Unix Makefiles" -DARCH=xilinx -DBUILD_GUI=OFF \
  -DBUILD_HEAP=ON -DBUILD_PYTHON=ON -DBUILD_TESTS=OFF -DUSE_OPENMP=ON -DSERIALIZE_CHIPDB=ON -DEXTERNAL_CHIPDB=OFF \
  -DSTATIC_BUILD=OFF -DPython3_EXECUTABLE=/usr/bin/python3.12 -DPython3_LIBRARY=/usr/lib/x86_64-linux-gnu/libpython3.12.so \
  -DCMAKE_INSTALL_PREFIX=$D/tc/$V/openxc7 -DRULEC_PY_COMPAT=$C -DNPNR_TEST_HOOKS=$H > "$B/cmake.log" 2>&1
nice -n 10 cmake -S "$SRC" -B "$B" -DRULEC_PY_COMPAT=$C -DNPNR_TEST_HOOKS=$H >> "$B/cmake.log" 2>&1
T=("$@"); [ ${#T[@]} -eq 0 ] && T=(nextpnr-xilinx)
nice -n 10 make -C "$B" -j${J:-2} "${T[@]}" >> "$B/make.log" 2>&1
echo "build/$V: ${T[*]} done ($(git -C "$SRC" rev-parse --short HEAD), worktree $(git -C "$SRC" status --porcelain -uno | wc -l) changed)"
