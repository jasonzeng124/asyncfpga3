#!/bin/bash
#CLUSTER array=1 cores=8 mem=16G time=90
# Filed 12-24 (research PROGRAM open work 8: the farm switches to the C++ round at m11): research's build of m11, the C++ round at research's suite refresh pin
# c2d4f478bc3 (v34.1b, rule code 9e84d69e6af3), whose size_step.sh runs the corner sign-off, in-process (no fallback by
# hash at that tree).  npnr: build nextpnr m11 on the farm image, as a shadow toolchain $SHARED/npnr/tc/m11 (the image's
# toolchain as symlinks, this binary in place of nextpnr-xilinx, its own export.sh).
# m11 = npnr-m10 (m9's whole C++ round with the corner sign-off + npnr-v34b: hold3, sel2, the knobs removed,
# NEXTPNR_NET_WEIGHTS gone, the missing-JSON refusal; the flow build's 1e-6 ps residue tolerance, extended to the
# sign-off's and A'j's decisions and counted; corner_audit's sign-off label b1_c0_i0; npnr/data/m10/) merged with
# npnr-v341b (research v34.1b in the round: sdf_unescape, READ_FIRST, carrydi -- the xray SDF's CARRY4 DI -> CO / O arcs --,
# racehole's R! row and race_find's nofind lines, rev2fix P1 (G-sdf / S-cut rows), P2 (Ix's close at EARLY), P3
# (write_corner's [min, max], the twin's clamp), P4 (the X row); REV moved to c2d4f478bc3; npnr/data/v341b/).
# research c100d8aad5 (v34.1a) is refused by name (its round falls back to the step; npnr-m10 is the build for it).
# divack4 (v34.1b's ACK CUT, formal A119) is NOT ported: a design with a "<unit>.uhold$LUT5" cell (the divider's
# fractured uhold, every launch ack_cut can cut) is refused by the in-process round, and each of its rounds falls back,
# loudly, to research's own step (size_step.sh), which computes it.  So divack4 kernels (the divider kernels, e.g.
# test_divui) are sized by research's Python, the others in-process.
# The residue tolerance covers v341b's new decisions by construction: they compare SDF integers (P3's swap and clamp),
# counts (P1, P4, racehole) or take a minimum's value (P2); the compat build compares exactly; no knob.
# Flow knobs as v34: the round always in-process (a round it refuses or fails falls back, loudly, to the NEXTPNR_SIZER
# step); NEXTPNR_HOLD_FIX=1 (NEXTPNR_HOLD_CHECK / NEXTPNR_HOLD_REPORT only report); NEXTPNR_CYCLE=<cmd>.
# Fingerprint literals (each absent in tc/a21 and in the image's nextpnr): v34b's seven (the two hold ones; "sizer:
# in-process rounds: %d ok"; "races in C++ (%s; research race scripts %s)"; "cycle: selection: %s"; M5b's verdict
# "verdict: %s -- %d sized row(s) below slack"; the residue line "comparison(s) within %g ps of their bound read as at
# the bound"), the corner sign-off's two (absent in tc/v34b too): "the v34 sign-off at %s" and "join dip gate
# (research's signoff_size.py --dip-gate): ", v341b's carrydi line (absent in tc/m10 too): "CARRY4 DI arcs incomplete:
# %zu cell(s) with no IOPATH to put them after", and m11's own refusal of c100d8aad5 (absent in tc/v341b too):
# "npnr-m10 is the build for c100d8aad5".
# hold_fix (NEXTPNR_HOLD_FIX=1) keeps the xray model before v34.1b (xray_rc::Options::v341b false: every backslash dropped,
# no DI lines, port B at WRITE_FIRST), as research's dynsta hold check runs it (ec1908c88c + its xray_delay.patch); the
# sizer's round follows c2d4f478bc3.  With the merge alone hold_fix lost Dynamatic's DSP clock rows (625 at -inf ps).
# nextpnr branch npnr-m11 3e539126 (merge ec97119f = npnr-m10 aa3449b3 + npnr-v341b 0951e291, then the hold_fix model), patch
# npnr/patches/m11/npnr-async-timing.patch sha256 5c67db8eae0b7b51aba69e8d19ef45989fc96703f8a9294c2ea997059013232f (= git diff e79c6b16 npnr-m11).
# Desktop tc/m11 3063c85359a5dc7d404d754ef3626a9d5b0a379608f014aac64b29d0507773dc (flow build), tc/m11c edcbdc713abc4a3a0fbca675e5f9c16e20a9cebfaaadd63d85479e37b4c4cbac (-DRULEC_PY_COMPAT=ON, the harness build),
# tc/m11t 75134eb09599d33d107f386a794c15496d4cfafcd3d08b0367cf4d96d4b45044 (compat + -DNPNR_TEST_HOOKS=ON).
# Desktop checks (npnr/data/m11/README.md), all on 3e539126: toolchain.sh 10/10 x3; the 13 literals; farm source path 0 lines;
# c2d4f478bc3 check 1 (xray SDF) 10/10 byte-equal, check 2 (rows, compat round) 12/12 = v341b, trees differ only in
# label / timings; flow round status = compat on 12/12 (2 rule-own residue decisions); hold_fix's xray model = c100d8aad5's
# xray_delay.py 10/10; tm s2 (tc/m11c) sdf dbe85ae6 fasm 5c5ebe43 = v341b's, 0 fell back; horner s2 5/5 in-process, rule
# 45-56 s; divui 3/3 refused + fell back, = the fixture; mul_example task 152 hold fix PASS 0.0 ps (13 -> 0, fasm
# 4c9d7a44fa27), off = tc/a21 (fasm e71f3953af2f); tc/m11t faults fall back with tm_m11c's route.
# Proof (gates "ready"): every toolchain.sh fingerprint, the eleven literals in the binary, and flow v14's binary_search
# s1 rebuilt with the sizer off giving a18's route to the byte (np_build_a18's gate: sdf 27c6fabb, 91.02 MHz).
set -uo pipefail
V=m11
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
(cd "$SRC" && git apply --whitespace=nowarn "$R/npnr/patches/m11/npnr-async-timing.patch") || { log "npnr patch FAILED"; exit 1; }
log "npnr patch applied ($(sha256sum < "$R/npnr/patches/m11/npnr-async-timing.patch" | cut -c1-16))"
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
fp verdict "verdict: %s -- %d sized row(s) below slack"
fp residue "comparison(s) within %g ps of their bound read as at the bound"
fp signoff "the v34 sign-off at %s"
fp signoff-dip "join dip gate (research's signoff_size.py --dip-gate): "
fp carrydi "CARRY4 DI arcs incomplete: %zu cell(s) with no IOPATH to put them after"
fp m11 "npnr-m10 is the build for c100d8aad5"
# the proof: the desktop's route on this tree, to the byte
export BQ_RUNS=$RUNS/bq BQ_LANE=bq
TC=$DST ALLOW_SLOW=1 research/tools/suite/board_rebuild.sh research/data/suite/board/v14_1b/binary_search.spec > "$OUT/repro.txt" 2>&1
log "bench clock, pin-inclusive (a18 / x34: 91.02): $(grep -oP "(?<=Max frequency for clock 'fclk0_bufg': )[0-9.]+" "$BQ_RUNS"/wt/bq/cells/build/hw/binary_search_bench_gen/pnr.log 2>/dev/null | tail -1)"
log "repro: $(tail -1 "$OUT/repro.txt")"
grep -q "sdf 27c6fabb, not 49bac850" "$OUT/repro.txt" || { log "NOT THE DESKTOP'S ROUTE: do not use $V"; rm -rf "$DST"; exit 1; }
log "ready: TC=\$SHARED/npnr/tc/$V"
exit 0
