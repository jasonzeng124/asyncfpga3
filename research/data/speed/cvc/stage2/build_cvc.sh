#!/bin/sh
# build_cvc.sh WORKDIR -- the recipe for the cvc64 installed as $SHARED/research_tc/cvc_940440a4 (helper cvc, 2026-12-21/22).
# Source: https://github.com/cambridgehackers/open-src-cvc commit 1c5e043ec33ef6f1fdbf38565501c944893a83cf (2026-03-16,
# OSS_CVC_7.00b). Built with gcc 13.3.0 / binutils 2.42 / glibc 2.39 (Ubuntu 24.04 userland of this node).
#   -mstackrealign: without it every compiled simulation segfaults (generated code calls the runtime on a misaligned stack).
#   -fwrapv: without it gcc -O2 breaks $dist_normal (signed LCG overflow; returns 238 for every draw). cvc_check.sh fails it.
# Then: sh scripts/install_cvc.sh WORKDIR/open-src-cvc/build64/cvc64 $SHARED/research_tc   (-> cvc_<sha256[:8]>/, runs cvc_check.sh)
# A different gcc gives a different binary sha256 and so a different cvc_XXXXXXXX dir: check it like a new simulator.
set -eu
W=$1; mkdir -p "$W"; cd "$W"
[ -d open-src-cvc ] || git clone https://github.com/cambridgehackers/open-src-cvc
cd open-src-cvc; git checkout -q 1c5e043ec33ef6f1fdbf38565501c944893a83cf
cd src; make -j2 cvc64 ARCHFLGS="-mstackrealign -fwrapv"
sha256sum ../build64/cvc64
