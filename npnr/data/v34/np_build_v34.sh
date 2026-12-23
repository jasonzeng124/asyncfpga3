#!/bin/bash
#CLUSTER array=1 cores=8 mem=16G time=90
# DRAFT, NOT FILED (scratch/v34; M5b, the in-process round following research f095e385ee / a3cb05fa07, is NOT merged
# yet: this binary's round follows research 08a7630309's rule and refuses (falls back to the step, loudly) on any other
# rule revision; file only after M5b is merged and this draft is redone with that patch).
# npnr: build nextpnr v34 on the farm image, as a shadow toolchain $SHARED/npnr/tc/v34 (the image's toolchain as
# symlinks, this binary in place of nextpnr-xilinx, its own export.sh): the one binary for research's v34 suite refresh.
# v34 = a21 + M1 / M1b (prjxray's RC delays in C++; npnr/data/rc, rcsz) + M2-M6 (the sizing rule and the race checks in
# C++, the in-place sizer's round in-process; npnr/data/rulec*, m5, m6) + hold3 (the opt-in post-route hold repair;
# npnr/data/hold, hold2, holddyn) + sel2 (the selecting cycle pass, research's "sel3"; npnr/data/cyc/sel).  Flow knobs
# (npnr/data/v34/README.md): the round is always in-process (no knob; a round it refuses or fails falls back, loudly,
# to the NEXTPNR_SIZER step); NEXTPNR_HOLD_FIX=1 (and NEXTPNR_HOLD_CHECK / NEXTPNR_HOLD_REPORT, which only report;
# unset: the hold code is not entered); NEXTPNR_CYCLE=<cmd> (unset: one pass).  Test hooks are compiled out.
# Fingerprint literals (each absent in tc/a21 and in the image's nextpnr): the two hold ones; the in-process round's
# summary line "sizer: in-process rounds: %d ok"; the race check's line "races in C++ (%s; research race scripts %s)";
# sel2's "cycle: selection: %s".
# nextpnr branch npnr-v34 c25046da (npnr-m6 f59f67fc + merge npnr-hold3 22b20282 + merge npnr-sel2 c113f55a + the
# knob commit), patch npnr/patches/v34/npnr-async-timing.patch sha256 5b9c49c893746b6be9d0e94b01a5d8bd2e5aa77648d994948e69a34ef6be77d6 (= git diff e79c6b16 npnr-v34);
# upstream bfdeaf7c + patches/ in this request's order + that patch = npnr-v34's tree (1071 files, diff -r).
# Desktop tc/v34 271b1f679c753ccf00e4562e674c650968455f7f48ae169d65bef8b36d2b7f5c (flow build), tc/v34c c1b2854e846a423799fb0dfa2ee7e7a25bf8d5aa9edd9843f8845060cccbc03d (-DRULEC_PY_COMPAT=ON, the harness build):
# desktop checks (npnr/data/v34/README.md): countloop s1 in-place lane, compat build, no env = M6's cl_m6c / M5's cl_c
# (sdf 254909f6, fasm e4aa7797; 5 rounds in-process, 0 fell back); flow build = M5's cl_f (sdf acb61192, fasm
# f0381de0); NEXTPNR_CYCLE: pass 2 ships, P 16166 -> 15359 = sel2's desktop result (sdf 48dfc394, fasm 8d96ed07), both
# passes in-process; NEXTPNR_HOLD_FIX=1 on mul_example s2: PASS 0.0 / 0 = hold3 (fasm 4c9d7a44fa27), off = a21's
# (fasm e71f3953af2f), the check = hold_fast.py on 2135 endpoints before and after; test build: a forced round
# failure falls back loudly to the step and gives the same route, planted rule / race errors caught where planted.
# Proof (gates "ready"): every toolchain.sh fingerprint, the five literals in the binary, and flow v14's binary_search
# s1 rebuilt with the sizer off giving a18's route to the byte (np_build_a18's gate: sdf 27c6fabb, 91.02 MHz).
set -uo pipefail
V=v34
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
(cd "$SRC" && git apply --whitespace=nowarn "$R/npnr/patches/v34/npnr-async-timing.patch") || { log "npnr patch FAILED"; exit 1; }
log "npnr patch applied ($(sha256sum < "$R/npnr/patches/v34/npnr-async-timing.patch" | cut -c1-16))"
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
# each part is in this binary (its literal: none of them is in tc/a21 or in the image's nextpnr)
fp() { grep -qaF -- "$2" "$DST/openxc7/bin/nextpnr-xilinx" || { log "$1 fingerprint MISSING: do not use $V"; rm -rf "$DST"; exit 1; }; log "$1 fingerprint: ok"; }
fp hold "hold_fix: same-clock flop hold repaired by an INT-tile detour"
fp hold3 "hold_fix: hold3: registered DSP48E1 arcs in the check, a wider second detour search"
fp in-process-round "sizer: in-process rounds: %d ok"
fp race "races in C++ (%s; research race scripts %s)"
fp cycle "cycle: selection: %s"
# the proof: the desktop's route on this tree, to the byte
export BQ_RUNS=$RUNS/bq BQ_LANE=bq
TC=$DST ALLOW_SLOW=1 research/tools/suite/board_rebuild.sh research/data/suite/board/v14_1b/binary_search.spec > "$OUT/repro.txt" 2>&1
log "bench clock, pin-inclusive (a18 / x34: 91.02): $(grep -oP "(?<=Max frequency for clock 'fclk0_bufg': )[0-9.]+" "$BQ_RUNS"/wt/bq/cells/build/hw/binary_search_bench_gen/pnr.log 2>/dev/null | tail -1)"
log "repro: $(tail -1 "$OUT/repro.txt")"
grep -q "sdf 27c6fabb, not 49bac850" "$OUT/repro.txt" || { log "NOT THE DESKTOP'S ROUTE: do not use $V"; rm -rf "$DST"; exit 1; }
log "ready: TC=\$SHARED/npnr/tc/$V"
exit 0
