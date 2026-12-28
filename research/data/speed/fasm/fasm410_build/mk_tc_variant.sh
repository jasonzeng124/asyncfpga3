#!/usr/bin/env bash
# mk_tc_variant.sh SRC_TC DEST_TC -- a toolchain directory that is SRC_TC in every file (symlinks to SRC_TC's real files:
# the same nextpnr binary, sha256 unchanged, so cells/verify/toolchain.sh and BD_NPNR_REQUIRE see the same binary) except
# openxc7/lib, which is $SHARED/research_tc/fasm410/lib (the image's lib/python with fasm's antlr parser built against
# ANTLR 4.10; helper fasm 2026-12-23), and openxc7/export.sh, which names DEST_TC (research/tools/fifteen/lane2.sh sources
# it and builds with the TC it exports). For a task that sets TC itself, until the image carries the parser.
set -euo pipefail
S=$(readlink -f "$1"); D=$2; L=${FASM410_LIB:-$SHARED/research_tc/fasm410/lib}
[ -x "$S/openxc7/bin/nextpnr-xilinx" ] || { echo "mk_tc_variant: no nextpnr in $S"; exit 1; }
[ -d "$L/python/fasm/parser" ] || { echo "mk_tc_variant: no $L"; exit 1; }
[ -e "$D" ] && { echo "mk_tc_variant: $D exists"; exit 1; }
mkdir -p "$D/openxc7/bin"
for f in "$S"/openxc7/bin/*; do ln -s "$(readlink -f "$f")" "$D/openxc7/bin/$(basename "$f")"; done
for f in share xc7z010clg400.bin .patches.sha; do [ -e "$S/openxc7/$f" ] && ln -s "$(readlink -f "$S/openxc7/$f")" "$D/openxc7/$f"; done
ln -s "$(readlink -f "$S/openxc7-src")" "$D/openxc7-src"
ln -s "$L" "$D/openxc7/lib"
DA=$(cd "$D" && pwd)
cat > "$D/openxc7/export.sh" <<EOX
export TC=$DA
export PYTHONPATH=$DA/openxc7/lib/python
export PATH=$DA/openxc7/bin:\$PATH
export NEXTPNR_XILINX_PYTHON_DIR=$DA/openxc7/lib/python
export PRJXRAY_DB_DIR=$DA/openxc7/share/nextpnr/prjxray-db
EOX
a=$(sha256sum < "$S/openxc7/bin/nextpnr-xilinx" | cut -c1-16); b=$(sha256sum < "$D/openxc7/bin/nextpnr-xilinx" | cut -c1-16)
[ "$a" = "$b" ] || { echo "mk_tc_variant: nextpnr sha differs ($a vs $b)"; exit 1; }
( cd / && PYTHONPATH="$DA/openxc7-src/prjxray:$DA/openxc7/lib/python" python3 -c 'import fasm.parser as p; assert "antlr" in p.available' ) \
  || { echo "mk_tc_variant: $D's fasm has no antlr parser"; exit 1; }
echo "mk_tc_variant: $D = $S (nextpnr $a) with fasm's antlr parser"
