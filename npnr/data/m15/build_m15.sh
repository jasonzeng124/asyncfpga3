#!/usr/bin/env bash
# build_m15.sh m15|m15c|m15t -- m15 (scratch/m15pre/build_m15pre.sh without the test-tree define): nextpnr-xilinx from
# runs/m15/npnr (branch npnr-m15, research 6b2bd388111's v34.1d rule part) into the NEW build dir build/V (build/m14*'s
# configuration; -j4 on CPUs 2-5, nice 10), then the shadow toolchain tc/V (tc/m14's symlink layout: only
# nextpnr-xilinx is a file).  RULEC_ROUND_DEFS is EMPTY: REV / REV34 are research 6b2bd388111's.
#   m15:  the flow build (hooks off)   m15c: -DRULEC_PY_COMPAT=ON (hooks off)   m15t: compat + -DNPNR_TEST_HOOKS=ON
set -euo pipefail
V=${1:?m15|m15c|m15t}; CPUS=${CPUS:-2-5}; J=${J:-4}
D=$HOME/dev2/proj/afpga-npnr; SRC=$D/runs/m15/npnr; B=$D/build/$V; T=$D/tc/$V
case $V in m15) C=OFF H=OFF;; m15c) C=ON H=OFF;; m15t) C=ON H=ON;; *) echo "m15|m15c|m15t" >&2; exit 2;; esac
[ -e "$T" ] && [ "${FORCE:-}" != 1 ] && { echo "tc/$V exists: refusing to replace it (FORCE=1: it is m15's own)" >&2; exit 2; }
mkdir -p "$B"
[ -f "$B/CMakeCache.txt" ] || nice -n 10 cmake -S "$SRC" -B "$B" -G "Unix Makefiles" -DARCH=xilinx -DBUILD_GUI=OFF \
  -DBUILD_HEAP=ON -DBUILD_PYTHON=ON -DBUILD_TESTS=OFF -DUSE_OPENMP=ON -DSERIALIZE_CHIPDB=ON -DEXTERNAL_CHIPDB=OFF \
  -DSTATIC_BUILD=OFF -DPython3_EXECUTABLE=/usr/bin/python3.12 -DPython3_LIBRARY=/usr/lib/x86_64-linux-gnu/libpython3.12.so \
  -DCMAKE_INSTALL_PREFIX=$T/openxc7 -DRULEC_PY_COMPAT=$C -DNPNR_TEST_HOOKS=$H "-DRULEC_ROUND_DEFS=" > "$B/cmake.log" 2>&1
nice -n 10 cmake -S "$SRC" -B "$B" -DRULEC_PY_COMPAT=$C -DNPNR_TEST_HOOKS=$H "-DRULEC_ROUND_DEFS=" >> "$B/cmake.log" 2>&1
nice -n 10 taskset -c "$CPUS" make -C "$B" -j$J nextpnr-xilinx >> "$B/make.log" 2>&1
echo "build/$V done ($(git -C "$SRC" rev-parse --short HEAD), worktree $(git -C "$SRC" status --porcelain -uno | wc -l) changed)"
I=$(readlink -f $HOME/dev2/lib/fpgatoolchain)
rm -rf "$T"; mkdir -p "$T/openxc7/bin"
for f in "$I"/*; do [ "$(basename "$f")" = openxc7 ] || ln -s "$f" "$T/"; done
for f in "$I"/openxc7/* "$I"/openxc7/.patches.sha; do
  case "$(basename "$f")" in bin|export.sh) ;; *) ln -s "$f" "$T/openxc7/";; esac; done
sed "s|$I|$T|g" "$I/openxc7/export.sh" > "$T/openxc7/export.sh"
for f in "$I"/openxc7/bin/*; do [ "$(basename "$f")" = nextpnr-xilinx ] || ln -s "$f" "$T/openxc7/bin/"; done
cp "$B/nextpnr-xilinx" "$T/openxc7/bin/nextpnr-xilinx"
sha256sum "$T/openxc7/bin/nextpnr-xilinx"
