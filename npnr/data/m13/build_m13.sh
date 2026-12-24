#!/usr/bin/env bash
# build_m13.sh m13|m13c|m13t|drivers -- m13: nextpnr-xilinx from runs/m13/npnr (branch npnr-m13 = npnr-m12 + npnr-rw;
# build_m12.sh with new names, -j4 on CPUs 4-7) into the NEW build dir build/V with build/dev's configuration (nice 10),
# pinned to 2 CPUs), then the shadow toolchain tc/V (tc/m5b's symlink layout).  Prints the binary's sha256.
# m12: the flow build (hooks off); m12c: -DRULEC_PY_COMPAT=ON (hooks off); m12t: -DRULEC_PY_COMPAT=ON -DNPNR_TEST_HOOKS=ON (as v34bt; tc/m12t too).
# drivers: the standalone rulec drivers (make in runs/m13/npnr/xilinx/rulec; test hooks on, as the Makefile says).
set -euo pipefail
V=${1:?m13|m13c|m13t|drivers}; CPUS=${CPUS:-4-7}
D=$HOME/dev2/proj/afpga-npnr; SRC=$D/runs/m13/npnr; B=$D/build/$V; T=$D/tc/$V
if [ "$V" = drivers ]; then
  cd "$SRC/xilinx/rulec"
  nice -n 10 taskset -c "$CPUS" make -j4 all rulec_round_test rulec_size_test rulec_unit_test ackcut_cli xray_rc_cli
  echo "drivers done ($(git -C "$SRC" rev-parse --short HEAD), worktree $(git -C "$SRC" status --porcelain -uno | wc -l) changed)"
  exit 0
fi
case $V in m13) C=OFF H=OFF;; m13c) C=ON H=OFF;; m13t) C=ON H=ON;; *) echo "m13|m13c|m13t|drivers" >&2; exit 2;; esac
[ -e "$T" ] && [ "${FORCE:-}" != 1 ] && { echo "tc/$V exists: refusing to replace it (FORCE=1: it is m13's own)" >&2; exit 2; }
mkdir -p "$B"
[ -f "$B/CMakeCache.txt" ] || nice -n 10 cmake -S "$SRC" -B "$B" -G "Unix Makefiles" -DARCH=xilinx -DBUILD_GUI=OFF \
  -DBUILD_HEAP=ON -DBUILD_PYTHON=ON -DBUILD_TESTS=OFF -DUSE_OPENMP=ON -DSERIALIZE_CHIPDB=ON -DEXTERNAL_CHIPDB=OFF \
  -DSTATIC_BUILD=OFF -DPython3_EXECUTABLE=/usr/bin/python3.12 -DPython3_LIBRARY=/usr/lib/x86_64-linux-gnu/libpython3.12.so \
  -DCMAKE_INSTALL_PREFIX=$T/openxc7 -DRULEC_PY_COMPAT=$C -DNPNR_TEST_HOOKS=$H > "$B/cmake.log" 2>&1
nice -n 10 cmake -S "$SRC" -B "$B" -DRULEC_PY_COMPAT=$C -DNPNR_TEST_HOOKS=$H >> "$B/cmake.log" 2>&1
nice -n 10 taskset -c "$CPUS" make -C "$B" -j4 nextpnr-xilinx >> "$B/make.log" 2>&1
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
