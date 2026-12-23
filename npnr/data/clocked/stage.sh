#!/usr/bin/env bash
# stage.sh -- data/holddyn/stage.sh cut to two kernels: mul_example (front_v22) and share_test_2 (front), in the
# research tree runs/clocked/rtree (ec1908c88c + the 9 dynsta patches), into runs/clocked/shared/dyn38/FR/K; manifests checked.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; R=$D/runs/clocked/rtree; SH=$D/runs/clocked/shared
. ~/.venvs/afpga/bin/activate
export DYN=$HOME/dev2/proj/asyncfpga3/dynamatic DYNAMATIC_DIR=$HOME/dev2/proj/asyncfpga3/dynamatic TMPDIR=$D/runs/clocked/tmp
mkdir -p "$R/build/frontend" "$SH/dyn38" "$TMPDIR"
for k in share_test_2 mul_example; do rm -rf "$R/build/frontend/$k"; cp -r "$R/cloud/fixtures/frontend/$k" "$R/build/frontend/$k"; done
git -C "$R" show 364c012d0b:cloud/fixtures/frontend/share_test_2/comp/handshake_transformed.mlir > "$R/build/frontend/share_test_2/comp/handshake_transformed.mlir"
for f in research/tools/dyn38/front.sh research/tools/dynsame/front_same.sh; do
  grep -q -- '--dynamatic "\$DYN"' "$R/$f" || sed -i 's|dyn_export.py" "\$W/hw.mlir" "\$W/v"|dyn_export.py" "$W/hw.mlir" "$W/v" --dynamatic "$DYN"|' "$R/$f"
  grep -c -- '--dynamatic "\$DYN"' "$R/$f"
done
cd "$R"
( DYN38_J=1 nice -n 10 research/tools/dyn38/front.sh "$SH/dyn38/front" share_test_2 ) &
DYN38_J=1 nice -n 10 research/tools/dynsame/front_same.sh "$SH/dyn38/front_v22" mul_example
wait
for fk in front:share_test_2:research/data/dynsil/k38/front_manifest.sha256 front_v22:mul_example:research/data/dynsame/front_v22_manifest.sha256; do
  IFS=: read -r FR K MF <<< "$fk"
  grep " \./$K/" "$R/$MF" > "$SH/manifest_${FR}_$K.sha256"
  ( cd "$SH/dyn38/$FR" && sha256sum -c --quiet "$SH/manifest_${FR}_$K.sha256" ) > "$SH/manifest_${FR}_$K.txt" 2>&1 \
    && echo "manifest $FR/$K: $(wc -l < "$SH/manifest_${FR}_$K.sha256") files OK" || { echo "manifest $FR/$K DIFFERS:"; head -5 "$SH/manifest_${FR}_$K.txt"; }
done
