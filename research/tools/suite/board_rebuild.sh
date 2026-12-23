#!/usr/bin/env bash
# board_rebuild.sh SPEC -- rebuild one route of the automatic flow for the board, byte for byte, and put its bitstream
# where cells/hw/loop_cost.sh reads it (cells/build/hw/K_bench_gen/K_bench_gen.bit).  Exit 0 only when the route and
# the trimmed bits are the ones SPEC names; any mismatch exits 1 and copies nothing.
#
# SPEC (research/data/suite/board/*.spec) is a few KEY=VALUE lines:
#   K      the kernel                         SEED   the iteration's placer seed (the loop's seed_I.txt)
#   SIZES  the iteration's sizes (repo path)  TRIMS  the route's recorded trims, MACRO=LEN per line (repo path; may be -)
#   MLIR   formal's proved rewrite (repo path, the flow's AUTO_PROVED_RW memo output) or -
#   ENV    the build's bdc knobs besides BDC_AUTO=1 (the loop's search structure, e.g. BDC_FORK_OUT_LINK=...), and
#          the trim step's naming (TRIM_STAGEFIX=1 / BD_DEFINES=-DBD_SYMTRIM for a route of flows v11 on)
#   SDF    md5 (first 8) of the route's SDF   FASM   md5 (first 8) of the trimmed FASM (the bits the flow judged)
#   BIT / BITCFG (optional, 2026-12-23; research/tools/suite/attach_bits.py) the route's SHIPPED bitstream (repo path of
#          a .bit.xz) and the md5 of its configuration payload (research/tools/suite/bitcfg.py: the .bit file's own md5
#          changes with the path and date in its header). board_suite.sh programs BIT without a rebuild; here, a spec
#          with BITCFG is a rebuild SAMPLE: the rebuilt bits' BITCFG must equal it, or nothing is copied (exit 1).
#   INPLACE (optional, 2026-12-05; mk_board_specs.py --inplace) 1 for a route of flow v17t8 on, sized INSIDE nextpnr:
#          SIZES is the iteration's start_I.vh and the build runs nextpnr's sizer (NEXTPNR_SIZER=research/tools/inplace/
#          size_step.sh, a fresh NEXTPNR_SIZER_DIR, SZ_R, SZ_START), exactly as research/tools/auto/auto_size.sh's build()
#          runs it, with ENV (the part's whole export line) as the sizer's knobs; nextpnr's sizer reproduces its route
#          (auto_size.sh's header). The sdf check below is what says it did. Needs a nextpnr with the sizer (a16 on).
# The build is the flow's own: research/tools/fifteen/lane2.sh with LANE_NORUN=1 (a private worktree at this checkout,
# cells/hw/build_bench.sh with BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=SIZES, NEXTPNR_SEED=SEED,
# BDC_AUTO_REWRITES=0, MLIR_OVERRIDE=MLIR), then the trims by LUT INIT only (research/tools/auto/trim_lines.py
# --partial, as auto_size.sh's trim_route re-applies them) and the bitstream as auto_size.sh's mkbit makes it.
# Needs $TC with cells/verify/toolchain.sh passing (checked first).  Work files: ${BQ_RUNS:-$HOME/runs/bq}/; the build
# worktree is lane ${BQ_LANE:-bq} (one worktree, ~250 MB, reused by every rebuild; set BQ_LANE per worker to run several).
# THE ROUTED-FILE CACHE (owner 2026-12-22 22:05 UTC; research/tools/rcache/README.md): the build's outputs (what lane2.sh
# leaves: the untrimmed bit / fasm / routed json, the SDF, kernel_bench.v, the prjxray SDF, and for INPLACE=1 the sizer's
# last round with its sizes.vh) are ONE packed file per route on scratch, named by the route's identity (rcache.py
# key-ours: the spec's SDF and FASM md5s, $TC's nextpnr fingerprint, the spec's inputs digest).  An entry that exists is
# unpacked in place of the build (its members' md5s checked first), and then EVERYTHING below the build runs as after a
# build: the spec's SDF md5, the trims, the trimmed-fasm md5, the bitstream from that fasm, ffmux_scan.  An entry that
# fails any of those checks is refused (moved aside), the route is built, and the entry replaced.  A route that is built
# and passes every check fills its entry (temp file + rename).  The line before the last says which: "board_rebuild:
# rcache hit NAME" / "rcache filled NAME" / "rcache not cached (why)".  No setting turns the cache off for a flow.
# --fresh (the first argument): build even when an entry exists, and replace the entry with the build's when it passes:
# for a check that THIS checkout rebuilds a spec (a cache hit cannot answer that). No farm task body passes it.
set -uo pipefail
FRESH=0; [ "${1:-}" = --fresh ] && { FRESH=1; shift; }
R=$(cd "$(dirname "$0")/../../.." && pwd); SPEC=$(readlink -f "$1")
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}; export TC
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
K=$(get K); S=$(get SEED); Z=$(get SIZES); TR=$(get TRIMS); M=$(get MLIR); XE=$(get ENV); WS=$(get SDF); WF=$(get FASM)
IP=$(get INPLACE); WB=$(get BITCFG)
[ -n "$K" ] && [ -n "$S" ] && [ -n "$Z" ] && [ -n "$WS" ] && [ -n "$WF" ] || { echo "board_rebuild: $SPEC lacks a key"; exit 2; }
"$R/cells/verify/toolchain.sh" > /dev/null 2>&1 || { echo "board_rebuild: cells/verify/toolchain.sh FAILED: nothing built here is the route"; exit 1; }
export RUNS=${BQ_RUNS:-$HOME/runs/bq}; N=bq_${K}_$S; D=${K}_bench_gen; H=$RUNS/hw/$N
mkdir -p "$RUNS"
cd "$R"
if [ "$M" != - ] && [ -n "$M" ]; then export MLIR_OVERRIDE=$M; else unset MLIR_OVERRIDE; fi
# lane2.sh resolves its VECFILE argument (readlink -f under set -e) even with LANE_NORUN=1, where it is not used: give it
# one that exists (a Dynamatic test kernel has no kernels/K/)
VF=kernels/$K/vec.hex; [ -f "$R/$VF" ] || VF=research/data/suite/vec/$K.hex; [ -f "$R/$VF" ] || VF=$SPEC
if [ "$IP" = 1 ]; then
  grep -aq NEXTPNR_SIZER_DIR "$TC/openxc7/bin/nextpnr-xilinx" || { echo "board_rebuild: INPLACE=1 but \$TC's nextpnr has no sizer"; exit 1; }
