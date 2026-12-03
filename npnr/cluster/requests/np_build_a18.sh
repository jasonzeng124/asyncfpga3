#!/bin/bash
#CLUSTER array=1 cores=8 mem=16G time=90
# npnr: build nextpnr with npnr/patches/npnr-async-timing.patch on the farm image, as a shadow toolchain
# $SHARED/npnr/tc/a15 (the image's toolchain as symlinks, this binary in place of nextpnr-xilinx, its own export.sh).
# a18 = a16 + the fix for a16's re-route crash + in-process re-place, with the owner's "a fix is just fixed" (PROGRAM
# fc6fd9ea38: no knob on a fix or an adopted change). (The farm's tc/a17, nextpnr 9efc68f964852abe, is d58d9ef691's
# patch: re-place behind NEXTPNR_SIZER_REPLACE and no crash fix. a18 replaces it.)
# - the crash (research's A/B, 14 tasks at it 0: std::map::at in router2's ripup_arc): an arc legal only through another
#   arc's wires is no longer marked routed without its path counted.
# - re-place (common/command.cc, xilinx/line_size.cc, common/placer1.cc): a sized route whose bench clock misses --freq
#   (first route, or after the rounds), or placer1's "post-placement validity check failed", starts the whole run again
#   in the same process from the input netlist on seed S + 100 k (k = 1..7): auto_size.sh's own retry seeds, so attempt
#   k is the route a fresh `--seed S+100k` run gives. At most 8 attempts; the last fails as before ("TIMING FAILED").
# - knobs gone: NEXTPNR_SIZER_REPLACE (always), NEXTPNR_SIZER_FMIN (the bar is --freq), NEXTPNR_SIZER_ROUNDS (6),
#   NEXTPNR_LUT_PIN_STA (the report always charges the LUT pins), and the five flow knobs adopted with v16, now
#   constants at the flow's values: NEXTPNR_LUT_PIN_DELAY, NEXTPNR_LUT_A6 (+ _MIN 0.05), NEXTPNR_ASYNC_DPATH = 1,
#   NEXTPNR_ASYNC_DPATH_ALL = 1, NEXTPNR_ASYNC_CTRL = 0.95. A route built with those five set is unchanged; one built
#   without them (flow v14 and older) is not (those reproduce on their own research_tc copies).
# npnr-dev c5000ecf, patch sha256 f3cce985b48df28a (a16's and a17's kept in npnr/patches/a16/, a17/).
# Desktop (tc/x34): v16 binary_search s1 / xorshift s1 board specs byte for byte with the knobs in ENV and with every
# NEXTPNR_* stripped; binary_search s3 sized in place from seed 3 re-places on 103, byte for byte the fresh 103 route.
# This tree (claude/npnr) can build only flow v14's specs, which a18 routes differently, so the proofs here check that
# this build does what the desktop's did, on the same tree: deterministic routes, so they must match.
# Proof 1 (gates "ready"): every toolchain.sh fingerprint, and flow v14's binary_search s1 rebuilt with the sizer off
# giving the desktop's x34 route (sdf 27c6fabb, bench clock 91.02 MHz); not v14's own route any more (49bac850: built without the five knobs).
# Proof 2 (reported): the same route with a fixed 4-line edit (npnr/data/sizing/sizeset_v14bs1.tsv: two lines cut by
# one, two grown by two); the edit and re-route are deterministic, so this build must give the desktop's x34 result
# (sdf 24e668aa, untrimmed fasm 5f8999e1).
# Source: bfdeaf7c pristine (the image's own nextpnr tree when it is a git tree, else upstream cloned at that commit),
# patches/ applied in cloud/setup-toolchain.sh's order, then the npnr patch; cmake as setup-toolchain.sh.
# Nothing in $TC is written. Rerun-safe: everything is rebuilt from scratch in $RUNS, then swapped into place.
set -uo pipefail
V=a18
DST=$SHARED/npnr/tc/$V
R=$(pwd)
J=${JOBS:-8}
log() { echo "== $(date -u +%FT%TZ) $*" | tee -a "$OUT/summary.txt"; }
# results come back on a public branch: no farm path, user or node name in anything left in $OUT
scrub() { for f in "$OUT"/*; do [ -f "$f" ] && sed -i "s|$TC|\$TC|g; s|$SHARED|\$SHARED|g; s|$RUNS|\$RUNS|g; s|$R/||g" "$f"; done; }
trap scrub EXIT
log "build $V from $(git rev-parse --short HEAD)"
NS=$TC/openxc7-src/nextpnr-xilinx
SRC=$RUNS/src
rm -rf "$SRC"; mkdir -p "$SRC"
# The image's toolchain comes from cloud/toolchain-cache.sh, which keeps no nextpnr source (np_build_a4 / np_build_a6:
# "no git tree at $TC/openxc7-src/nextpnr-xilinx"): then the source is upstream's, cloned at the image's base commit.
# The binary needs none of its submodules (tests, chipdb metadata, prjxray-db: the image's chipdb is used as it is).
BASE=bfdeaf7c4d674b683bc12c6b90473db7d2061f73
if ! git -c safe.directory='*' -C "$NS" rev-parse HEAD > /dev/null 2>&1; then
  NS=$RUNS/nx-clone; rm -rf "$NS"
  git clone -q --filter=blob:none --no-checkout https://github.com/openXC7/nextpnr-xilinx.git "$NS" > "$OUT/clone.txt" 2>&1 &&
    git -C "$NS" checkout -q "$BASE" >> "$OUT/clone.txt" 2>&1 || { log "clone of upstream FAILED (no network?)"; exit 1; }
  log "source: upstream clone"
fi
if git -c safe.directory='*' -C "$NS" rev-parse HEAD > "$OUT/src_head.txt" 2>&1; then
  [ "$(cat "$OUT/src_head.txt")" = "$BASE" ] || { log "source is $(cut -c1-8 "$OUT/src_head.txt"), not $BASE"; exit 1; }
  git -c safe.directory='*' -C "$NS" archive HEAD | tar -x -C "$SRC" || { log "git archive FAILED"; exit 1; }
  for p in lut-pinmap dsp-constpins dsp-areg rloc-group lut-perm-sink place-weight ff-timing pybindings; do
    f=$R/patches/nextpnr-xilinx-$p.patch; [ -f "$f" ] || continue
    (cd "$SRC" && git apply --whitespace=nowarn "$f") || { log "PATCH FAILED: $p"; exit 1; }
  done
  for f in "$R"/patches/nextpnr-xilinx-*.patch; do
    b=$(basename "$f" .patch); b=${b#nextpnr-xilinx-}
    case " lut-pinmap dsp-constpins dsp-areg rloc-group lut-perm-sink place-weight ff-timing pybindings " in
      *" $b "*) ;; *) (cd "$SRC" && git apply --whitespace=nowarn "$f") || { log "PATCH FAILED: $b"; exit 1; };;
    esac
  done
  log "source: image tree $(cut -c1-8 "$OUT/src_head.txt") + patches/"
else
  log "no git tree at $NS: cannot make a pristine source"; exit 1
fi
(cd "$SRC" && git apply --whitespace=nowarn "$R/npnr/patches/npnr-async-timing.patch") || { log "npnr patch FAILED"; exit 1; }
log "npnr patch applied ($(sha256sum < "$R/npnr/patches/npnr-async-timing.patch" | cut -c1-16))"
sed -i 's/foreach (PyVer 3 36 37 38 39 310 311 312)/foreach (PyVer 3 36 37 38 39 310 311 312 313 314)/' "$SRC/CMakeLists.txt"
PYPIN=""
BPY=$(ls /usr/lib/*/libboost_python3*.so 2>/dev/null | head -1 | sed -E 's/.*libboost_python3([0-9]+)\.so$/\1/')
if [ -n "$BPY" ] && [ -x "/usr/bin/python3.$BPY" ]; then
  PYINC=$("/usr/bin/python3.$BPY" -c 'import sysconfig; print(sysconfig.get_paths()["include"])')
  PYLIB=$("/usr/bin/python3.$BPY" -c 'import sysconfig, os; print(os.path.join(sysconfig.get_config_var("LIBDIR"), sysconfig.get_config_var("LDLIBRARY")))')
  PYPIN="-DPython3_EXECUTABLE=/usr/bin/python3.$BPY -DPython3_INCLUDE_DIR=$PYINC -DPython3_LIBRARY=$PYLIB"
