#!/usr/bin/env bash
# stage_m152.sh -- v34b's check (d) needs data/holddyn's local research tree and mul_example's staged export, which the
# storage sweep deleted with runs/holddyn.  Made again as data/holddyn/stage.sh made them, for mul_example only:
# runs/holddyn/rtree = a worktree of repo at ec1908c88c + the 9 dynsta patches (C-locale order); front_same.sh passes
# --dynamatic (the desktop's Dynamatic, read only); the staged export into runs/holddyn/shared/dyn38/front_v22/mul_example;
# then the manifest lines are checked.  The path-only lines (est.txt's "fixture:" line, export.log) cannot match a
# farm hash: as data/holddyn did, their hashes in rtree's manifest are replaced by the local ones (listed in
# runs/holddyn/manifest_local.txt).  Under scratch/arm.lock, nice 10.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; R=$D/runs/holddyn/rtree; SH=$D/runs/holddyn/shared
. ~/.venvs/afpga/bin/activate
export DYN=$HOME/dev2/proj/asyncfpga3/dynamatic DYNAMATIC_DIR=$HOME/dev2/proj/asyncfpga3/dynamatic   # dynamatic_est.py finds Dynamatic by DYNAMATIC_DIR (no ~/dynamatic here)
mkdir -p "$D/runs/holddyn"
[ -f "$SH/staged_ok" ] && { echo "already staged ($SH/staged_ok)"; exit 0; }
if [ ! -d "$R" ]; then
  git -C "$D/repo" worktree add -q --detach "$R" ec1908c88c || exit 1
  ( cd "$R" && for p in $(LC_ALL=C ls research/data/static/patches/dynsta/*.patch); do git apply "$p" || { echo "patch $p FAILED"; exit 1; }; done ) || exit 1
fi
mkdir -p "$R/build/frontend" "$SH/dyn38"
rm -rf "$R/build/frontend/mul_example"; cp -r "$R/cloud/fixtures/frontend/mul_example" "$R/build/frontend/mul_example"
f=research/tools/dynsame/front_same.sh
grep -q -- '--dynamatic "\$DYN"' "$R/$f" || sed -i 's|dyn_export.py" "\$W/hw.mlir" "\$W/v"|dyn_export.py" "$W/hw.mlir" "$W/v" --dynamatic "$DYN"|' "$R/$f"
echo "front_same.sh --dynamatic lines: $(grep -c -- '--dynamatic "\$DYN"' "$R/$f")"
cd "$R"
[ -n "${STAGE_NOLOCK:-}" ] || { exec 9> "$D/scratch/arm.lock"; flock 9; }   # not a flow lane: run beside one with STAGE_NOLOCK=1
DYN38_J=1 nice -n 10 research/tools/dynsame/front_same.sh "$SH/dyn38/front_v22" mul_example > "$D/runs/holddyn/stage_m152.log" 2>&1
echo "front_same.sh rc $?"
MF=research/data/dynsame/front_v22_manifest.sha256; K=mul_example
grep " \./$K/" "$R/$MF" > "$SH/manifest_front_v22_$K.sha256"
( cd "$SH/dyn38/front_v22" && sha256sum -c "$SH/manifest_front_v22_$K.sha256" 2>&1 | grep -v ': OK$' ) > "$SH/manifest_front_v22_$K.txt"
echo "manifest front_v22/$K: $(wc -l < "$SH/manifest_front_v22_$K.sha256") lines, not OK: $(grep -c . "$SH/manifest_front_v22_$K.txt")"
cat "$SH/manifest_front_v22_$K.txt"
: > "$D/runs/holddyn/manifest_local.txt"
while IFS= read -r l; do
  p=${l%%: *}
  case "$p" in */est.txt|*/export.log)
    h=$(cd "$SH/dyn38/front_v22" && sha256sum "$p" | cut -d' ' -f1)
    old=$(grep -F "  $p" "$R/$MF" | head -1 | cut -d' ' -f1)
    sed -i "s|^$old  $p\$|$h  $p|" "$R/$MF"
    echo "$p: farm $old -> local $h" >> "$D/runs/holddyn/manifest_local.txt";;
  *) echo "manifest line NOT a path-only file: $l";;
  esac
done < "$SH/manifest_front_v22_$K.txt"
cat "$D/runs/holddyn/manifest_local.txt"
grep " \./$K/" "$R/$MF" > "$SH/manifest_front_v22_$K.sha256"
( cd "$SH/dyn38/front_v22" && sha256sum -c --quiet "$SH/manifest_front_v22_$K.sha256" ) && echo "manifest front_v22/$K now OK" && touch "$SH/staged_ok"