fi
SDZ=$RUNS/sizer/$N; RD=$RUNS/r/$N; RC=$R/research/tools/rcache/rcache.py
# the prjxray SDF (r/xray.sdf) is the one file of the entry made by repo code after the route (cells/gls/fid's
# xray_delay.py): the entry keeps the md5 of that code (r/xray_tool.txt); a hit made with other code recomputes it here
XT=$(cat "$R"/cells/gls/fid/*.py 2>/dev/null | md5sum | cut -c1-16)
xray() { PYTHONPATH=$TC/openxc7-src/prjxray python3 "$R/cells/gls/fid/xray_delay.py" --routed "$H/${D}_routed.json" \
  --sdf "$H/$D.sdf" --out "$RD/xray.sdf" > "$RD/xray.log" 2>&1; }
build() {   # the flow's build: lane2.sh (+ nextpnr's sizer for INPLACE=1)
  local SZE=""
  if [ "$IP" = 1 ]; then
    rm -rf "$SDZ"
    SZE="NEXTPNR_SIZER=$R/research/tools/inplace/size_step.sh NEXTPNR_SIZER_DIR=$SDZ SZ_R=$R SZ_START=$R/$Z"
  fi
  # shellcheck disable=SC2086
  env LANE_NORUN=1 BDC_AUTO_REWRITES=0 research/tools/fifteen/lane2.sh "${BQ_LANE:-bq}" "$N" "$K" "$R/$Z" "$S" "$VF" \
    BDC_AUTO=1 $XE $SZE > "$RUNS/$N.build.txt" 2>&1 || { echo "board_rebuild: build FAILED ($(tail -1 "$RUNS/$N.build.txt"))"; exit 1; }
}
WHY=""
checks() {   # everything after the build, up to the trimmed-fasm check; on a failure: WHY = the message, return 1
  local f
  sdf=$(md5sum < "$H/$D.sdf" 2>/dev/null | cut -c1-8)
  [ "$sdf" = "$WS" ] || { WHY="board_rebuild: sdf $sdf, not $WS: NOT the route judged (do not use it)"; return 1; }
  for f in "${D}_routed.json" "$D.fasm"; do [ -s "$H/$f" ] || { WHY="board_rebuild: no $f in $H"; return 1; }; done
  cp "$H/${D}_routed.json" "$H/${D}_routed.untrimmed.json"; cp "$H/$D.fasm" "$H/$D.untrimmed.fasm"
  # The build's .bit is the UNTRIMMED circuit's: moved out of the way here, so that a .bit is left in $H only by a rebuild
  # that passed every check below (the bit is always made again from the checked trimmed fasm). 2026-11-30: after a refusal
  # at the fasm check, a strict GLS gate ran on the untrimmed .bit left here, against the trimmed json, and judged circuits
  # the board would never run (research/JOURNAL.md 2026-11-30).
  [ -f "$H/$D.bit" ] && mv "$H/$D.bit" "$H/$D.untrimmed.bit"
  if [ "$TR" != - ] && [ -n "$TR" ]; then
    # the trims see the spec's ENV, as the flow's trim step saw the flow's: trim_lines.py names a multi-stage link's
    # _SDELAY line by the stage-aware rule only under TRIM_STAGEFIX=1 / AUTO_OVERBUILD / BD_SYMTRIM (flows v11 on), and
    # without them those recorded trims map to no chain (2026-11-22: a v11 late route rebuilt here left 10 stage lines
    # untrimmed -- bits that were never judged; items 42-45, all flow v10 routes, had no refusal)
    env $XE python3 research/tools/auto/trim_lines.py --partial "$H/${D}_routed.untrimmed.json" "$H/$D.untrimmed.fasm" \
      "$H/${D}_routed.json" "$H/$D.fasm" $(cat "$R/$TR") > "$H/trim.log" 2>&1 || { WHY="board_rebuild: trim FAILED (see $H/trim.log)"; return 1; }
    # every recorded trim was applied once on the judged route (the flow records only what it applied), so a refusal
    # here means a different naming or a different route: never the judged bits
    grep -q '^REFUSED' "$H/trim.log" && { WHY="board_rebuild: $(grep -c '^REFUSED' "$H/trim.log") recorded trim(s) refused (see $H/trim.log): NOT the bits judged"; return 1; }
  fi
  fa=$(md5sum < "$H/$D.fasm" | cut -c1-8)
  # BQ_FASM_REPORT=1 (opt-in, 2026-11-29; unset: unchanged): a spec whose FASM is the placeholder 00000000 (the farm records
  # no trimmed-fasm md5; mk_board_specs.py --all writes one spec per judged route) is built anyway, with the md5 reported,
  # not checked: the route is still checked by its sdf and every recorded trim must apply. Not for the board: a caller
  # must check the bits another way (research/tools/corner/: P at the flow's own column must equal the recorded P).
  if [ "$fa" != "$WF" ]; then
    if [ "$WF" = 00000000 ] && [ "${BQ_FASM_REPORT:-0}" = 1 ]; then
      FANOTE="board_rebuild: trimmed fasm $fa NOT CHECKED (the spec names no judged fasm; BQ_FASM_REPORT=1)"
    else
      WHY="board_rebuild: trimmed fasm $fa, not $WF: NOT the bits judged (do not use them)"; return 1
    fi
  fi
  return 0
}
FANOTE=""
SRC=build; RCN=""; RCL=""; XR=0
RCK=$(python3 "$RC" key-ours "$SPEC" 2>&1) && RCN=$RCK || RCL="not cached ($(echo "$RCK" | tail -1 | sed 's/^rcache: //' | cut -c1-150))"
if [ -n "$RCN" ] && [ "$FRESH" = 0 ]; then
  rm -rf "$H" "$RD" "$SDZ"
  if python3 "$RC" get "$RCN" "hw/=$H/" "r/=$RD/" "sizer/=$SDZ/" > "$RUNS/$N.rcache.txt" 2>&1; then
    SRC=cache; cp "$RUNS/$N.rcache.txt" "$RUNS/$N.build.txt"
    if [ "$(cat "$RD/xray_tool.txt" 2>/dev/null)" != "$XT" ]; then   # (as lane2.sh makes it, from the untrimmed route)
      XO=$(cat "$RD/xray_tool.txt" 2>/dev/null || echo none); rm -f "$RD/xray.sdf" "$RD/xray_tool.txt"
      xray || { echo "board_rebuild: rcache: xray_delay.py FAILED on the cached route (see $RD/xray.log)"; exit 1; }
      echo "$XT" > "$RD/xray_tool.txt"; XR=1
      echo "board_rebuild: rcache: r/xray.sdf made again here (xray_delay code $XT, the entry's $XO)"
    fi
  else
    RCL="$(head -1 "$RUNS/$N.rcache.txt" | sed 's/^rcache: //' | cut -c1-200)"; rm -rf "$H" "$RD" "$SDZ"
    # a corrupt entry (a member's md5 is not the manifest's): moved aside for the record, then built and replaced
    grep -q '^rcache: REFUSED' "$RUNS/$N.rcache.txt" && python3 "$RC" refuse "$RCN" "$RCL" > /dev/null 2>&1
  fi
fi
[ "$SRC" = build ] && build
if ! checks; then
  [ "$SRC" = cache ] || { echo "$WHY"; exit 1; }
  # the placeholder FASM 00000000 without BQ_FASM_REPORT=1 fails that check whatever the bits (a build fails it the same
  # way, after routing): the caller's setting, not the entry -- the entry is kept, nothing is built
  case $WHY in *"trimmed fasm "*", not 00000000: "*)
    echo "$WHY"; echo "board_rebuild: rcache entry $RCN kept (the spec names no fasm and BQ_FASM_REPORT is not 1)"; exit 1;; esac
  # the entry is not the route the spec names (or not its bits): refused -- the check failing on it is printed here --
  # moved aside, and the route built as without a cache
  echo "board_rebuild: rcache entry $RCN REFUSED by the spec's check: ${WHY#board_rebuild: }"
  python3 "$RC" refuse "$RCN" "${WHY#board_rebuild: }" > /dev/null 2>&1
  RCL="entry $RCN REFUSED by the spec's check (${WHY#board_rebuild: }), rebuilt"; SRC=build; FANOTE=""
  rm -rf "$H" "$RD" "$SDZ"; build
  checks || { echo "$WHY"; exit 1; }
fi
[ -n "$FANOTE" ] && echo "$FANOTE"
P=xc7z010clg400-1; DB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7; PX=$TC/openxc7-src/prjxray
PYTHONPATH="$PX:$TC/openxc7/lib/python" python3 "$PX/utils/fasm2frames.py" --db-root "$DB" --part "$P" "$H/$D.fasm" \
  > "$H/$D.frames" 2> "$H/frames.log" &&
"$TC/openxc7/bin/xc7frames2bit" --part_file "$DB/$P/part.yaml" --part_name "$P" --frm_file "$H/$D.frames" \
  --output_file "$H/$D.bit" > "$H/bit.log" 2>&1 || { echo "board_rebuild: bitstream FAILED (see $H/frames.log, bit.log)"; exit 1; }
python3 research/tools/ffmux_scan.py "$H/$D.fasm" > "$H/ffmux_trimmed.txt" 2>&1 || { echo "board_rebuild: ffmux_scan flags the trimmed fasm (see $H/ffmux_trimmed.txt)"; exit 1; }
# a spec that ships its bits (BITCFG): this rebuild is the reproducibility sample, and its bits must be the shipped ones
# (bitcfg.py: the configuration payload, not the header with its path and date). A mismatch is a different toolchain,
# prjxray database or fasm2frames on one side: neither file is the bits judged until research knows which.
bc=$(python3 research/tools/suite/bitcfg.py md5 "$H/$D.bit" | sed -n 's/^BITCFG=\([0-9a-f]*\).*/\1/p')
if [ -n "$WB" ]; then
  case $bc in "$WB"*) ;; *) echo "board_rebuild: bits BITCFG ${bc:-unreadable}, not the shipped $WB: the shipped bits are NOT this rebuild's (use neither)"; exit 1;; esac
