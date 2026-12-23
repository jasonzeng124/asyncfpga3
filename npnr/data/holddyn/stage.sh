#!/usr/bin/env bash
# stage.sh -- the staged Dynamatic exports the four local routes need, made as research made them (research/tools/dyn38/
# front.sh for FR=front, research/tools/dynsame/front_same.sh for front_v22 / front_u4), in the research tree
# runs/holddyn/rtree (ec1908c88c + the 9 dynsta patches), DYN = the desktop's Dynamatic (read only), into
# runs/holddyn/shared/dyn38/FR/K (this run's $SHARED); then each kernel's lines of the request's manifest are checked
# (sha256sum -c), as dynsta_route.sh checks them.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; R=$D/runs/holddyn/rtree; SH=$D/runs/holddyn/shared
. ~/.venvs/afpga/bin/activate
export DYN=$HOME/dev2/proj/asyncfpga3/dynamatic
mkdir -p "$R/build/frontend" "$SH/dyn38"
for k in digitdiv share_test_2 mul_example; do rm -rf "$R/build/frontend/$k"; cp -r "$R/cloud/fixtures/frontend/$k" "$R/build/frontend/$k"; done
# share_test_2's fixture changed on 12-06 (ff2377d707, unrollmem): the headline's ("front") is the one before it
git -C "$R" show 364c012d0b:cloud/fixtures/frontend/share_test_2/comp/handshake_transformed.mlir > "$R/build/frontend/share_test_2/comp/handshake_transformed.mlir"
# LOCAL TWEAK (as the hold helper's rtree): front.sh / front_same.sh call dyn_export.py without --dynamatic, which then
# reads ~/dynamatic (absent here); pass DYN. Output is the same files; export.log carries the output path either way.
for f in research/tools/dyn38/front.sh research/tools/dynsame/front_same.sh; do
  grep -q -- '--dynamatic "\$DYN"' "$R/$f" || sed -i 's|dyn_export.py" "\$W/hw.mlir" "\$W/v"|dyn_export.py" "$W/hw.mlir" "$W/v" --dynamatic "$DYN"|' "$R/$f"
  grep -c -- '--dynamatic "\$DYN"' "$R/$f"
done
rm -rf "$R/build/frontend/countloop"; mkdir -p "$R/build/frontend/countloop/comp"
cp "$R/research/data/unroll4/fixtures/countloop.mlir" "$R/build/frontend/countloop/comp/handshake_transformed.mlir"
cd "$R"
DYN38_J=2 nice -n 10 research/tools/dyn38/front.sh "$SH/dyn38/front" digitdiv share_test_2
DYN38_J=1 nice -n 10 research/tools/dynsame/front_same.sh "$SH/dyn38/front_v22" mul_example
DYN38_J=1 nice -n 10 research/tools/dynsame/front_same.sh "$SH/dyn38/front_u4" countloop
for fk in front:digitdiv:research/data/dynsil/k38/front_manifest.sha256 front:share_test_2:research/data/dynsil/k38/front_manifest.sha256 \
          front_v22:mul_example:research/data/dynsame/front_v22_manifest.sha256 front_u4:countloop:research/data/dynsame/front_u4_manifest.sha256; do
  IFS=: read -r FR K MF <<< "$fk"
  grep " \./$K/" "$R/$MF" > "$SH/manifest_${FR}_$K.sha256"
  ( cd "$SH/dyn38/$FR" && sha256sum -c --quiet "$SH/manifest_${FR}_$K.sha256" ) > "$SH/manifest_${FR}_$K.txt" 2>&1 \
    && echo "manifest $FR/$K: $(wc -l < "$SH/manifest_${FR}_$K.sha256") files OK" || { echo "manifest $FR/$K DIFFERS:"; head -5 "$SH/manifest_${FR}_$K.txt"; }
done
