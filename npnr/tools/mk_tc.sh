#!/usr/bin/env bash
# mk_tc.sh NAME BINARY -- a shadow toolchain ~/dev2/proj/afpga-npnr/tc/NAME: the installed toolchain's layout as
# symlinks, a copy of BINARY as its nextpnr-xilinx, and its own export.sh (the installed one hard-codes TC and PATH,
# and lane2.sh sources it).  Refuses to overwrite an existing NAME: a variant's binary never changes under a result.
set -euo pipefail
D=$HOME/dev2/proj/afpga-npnr; V=$1; BIN=$(readlink -f "$2")
I=$(readlink -f $HOME/dev2/lib/fpgatoolchain); T=$D/tc/$V
[ -e "$T" ] && { echo "mk_tc: $T exists"; exit 1; }
mkdir -p "$T/openxc7/bin"
for f in "$I"/*; do [ "$(basename "$f")" = openxc7 ] || ln -s "$f" "$T/"; done
for f in "$I"/openxc7/* "$I"/openxc7/.patches.sha; do
  case "$(basename "$f")" in bin|export.sh) ;; *) ln -s "$f" "$T/openxc7/";; esac; done
sed "s|$I|$T|g" "$I/openxc7/export.sh" > "$T/openxc7/export.sh"
for f in "$I"/openxc7/bin/*; do [ "$(basename "$f")" = nextpnr-xilinx ] || ln -s "$f" "$T/openxc7/bin/"; done
cp "$BIN" "$T/openxc7/bin/nextpnr-xilinx"
echo "mk_tc: $V $(sha256sum "$T/openxc7/bin/nextpnr-xilinx" | cut -c1-16)"