fi
O=$R/cells/build/hw/$D; mkdir -p "$O"
[ -f "$O/$D.bit" ] && cp "$O/$D.bit" "$O/$D.bit.before_bq"
cp "$H/$D.bit" "$H/$D.sdf" "$H/$D.fasm" "$O/"
if [ "$SRC" = cache ]; then
  RCL="hit $(sed -n 's/^rcache: hit //p' "$RUNS/$N.rcache.txt" | head -1)"
  # the prjxray SDF made again above (other xray_delay code than the filler's) replaces the entry's, with its code md5,
  # so the next hit under this code does not make it again (the route's members are not touched)
  if [ "$XR" = 1 ]; then
    python3 "$RC" addfile "$RCN" "r/xray.sdf=$RD/xray.sdf" "r/xray_tool.txt=$RD/xray_tool.txt" "r/xray.log=$RD/xray.log" \
      > "$RUNS/$N.rcache_xray.txt" 2>&1 && RCL="$RCL; r/xray.sdf made again, entry updated" \
      || RCL="$RCL; r/xray.sdf made again, entry NOT updated ($(tail -1 "$RUNS/$N.rcache_xray.txt" | cut -c1-120))"
  fi
elif [ -n "$RCN" ]; then   # fill: lane2.sh's outputs as it left them (the untrimmed bits), the prjxray SDF, the sizer's result
  echo "$XT" > "$RD/xray_tool.txt"
  PA=("hw/$D.sdf=$H/$D.sdf" "hw/$D.fasm=$H/$D.untrimmed.fasm" "hw/${D}_routed.json=$H/${D}_routed.untrimmed.json" "r/=$RD/")
  for f in "$D.untrimmed.bit:$D.bit" "${K}_kernel_bench.v" build.log ffmux.txt; do
    [ -f "$H/${f%%:*}" ] && PA+=("hw/${f##*:}=$H/${f%%:*}")
  done
  if [ "$IP" = 1 ]; then   # the sizer: its top-level files and its last round's (sizes.vh = the route's line lengths)
    for f in "$SDZ"/*; do [ -f "$f" ] && PA+=("sizer/$(basename "$f")=$f"); done
    ZL=$(ls -d "$SDZ"/r[0-9]* 2>/dev/null | sort -V | tail -1)
    for f in sizes.vh status.txt sizer.log chains.tsv race.txt race_pad.txt racek.txt xray.log "$ZL"/ca_*.txt; do
      f=$(basename "$f"); [ -n "$ZL" ] && [ -f "$ZL/$f" ] && PA+=("sizer/$(basename "$ZL")/$f=$ZL/$f")
    done
  fi
  if python3 "$RC" put "$RCN" --kind ours --meta "spec=${SPEC#$R/}" --meta "sdf=$sdf" --meta "fasm=$fa" "${PA[@]}" > "$RUNS/$N.rcache.txt" 2>&1; then
    RCL="${RCL:+$RCL; }filled $(sed -n 's/^rcache: filled //p' "$RUNS/$N.rcache.txt" | head -1)"
  else
    RCL="${RCL:+$RCL; }NOT filled ($(tail -1 "$RUNS/$N.rcache.txt" | cut -c1-150))"
  fi
fi
echo "board_rebuild: rcache $RCL"
echo "board_rebuild: $K seed $S OK -- sdf $sdf, trimmed fasm $fa, bit $(md5sum < "$O/$D.bit" | cut -c1-8) BITCFG ${bc:0:8}${WB:+ = the shipped} in cells/build/hw/$D/ (an older bit there: $D.bit.before_bq)"