fi
cmake -S "$SRC" -B "$SRC/build" -DCMAKE_INSTALL_PREFIX="$RUNS/inst" -DARCH=xilinx $PYPIN -DUSE_OPENMP=ON \
  -DBUILD_GUI=OFF -DBUILD_TESTS=OFF > "$OUT/cmake.txt" 2>&1 || { log "cmake FAILED"; tail -20 "$OUT/cmake.txt"; exit 1; }
make -C "$SRC/build" -j"$J" nextpnr-xilinx > "$RUNS/make.txt" 2>&1 || { log "make FAILED"; grep -m20 'error' "$RUNS/make.txt" > "$OUT/make_errors.txt"; exit 1; }
log "built: $(sha256sum < "$SRC/build/nextpnr-xilinx" | cut -c1-16)"
# the shadow toolchain, made aside and swapped in
NEW=$DST.new.$$; rm -rf "$NEW"; mkdir -p "$NEW/openxc7/bin"
for f in "$TC"/*; do [ "$(basename "$f")" = openxc7 ] || ln -s "$f" "$NEW/"; done
for f in "$TC"/openxc7/* "$TC"/openxc7/.patches.sha; do
  [ -e "$f" ] || continue
  case "$(basename "$f")" in bin|export.sh) ;; *) ln -s "$f" "$NEW/openxc7/";; esac; done
for f in "$TC"/openxc7/bin/*; do [ "$(basename "$f")" = nextpnr-xilinx ] || ln -s "$f" "$NEW/openxc7/bin/"; done
cp "$SRC/build/nextpnr-xilinx" "$NEW/openxc7/bin/nextpnr-xilinx"
if [ -f "$TC/openxc7/export.sh" ]; then sed "s|$TC|$DST|g" "$TC/openxc7/export.sh" > "$NEW/openxc7/export.sh"
else printf 'export TC=%s\nexport PATH=%s/openxc7/bin:$PATH\n' "$DST" "$DST" > "$NEW/openxc7/export.sh"; fi
mkdir -p "$SHARED/npnr/tc"; rm -rf "$DST"; mv "$NEW" "$DST"
cp "$DST/openxc7/export.sh" "$OUT/export.sh.txt"
TC=$DST BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1; rc=$?
log "toolchain.sh rc $rc: $(grep -c '^  ok' "$OUT/toolchain.txt") ok, $(grep -c MISSING "$OUT/toolchain.txt") missing"
[ $rc -eq 0 ] || exit 1
# the proof: the desktop's route on this tree, to the byte
export BQ_RUNS=$RUNS/bq BQ_LANE=bq
TC=$DST ALLOW_SLOW=1 research/tools/suite/board_rebuild.sh research/data/suite/board/v14_1b/binary_search.spec > "$OUT/repro.txt" 2>&1
log "bench clock, pin-inclusive (expected 91.02): $(grep -oP "(?<=Max frequency for clock 'fclk0_bufg': )[0-9.]+" "$BQ_RUNS"/wt/bq/cells/build/hw/binary_search_bench_gen/pnr.log 2>/dev/null | tail -1)"
log "repro: $(tail -1 "$OUT/repro.txt")"
grep -q "sdf 27c6fabb, not 49bac850" "$OUT/repro.txt" || { log "NOT THE DESKTOP'S ROUTE: do not use $V"; rm -rf "$DST"; exit 1; }
# proof 2 (reported, not gating: board_rebuild.sh refuses a changed route by design, and prints its sdf)
B2=$RUNS/bq2; mkdir -p "$B2"
NEXTPNR_SIZE_SET=$R/npnr/data/sizing/sizeset_v14bs1.tsv TC=$DST ALLOW_SLOW=1 BQ_RUNS=$B2 BQ_LANE=bq \
  research/tools/suite/board_rebuild.sh research/data/suite/board/v14_1b/binary_search.spec > "$OUT/sizeset.txt" 2>&1
grep -h "sizer: " "$B2"/wt/bq/cells/build/hw/binary_search_bench_gen/pnr.log > "$OUT/sizeset_sizer.txt" 2>/dev/null
log "sizeset: $(tail -1 "$OUT/sizeset.txt" | cut -c1-120); untrimmed fasm $(md5sum < "$B2"/hw/bq_binary_search_1/binary_search_bench_gen.fasm 2>/dev/null | cut -c1-8) (desktop x34: sdf 24e668aa, fasm 5f8999e1)"
# proof 3 (reported): the re-place. The same spec at --freq 100 (TARGET_MHZ=100) with a sizer that never runs a rule
# (/bin/false): every first route misses 100, so the run re-places on seeds 101 .. 701. Deterministic, so this build
# must do what the desktop's (tc/x34, this tree) did: 7 re-places, bench clocks 91.02, 92.24, 91.59, 88.72, 93.28,
# 87.88, 90.12, 90.07 MHz, then the last attempt's refusal "sizer: TIMING FAILED: 90.07 MHz < 100.00 MHz target"
# (board_rebuild: build FAILED, as intended; ~10 min). PNR_TIMEOUT covers the attempts (build_bench.sh's 420 s bounds
# the whole run).
B3=$RUNS/bq3; mkdir -p "$B3"
TARGET_MHZ=100 PNR_TIMEOUT=3600 NEXTPNR_SIZER=/bin/false NEXTPNR_SIZER_DIR=$B3/sizer TC=$DST ALLOW_SLOW=1 \
  BQ_RUNS=$B3 BQ_LANE=bq research/tools/suite/board_rebuild.sh research/data/suite/board/v14_1b/binary_search.spec \
  > "$OUT/replace.txt" 2>&1
grep -h "re-place\|sizer: \|Max frequency for clock 'fclk0" "$B3"/wt/bq/cells/build/hw/binary_search_bench_gen/pnr.log \
  > "$OUT/replace_log.txt" 2>/dev/null
cp "$B3/sizer/summary.txt" "$OUT/replace_summary.txt" 2>/dev/null
log "replace: $(grep -c 're-place: attempt [0-9] of 8 starts' "$OUT/replace_log.txt") re-place(s); bench clocks $(grep -o 'bench_clock [0-9.]*' "$OUT/replace_summary.txt" 2>/dev/null | cut -d' ' -f2 | tr '\n' ' '); $(grep -o 'TIMING FAILED: [0-9.]* MHz < [0-9.]*' "$OUT/replace_log.txt" | head -1) (desktop x34: 7; 91.0167 92.2424 91.5919 88.7233 93.2836 87.8812 90.1226 90.0739; TIMING FAILED: 90.07 MHz < 100.00)"
log "ready: TC=\$SHARED/npnr/tc/$V"
