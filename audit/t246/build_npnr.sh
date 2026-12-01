#!/usr/bin/env bash
# T246 (copy of T242): the audit's own build of npnr's READY patch (claude/npnr b8e033661f, npnr/patches/npnr-async-timing.patch sha256 007a56666e53a509), after T226's recipe:
# upstream openXC7/nextpnr-xilinx at bfdeaf7c4d674b683bc12c6b90473db7d2061f73, the npnr checkout's patches/ in
# cloud/setup-toolchain.sh's order, then npnr/patches/npnr-async-timing.patch (sha256 f8d2787de619ae55); cmake as
# setup-toolchain.sh. Then a shadow toolchain /tmp/bot/tc_a6 (the installed one as symlinks, this binary, its own
# export.sh), research's cells/verify/toolchain.sh on the binary.
set -uo pipefail
C=b8e033661f; S=/tmp/bot/npnr_src; P=/tmp/bot/npnr_patches_ready; O=/tmp/bot/repo/audit/t246; J=8
log() { echo "== $(date -u +%FT%TZ) $*" | tee -a $O/build.txt; }
: > $O/build.txt
rm -rf $P && mkdir -p $P && git -C /tmp/bot/repo archive $C patches | tar -x -C $P && git -C /tmp/bot/repo show $C:npnr/patches/npnr-async-timing.patch > $P/npnr.patch
log "npnr patch sha256 $(sha256sum < $P/npnr.patch | cut -c1-16); patches/: $(ls $P/patches | tr '\n' ' ')"
if [ ! -d $S/.git ]; then git clone -q https://github.com/openXC7/nextpnr-xilinx.git $S || { log "clone FAILED"; exit 1; }; fi
git -C $S checkout -q -f bfdeaf7c4d674b683bc12c6b90473db7d2061f73 && git -C $S clean -qfdx && log "source $(git -C $S rev-parse HEAD)"
for p in lut-pinmap dsp-constpins dsp-areg rloc-group lut-perm-sink place-weight ff-timing pybindings; do
  f=$P/patches/nextpnr-xilinx-$p.patch; [ -f $f ] || continue
  git -C $S apply --whitespace=nowarn $f || { log "PATCH FAILED $p"; exit 1; }; log "applied $p"; done
for f in $P/patches/nextpnr-xilinx-*.patch; do b=$(basename $f .patch); b=${b#nextpnr-xilinx-}
  case " lut-pinmap dsp-constpins dsp-areg rloc-group lut-perm-sink place-weight ff-timing pybindings " in *" $b "*) ;;
  *) git -C $S apply --whitespace=nowarn $f || { log "PATCH FAILED $b"; exit 1; }; log "applied $b (unlisted)";; esac; done
git -C $S apply --whitespace=nowarn $P/npnr.patch || { log "npnr patch FAILED"; exit 1; }; log "applied npnr patch"
sed -i 's/foreach (PyVer 3 36 37 38 39 310 311 312)/foreach (PyVer 3 36 37 38 39 310 311 312 313 314)/' $S/CMakeLists.txt
PYPIN="-DPython3_EXECUTABLE=/usr/bin/python3.12 -DPython3_INCLUDE_DIR=/usr/include/python3.12 -DPython3_LIBRARY=$(python3.12 -c 'import sysconfig, os; print(os.path.join(sysconfig.get_config_var("LIBDIR"), sysconfig.get_config_var("LDLIBRARY")))')"
rm -rf $S/build; cmake -S $S -B $S/build -DCMAKE_INSTALL_PREFIX=/tmp/bot/npnr_inst -DARCH=xilinx $PYPIN -DUSE_OPENMP=ON -DBUILD_GUI=OFF -DBUILD_TESTS=OFF > $O/cmake.txt 2>&1 || { log "cmake FAILED"; tail -20 $O/cmake.txt; exit 1; }
nice -n 10 make -C $S/build -j$J nextpnr-xilinx > $O/make.txt 2>&1 || { log "make FAILED"; tail -30 $O/make.txt | tee -a $O/build.txt; exit 1; }
log "built: sha256 $(sha256sum < $S/build/nextpnr-xilinx | cut -c1-16) (READY patch build)"
T=/tmp/bot/tc_ready; rm -rf $T; mkdir -p $T/openxc7/bin
for f in $TC/openxc7/*; do b=$(basename $f); [ $b = bin ] || [ $b = export.sh ] || ln -s $f $T/openxc7/$b; done
ln -s $TC/openxc7/.patches.sha $T/openxc7/.patches.sha 2>/dev/null
for f in $TC/openxc7/bin/*; do b=$(basename $f); [ $b = nextpnr-xilinx ] || ln -s $f $T/openxc7/bin/$b; done
cp $S/build/nextpnr-xilinx $T/openxc7/bin/nextpnr-xilinx
for d in $TC/*; do b=$(basename $d); [ $b = openxc7 ] || ln -s $d $T/$b; done
sed "s#$TC#$T#g" $TC/openxc7/export.sh > $T/openxc7/export.sh
log "shadow toolchain $T (export.sh points at it: $(grep -c "$T" $T/openxc7/export.sh) lines)"
bash /tmp/bot/wt-r/cells/verify/toolchain.sh $T/openxc7/bin/nextpnr-xilinx 2>&1 | sed "s#$HOME#~#g" | tee -a $O/build.txt
log "done"
