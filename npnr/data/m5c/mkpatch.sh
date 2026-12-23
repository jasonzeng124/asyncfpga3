#!/usr/bin/env bash
# mkpatch.sh -- M5c part 1's patch: git diff e79c6b16 npnr-m5c (runs/m5c/npnr) -> repo/npnr/patches/m5c/npnr-async-timing.patch
# (untracked; the main session commits it), the scrub grep, sha256 and line count.
set -euo pipefail
D=$HOME/dev2/proj/afpga-npnr; P=$D/repo/npnr/patches/m5c/npnr-async-timing.patch
mkdir -p "$(dirname "$P")"
git -C $D/runs/m5c/npnr diff e79c6b16 npnr-m5c > "$P.tmp" && mv "$P.tmp" "$P"
if grep -nE "${SCRUB_RE:?set SCRUB_RE to the scrub pattern (afpga-npnr CLAUDE.md; not in the public repo)}" "$P"; then echo "SCRUB FAILED"; exit 1; fi
echo "scrub: empty"
echo "npnr-m5c $(git -C $D/runs/m5c/npnr rev-parse --short npnr-m5c); $(wc -l < "$P") lines; sha256 $(sha256sum "$P" | cut -d' ' -f1)"
