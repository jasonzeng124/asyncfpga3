#!/bin/bash
#CLUSTER array=1 cores=8 mem=16G time=90
# Filed 12-23 for research's build (a) (v34b as its own A/B toolchain; first use hold3 on Dynamatic's routes, where
# no sizing round runs). On research's pin 5b6a08845e every in-process round refuses by hash and falls back,
# loudly, to the pin's own size_step.sh (check (g)), so sized results there are the Python's; the C++ round at the pin
# (npnr-m9: m8 + the corner sign-off) comes in a later build.
# npnr: build nextpnr v34b on the farm image, as a shadow toolchain $SHARED/npnr/tc/v34b (the image's toolchain as
# symlinks, this binary in place of nextpnr-xilinx, its own export.sh): the binary for research's v34 suite refresh.
# v34b = v34 (a21 + M1 / M1b + M2-M6 + hold3 + sel2, the knobs removed, test hooks compile-time only) + M5b (the round
# at research a3cb05fa07 + R1 1-3: corner_audit's verdict, gap triage, rule S, Ch = best + delta on the raw arcs; the
# review of npnr-v34's fail-open items closed) + R1 item 2 in the C++ race check + NEXTPNR_NET_WEIGHTS removed + the
# flow build's residue tolerance (1e-6 ps against slack) + a missing routed JSON refused (npnr/data/v34b/README.md).
# Flow knobs as v34: the round always in-process (a round it refuses or fails falls back, loudly, to the NEXTPNR_SIZER
# step); NEXTPNR_HOLD_FIX=1 (NEXTPNR_HOLD_CHECK / NEXTPNR_HOLD_REPORT only report); NEXTPNR_CYCLE=<cmd>.
# Fingerprint literals (each absent in tc/a21, in tc/v34 where marked, and in the image's nextpnr): the two hold ones;
# "sizer: in-process rounds: %d ok"; "races in C++ (%s; research race scripts %s)"; "cycle: selection: %s"; M5b's
# verdict "verdict: %s -- %d sized row(s) below slack" (not in tc/v34); v34b's residue line "comparison(s) within %g ps
# of their bound read as at the bound" (not in tc/v34).
# nextpnr branch npnr-v34b 5960a99c (npnr-v34 c25046da + merge npnr-m5b fa4b9d09 + 5 commits), patch
# npnr/patches/v34b/npnr-async-timing.patch sha256 6d66c06c98e6eee7ee760e825cb0ed3a4c13b1d6f956f185324e224cb36b81a1 (= git diff e79c6b16 npnr-v34b);
# upstream bfdeaf7c + patches/ in this request's order + that patch = npnr-v34b's tree (1072 files, diff -r).
# Desktop tc/v34b c40156b7cee341a2 (flow build), tc/v34bc 33454001697f107c (-DRULEC_PY_COMPAT=ON, the harness build).
# Desktop checks (npnr/data/v34b/README.md): (a) compat countloop s1 at a3cb05fa07 + R1 1-3 = M5b's
# Python lane (f095e385ee) and compat lane, every round file (route 254909f6); (b) flow = M5b's cl_fA (acb61192), 0 residue decisions; (c) the sel2
# cycle pass ships pass 2 (48dfc394); (d) hold fix 13 -> 0 failing (fasm 4c9d7a44fa27), dsp_cmp 2135 / 2135; (e) the
# test build's hooks (forced failure, sizer and race negative controls, an unresolved xray element plus a missing routed
# JSON) fall back or are caught, routes = (a); (g) on the pin 5b6a08845e every round refuses by hash and falls back.
# Proof (gates "ready"): every toolchain.sh fingerprint, the seven literals in the binary, and flow v14's binary_search
# s1 rebuilt with the sizer off giving a18's route to the byte (np_build_a18's gate: sdf 27c6fabb, 91.02 MHz).
set -uo pipefail
V=v34b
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
(cd "$SRC" && git apply --whitespace=nowarn "$R/npnr/patches/v34b/npnr-async-timing.patch") || { log "npnr patch FAILED"; exit 1; }
log "npnr patch applied ($(sha256sum < "$R/npnr/patches/v34b/npnr-async-timing.patch" | cut -c1-16))"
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
# the proof: the desktop's route on this tree, to the byte
export BQ_RUNS=$RUNS/bq BQ_LANE=bq
TC=$DST ALLOW_SLOW=1 research/tools/suite/board_rebuild.sh research/data/suite/board/v14_1b/binary_search.spec > "$OUT/repro.txt" 2>&1
log "bench clock, pin-inclusive (a18 / x34: 91.02): $(grep -oP "(?<=Max frequency for clock 'fclk0_bufg': )[0-9.]+" "$BQ_RUNS"/wt/bq/cells/build/hw/binary_search_bench_gen/pnr.log 2>/dev/null | tail -1)"
log "repro: $(tail -1 "$OUT/repro.txt")"
grep -q "sdf 27c6fabb, not 49bac850" "$OUT/repro.txt" || { log "NOT THE DESKTOP'S ROUTE: do not use $V"; rm -rf "$DST"; exit 1; }
log "ready: TC=\$SHARED/npnr/tc/$V"
exit 0
