#!/usr/bin/env bash
# dack copy of scratch/v341b/build_v341b.sh: V = dack (flow) | dackc (compat) | dackt (test hooks, no tc/) | drivers, from
# runs/dack/npnr (npnr-dack), CPUs 4-5, nice 10, -j2.  TC=0 (env): build only, do not (re)install tc/V.
# v341b header: build_m9.sh m9|m9c|m9t|drivers -- nextpnr-xilinx from the worktree into the NEW build dir build/V with
# build/dev's configuration, then the shadow toolchain tc/V (tc/m5b's symlink layout).  Prints the binary's sha256.
# drivers: the standalone rulec drivers (make in runs/dack/npnr/xilinx/rulec; test hooks on, as the Makefile says).
set -euo pipefail
V=${1:?dack|dackc|dackt|drivers}; CPUS=${CPUS:-4,5}
D=$HOME/dev2/proj/afpga-npnr; SRC=$D/runs/dack/npnr; B=$D/build/$V; T=$D/tc/$V
if [ "$V" = drivers ]; then
  cd "$SRC/xilinx/rulec"
  nice -n 10 taskset -c "$CPUS" make -j2 all rulec_round_test rulec_size_test rulec_unit_test
  echo "drivers done ($(git -C "$SRC" rev-parse --short HEAD), worktree $(git -C "$SRC" status --porcelain -uno | wc -l) changed)"
  exit 0
fi
case $V in dack) C=OFF H=OFF;; dackc) C=ON H=OFF;; dackt) C=OFF H=ON;; *) echo "dack|dackc|dackt|drivers" >&2; exit 2;; esac
mkdir -p "$B"
[ -f "$B/CMakeCache.txt" ] || nice -n 10 cmake -S "$SRC" -B "$B" -G "Unix Makefiles" -DARCH=xilinx -DBUILD_GUI=OFF \
  -DBUILD_HEAP=ON -DBUILD_PYTHON=ON -DBUILD_TESTS=OFF -DUSE_OPENMP=ON -DSERIALIZE_CHIPDB=ON -DEXTERNAL_CHIPDB=OFF \
  -DSTATIC_BUILD=OFF -DPython3_EXECUTABLE=/usr/bin/python3.12 -DPython3_LIBRARY=/usr/lib/x86_64-linux-gnu/libpython3.12.so \
  -DCMAKE_INSTALL_PREFIX=$T/openxc7 -DRULEC_PY_COMPAT=$C -DNPNR_TEST_HOOKS=$H > "$B/cmake.log" 2>&1
nice -n 10 cmake -S "$SRC" -B "$B" -DRULEC_PY_COMPAT=$C -DNPNR_TEST_HOOKS=$H >> "$B/cmake.log" 2>&1
nice -n 10 taskset -c "$CPUS" make -C "$B" -j2 nextpnr-xilinx >> "$B/make.log" 2>&1
echo "build/$V done ($(git -C "$SRC" rev-parse --short HEAD), worktree $(git -C "$SRC" status --porcelain -uno | wc -l) changed)"
sha256sum "$B/nextpnr-xilinx"
[ "$V" = dackt ] && exit 0
[ "${TC:-1}" = 0 ] && exit 0
# only tc/dack or tc/dackc, which this helper creates (never another tc/ folder)
case $T in "$D/tc/dack"|"$D/tc/dackc") ;; *) echo "refusing to install into $T" >&2; exit 2;; esac
I=$(readlink -f $HOME/dev2/lib/fpgatoolchain)
rm -rf "$T"; mkdir -p "$T/openxc7/bin"
for f in "$I"/*; do [ "$(basename "$f")" = openxc7 ] || ln -s "$f" "$T/"; done
for f in "$I"/openxc7/* "$I"/openxc7/.patches.sha; do
  case "$(basename "$f")" in bin|export.sh) ;; *) ln -s "$f" "$T/openxc7/";; esac; done
sed "s|$I|$T|g" "$I/openxc7/export.sh" > "$T/openxc7/export.sh"
for f in "$I"/openxc7/bin/*; do [ "$(basename "$f")" = nextpnr-xilinx ] || ln -s "$f" "$T/openxc7/bin/"; done
cp "$B/nextpnr-xilinx" "$T/openxc7/bin/nextpnr-xilinx"
sha256sum "$T/openxc7/bin/nextpnr-xilinx"
