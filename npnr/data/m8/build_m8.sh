#!/usr/bin/env bash
# build_m8.sh m8|m8c|m8t|drivers -- m8: nextpnr-xilinx from runs/m8/npnr (branch npnr-m8 = npnr-m5b + npnr-m7b + npnr-m5d +
# npnr-fix2) into the NEW build dir build/V with build/dev's configuration (build_m7b.sh's cmake line; -j2, nice 10,
# pinned to 2 CPUs), then the shadow toolchain tc/V (tc/m5b's symlink layout).  Prints the binary's sha256.
# m8: the flow build (hooks off); m8c: -DRULEC_PY_COMPAT=ON (hooks off); m8t: -DNPNR_TEST_HOOKS=ON (build only, no tc/).
# drivers: the standalone rulec drivers (make in runs/m8/npnr/xilinx/rulec; test hooks on, as the Makefile says).
set -euo pipefail
V=${1:?m8|m8c|m8t|drivers}; CPUS=${CPUS:-6,7}
D=$HOME/dev2/proj/afpga-npnr; SRC=$D/runs/m8/npnr; B=$D/build/$V; T=$D/tc/$V
if [ "$V" = drivers ]; then
  cd "$SRC/xilinx/rulec"
  nice -n 10 taskset -c "$CPUS" make -j2 all rulec_round_test rulec_size_test rulec_unit_test
  echo "drivers done ($(git -C "$SRC" rev-parse --short HEAD), worktree $(git -C "$SRC" status --porcelain -uno | wc -l) changed)"
  exit 0
fi
case $V in m8) C=OFF H=OFF;; m8c) C=ON H=OFF;; m8t) C=OFF H=ON;; *) echo "m8|m8c|m8t|drivers" >&2; exit 2;; esac
mkdir -p "$B"
[ -f "$B/CMakeCache.txt" ] || nice -n 10 cmake -S "$SRC" -B "$B" -G "Unix Makefiles" -DARCH=xilinx -DBUILD_GUI=OFF \
  -DBUILD_HEAP=ON -DBUILD_PYTHON=ON -DBUILD_TESTS=OFF -DUSE_OPENMP=ON -DSERIALIZE_CHIPDB=ON -DEXTERNAL_CHIPDB=OFF \
  -DSTATIC_BUILD=OFF -DPython3_EXECUTABLE=/usr/bin/python3.12 -DPython3_LIBRARY=/usr/lib/x86_64-linux-gnu/libpython3.12.so \
  -DCMAKE_INSTALL_PREFIX=$T/openxc7 -DRULEC_PY_COMPAT=$C -DNPNR_TEST_HOOKS=$H > "$B/cmake.log" 2>&1
nice -n 10 cmake -S "$SRC" -B "$B" -DRULEC_PY_COMPAT=$C -DNPNR_TEST_HOOKS=$H >> "$B/cmake.log" 2>&1
nice -n 10 taskset -c "$CPUS" make -C "$B" -j2 nextpnr-xilinx >> "$B/make.log" 2>&1
echo "build/$V done ($(git -C "$SRC" rev-parse --short HEAD), worktree $(git -C "$SRC" status --porcelain -uno | wc -l) changed)"
[ "$V" = m8t ] && { sha256sum "$B/nextpnr-xilinx"; exit 0; }
I=$(readlink -f $HOME/dev2/lib/fpgatoolchain)
rm -rf "$T"; mkdir -p "$T/openxc7/bin"
for f in "$I"/*; do [ "$(basename "$f")" = openxc7 ] || ln -s "$f" "$T/"; done
for f in "$I"/openxc7/* "$I"/openxc7/.patches.sha; do
  case "$(basename "$f")" in bin|export.sh) ;; *) ln -s "$f" "$T/openxc7/";; esac; done
sed "s|$I|$T|g" "$I/openxc7/export.sh" > "$T/openxc7/export.sh"
for f in "$I"/openxc7/bin/*; do [ "$(basename "$f")" = nextpnr-xilinx ] || ln -s "$f" "$T/openxc7/bin/"; done
cp "$B/nextpnr-xilinx" "$T/openxc7/bin/nextpnr-xilinx"
sha256sum "$T/openxc7/bin/nextpnr-xilinx"
