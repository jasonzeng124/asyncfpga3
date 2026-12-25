#!/usr/bin/env bash
# build_polf.sh polf|polfc -- npnr-polf: nextpnr-xilinx from runs/polf/npnr (branch npnr-polf = npnr-m13 + the polf
# port) into the NEW build dir build/V (build_m13.sh's configuration; -j2 on CPUs 6-7, nice 10), then the shadow
# toolchain tc/V (tc/m13's symlink layout: only nextpnr-xilinx is a file).  Prints the binary's sha256.
#   polf:  the flow build (hooks off) + RULEC_ROUND_DEFS = the test tree runs/polf/res2's tighten.py (fnv1a64)
#   polfc: -DRULEC_PY_COMPAT=ON (hooks off; compat orders by name, v34.1d) + the same test tree
# The test tree (research ea5c9fd7c4c + polf_rule_f_polarity.patch + find_chains by name) stands for research's v34.1d
# files until they land; REV stays at m13's otherwise.
set -euo pipefail
V=${1:?polf|polfc}; CPUS=${CPUS:-6,7}
D=$HOME/dev2/proj/afpga-npnr; SRC=$D/runs/polf/npnr; B=$D/build/$V; T=$D/tc/$V
DEFS="RULEC_TEST_TREE_TIGHTEN=0xa5e2934498a437c8ull"
case $V in polf) C=OFF H=OFF;; polfc) C=ON H=OFF;; *) echo "polf|polfc" >&2; exit 2;; esac
[ -e "$T" ] && [ "${FORCE:-}" != 1 ] && { echo "tc/$V exists: refusing to replace it (FORCE=1: it is polf's own)" >&2; exit 2; }
mkdir -p "$B"
[ -f "$B/CMakeCache.txt" ] || nice -n 10 cmake -S "$SRC" -B "$B" -G "Unix Makefiles" -DARCH=xilinx -DBUILD_GUI=OFF \
  -DBUILD_HEAP=ON -DBUILD_PYTHON=ON -DBUILD_TESTS=OFF -DUSE_OPENMP=ON -DSERIALIZE_CHIPDB=ON -DEXTERNAL_CHIPDB=OFF \
  -DSTATIC_BUILD=OFF -DPython3_EXECUTABLE=/usr/bin/python3.12 -DPython3_LIBRARY=/usr/lib/x86_64-linux-gnu/libpython3.12.so \
  -DCMAKE_INSTALL_PREFIX=$T/openxc7 -DRULEC_PY_COMPAT=$C -DNPNR_TEST_HOOKS=$H "-DRULEC_ROUND_DEFS=$DEFS" > "$B/cmake.log" 2>&1
nice -n 10 cmake -S "$SRC" -B "$B" -DRULEC_PY_COMPAT=$C -DNPNR_TEST_HOOKS=$H "-DRULEC_ROUND_DEFS=$DEFS" >> "$B/cmake.log" 2>&1
nice -n 10 taskset -c "$CPUS" make -C "$B" -j2 nextpnr-xilinx >> "$B/make.log" 2>&1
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
