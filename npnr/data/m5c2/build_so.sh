#!/usr/bin/env bash
# build_so.sh [so|soc]... -- nextpnr-xilinx from runs/m5c2/npnr (branch npnr-m5c2) into build/V, then the shadow toolchain
# tc/V, as scratch/m6/build_m6.sh (same cmake line).  so: the flow build; soc: -DRULEC_PY_COMPAT=ON (the harness build).
# JOBS (default 3); WAITPID: wait for it first.  M5c part 2: build/V was configured on runs/m5c/npnr; its cache is
# re-pointed (sed of the two source paths in CMakeCache.txt) and cmake regenerates, so make rebuilds from the new tree.
set -euo pipefail
D=$HOME/dev2/proj/afpga-npnr; SRC=$D/runs/m5c2/npnr
if [ -n "${WAITPID:-}" ]; then while kill -0 $WAITPID 2>/dev/null; do sleep 15; done; fi
VS=("$@"); [ ${#VS[@]} = 0 ] && VS=(so soc)
for V in "${VS[@]}"; do
case $V in so) X=OFF;; soc) X=ON;; *) echo "build_so.sh: so or soc" >&2; exit 2;; esac
B=$D/build/$V; T=$D/tc/$V
mkdir -p "$B"
[ -f "$B/CMakeCache.txt" ] && sed -i "s|$D/runs/m5c/npnr|$SRC|g" "$B/CMakeCache.txt"
[ -f "$B/CMakeCache.txt" ] || nice -n 10 cmake -S "$SRC" -B "$B" -G "Unix Makefiles" -DARCH=xilinx -DBUILD_GUI=OFF \
  -DBUILD_HEAP=ON -DBUILD_PYTHON=ON -DBUILD_TESTS=OFF -DUSE_OPENMP=ON -DSERIALIZE_CHIPDB=ON -DEXTERNAL_CHIPDB=OFF \
  -DSTATIC_BUILD=OFF -DPython3_EXECUTABLE=/usr/bin/python3.12 -DPython3_LIBRARY=/usr/lib/x86_64-linux-gnu/libpython3.12.so \
  -DCMAKE_INSTALL_PREFIX=$T/openxc7 -DRULEC_PY_COMPAT=$X > "$B/cmake.log" 2>&1
nice -n 10 cmake -S "$SRC" -B "$B" -DRULEC_PY_COMPAT=$X >> "$B/cmake.log" 2>&1
echo "$V make start $(date -u +%H:%M:%S)" >> $D/runs/m5c2/build.log
nice -n 10 make -C "$B" -j${JOBS:-3} nextpnr-xilinx > "$B/make.log" 2>&1
I=$(readlink -f $HOME/dev2/lib/fpgatoolchain)
rm -rf "$T"; mkdir -p "$T/openxc7/bin"
for f in "$I"/*; do [ "$(basename "$f")" = openxc7 ] || ln -s "$f" "$T/"; done
for f in "$I"/openxc7/* "$I"/openxc7/.patches.sha; do
  case "$(basename "$f")" in bin|export.sh) ;; *) ln -s "$f" "$T/openxc7/";; esac; done
sed "s|$I|$T|g" "$I/openxc7/export.sh" > "$T/openxc7/export.sh"
for f in "$I"/openxc7/bin/*; do [ "$(basename "$f")" = nextpnr-xilinx ] || ln -s "$f" "$T/openxc7/bin/"; done
cp "$B/nextpnr-xilinx" "$T/openxc7/bin/nextpnr-xilinx"
echo "$V done $(date -u +%H:%M:%S) $(sha256sum "$T/openxc7/bin/nextpnr-xilinx")" >> $D/runs/m5c2/build.log
done
