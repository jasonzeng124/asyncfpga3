#!/usr/bin/env bash
# mk_tc_hold3.sh -- shadow toolchain tc/hold3 around build/dev nextpnr-xilinx (npnr-hold3), as scratch/rc/mk_tc_rc.sh makes tc/rc
set -euo pipefail
D=$HOME/dev2/proj/afpga-npnr; B=$D/build/dev; I=$(readlink -f $HOME/dev2/lib/fpgatoolchain); T=$D/tc/hold3
rm -rf "$T"; mkdir -p "$T/openxc7/bin"
for f in "$I"/*; do [ "$(basename "$f")" = openxc7 ] || ln -s "$f" "$T/"; done
for f in "$I"/openxc7/* "$I"/openxc7/.patches.sha; do
  case "$(basename "$f")" in bin|export.sh) ;; *) ln -s "$f" "$T/openxc7/";; esac; done
sed "s|$I|$T|g" "$I/openxc7/export.sh" > "$T/openxc7/export.sh"
for f in "$I"/openxc7/bin/*; do [ "$(basename "$f")" = nextpnr-xilinx ] || ln -s "$f" "$T/openxc7/bin/"; done
cp "$B/nextpnr-xilinx" "$T/openxc7/bin/nextpnr-xilinx"
sha256sum "$T/openxc7/bin/nextpnr-xilinx"
