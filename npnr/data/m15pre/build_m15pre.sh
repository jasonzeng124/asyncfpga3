#!/usr/bin/env bash
# build_m15pre.sh m15pre|m15prec|m15pret|drivers -- m15 PRE-BUILDS (never for the farm): nextpnr-xilinx from runs/m15/npnr
# (branch npnr-m15 = npnr-m14 + npnr-polf) into the NEW build dir build/V (build_m14.sh's / build_polf.sh's configuration;
# -j4 on CPUs 4-7, nice 10), then the shadow toolchain tc/V (tc/m14's symlink layout: only nextpnr-xilinx is a file).
# Every variant carries RULEC_ROUND_DEFS = the combined test tree runs/m15/res's tighten.py (fnv1a64): REV stays m14's
# for the other files, so the in-process round accepts that tree, and only it, until research's v34.1d files land.
#   m15pre:  the flow build (hooks off)       m15prec: -DRULEC_PY_COMPAT=ON (hooks off; compat orders by name)
#   m15pret: compat + -DNPNR_TEST_HOOKS=ON    drivers: the standalone rulec drivers (make in xilinx/rulec; hooks on)
set -euo pipefail
V=${1:?m15pre|m15prec|m15pret|drivers}; CPUS=${CPUS:-4-7}; J=${J:-4}
D=$HOME/dev2/proj/afpga-npnr; SRC=$D/runs/m15/npnr; B=$D/build/$V; T=$D/tc/$V
TT=0x96f2554cb1c5a4abull   # runs/m15/res cells/verify/tighten.py (md5 34010412)
DEFS="RULEC_TEST_TREE_TIGHTEN=$TT"
if [ "$V" = drivers ]; then
  cd "$SRC/xilinx/rulec"
  nice -n 10 taskset -c "$CPUS" make -j$J RULEC_DEFS="-D$DEFS" all rulec_round_test rulec_size_test rulec_unit_test ackcut_cli xray_rc_cli polf_test
  echo "drivers done ($(git -C "$SRC" rev-parse --short HEAD), worktree $(git -C "$SRC" status --porcelain -uno | wc -l) changed)"
  exit 0
fi
case $V in m15pre) C=OFF H=OFF;; m15prec) C=ON H=OFF;; m15pret) C=ON H=ON;; *) echo "m15pre|m15prec|m15pret|drivers" >&2; exit 2;; esac
[ -e "$T" ] && [ "${FORCE:-}" != 1 ] && { echo "tc/$V exists: refusing to replace it (FORCE=1: it is m15pre's own)" >&2; exit 2; }
[ -e "$B" ] && [ "${FORCE:-}" != 1 ] && { echo "build/$V exists: refusing (FORCE=1: it is m15pre's own)" >&2; exit 2; }
mkdir -p "$B"
[ -f "$B/CMakeCache.txt" ] || nice -n 10 cmake -S "$SRC" -B "$B" -G "Unix Makefiles" -DARCH=xilinx -DBUILD_GUI=OFF \
  -DBUILD_HEAP=ON -DBUILD_PYTHON=ON -DBUILD_TESTS=OFF -DUSE_OPENMP=ON -DSERIALIZE_CHIPDB=ON -DEXTERNAL_CHIPDB=OFF \
  -DSTATIC_BUILD=OFF -DPython3_EXECUTABLE=/usr/bin/python3.12 -DPython3_LIBRARY=/usr/lib/x86_64-linux-gnu/libpython3.12.so \
  -DCMAKE_INSTALL_PREFIX=$T/openxc7 -DRULEC_PY_COMPAT=$C -DNPNR_TEST_HOOKS=$H "-DRULEC_ROUND_DEFS=$DEFS" > "$B/cmake.log" 2>&1
nice -n 10 cmake -S "$SRC" -B "$B" -DRULEC_PY_COMPAT=$C -DNPNR_TEST_HOOKS=$H "-DRULEC_ROUND_DEFS=$DEFS" >> "$B/cmake.log" 2>&1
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
