#!/bin/sh
# install_cvc.sh CVC64_BINARY PARENT -- install an OSS CVC build as PARENT/cvc_<first 8 of its sha256>/ (PARENT is meant to
# be $SHARED/research_tc): bin/cvc64 (the binary), cvc64 (a wrapper: LIBRARY_PATH=DIR/lib so the simulators it links
# find zlib without a zlib-dev on the machine), lib/libz.a (the build machine's, static: cvc64 links every simulator with
# -lz), cvc_check.sh, BUILD.txt, FINGERPRINT (one line: sha256= of bin/cvc64, wrapper= of cvc64). Refuses to overwrite an
# install whose binary differs. Then runs cvc_check.sh on it.
# The build this was written for: https://github.com/cambridgehackers/open-src-cvc 1c5e043ec3 (OSS_CVC_7.00b), src/,
# `make -j2 cvc64 ARCHFLGS="-mstackrealign -fwrapv"` with gcc 13.3 (Ubuntu 24.04). -fwrapv: without it gcc -O2 breaks
# $dist_normal (cvc_check.sh step 3); -mstackrealign: without it every compiled simulation segfaults (the generated code calls
# the runtime on a misaligned stack).
set -eu
S=$(cd "$(dirname "$0")" && pwd)
BIN=$(readlink -f "$1"); P=$2
SHA=$(sha256sum "$BIN" | cut -c1-64); D=$P/cvc_$(echo "$SHA" | cut -c1-8)
if [ -e "$D/bin/cvc64" ]; then
  [ "$(sha256sum "$D/bin/cvc64" | cut -c1-64)" = "$SHA" ] || { echo "install_cvc: $D holds another binary"; exit 1; }
fi
mkdir -p "$D/bin" "$D/lib"
cp "$BIN" "$D/bin/cvc64.tmp" && chmod 755 "$D/bin/cvc64.tmp" && mv "$D/bin/cvc64.tmp" "$D/bin/cvc64"
ZA=$(gcc -print-file-name=libz.a); [ -f "$ZA" ] || { echo "install_cvc: no libz.a on this machine"; exit 1; }
cp "$ZA" "$D/lib/libz.a"
cat > "$D/cvc64.tmp" <<'EOF'
#!/bin/sh
# OSS CVC (research/data/speed/cvc/): the binary beside this wrapper, with its static zlib on the link path
D=$(dirname "$(readlink -f "$0")")
LIBRARY_PATH="$D/lib${LIBRARY_PATH:+:$LIBRARY_PATH}" exec "$D/bin/cvc64" "$@"
EOF
chmod 755 "$D/cvc64.tmp"; mv "$D/cvc64.tmp" "$D/cvc64"
cp "$S/cvc_check.sh" "$D/cvc_check.sh.tmp"; chmod 755 "$D/cvc_check.sh.tmp"; mv "$D/cvc_check.sh.tmp" "$D/cvc_check.sh"
{ echo "binary:  OSS CVC (open-src-cvc 1c5e043ec3, OSS_CVC_7.00b), src/ built with: make -j2 cvc64 ARCHFLGS=\"-mstackrealign -fwrapv\""
  echo "built:   gcc $(gcc -dumpfullversion), $(as --version | head -1), $(ldd --version | head -1)"
  echo "needs:   gcc (any with -std=gnu99 and -no-pie: >= 6) and as (binutils) on PATH; glibc's libm/libdl/libpthread/libc"
  echo "         (libc6-dev: crt1.o, libc.so) for the link; libz.so.1 for cvc64 itself (ldd: $(ldd "$BIN" | grep -o 'libz[^ ]*' | head -1))."
  echo "         zlib for the simulators' link: lib/libz.a here (the wrapper sets LIBRARY_PATH)."
  echo "check:   ./cvc_check.sh $(basename "$D")  (sha256 of bin/cvc64 and the wrapper; \$dist_normal / \$random / \$dist_uniform = vvp)"
  echo "gls:     cvc_prep.py rewrites (research/data/speed/cvc/scripts/): see research/data/speed/cvc/README.md"; } > "$D/BUILD.txt"
echo "cvc_$(echo "$SHA" | cut -c1-8) sha256=$SHA wrapper=$(sha256sum "$D/cvc64" | cut -c1-64) open-src-cvc=1c5e043ec3 flags=-mstackrealign,-fwrapv" > "$D/FINGERPRINT"
"$D/cvc_check.sh" "$D"
