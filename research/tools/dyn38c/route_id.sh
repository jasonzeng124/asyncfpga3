#!/bin/bash
# route_id.sh BUILD_DIR -- a Dynamatic build38.sh route's identity WITHOUT the build directory (helper dynroute, 2026-12-22).
# Why: build38.sh hands yosys the export by absolute path, and yosys names an ordered compare `$lt$<path>/v/<file>.v:<line>$<n>`;
# techmap keeps that prefix on the CARRY4 cells it makes (and nextpnr on the $LUT$ cells it adds on their nets), so for every
# kernel with such a compare the build directory is written into nextpnr's SDF (fold64 x4: 1466 lines) and the routed JSON,
# while the placement and routing do not depend on it (the fasm is the same at any path). The resume wrappers' identity,
# `md5sum *.fasm *.sdf`, therefore says route-differs whenever the same route is rebuilt in another directory (local runner
# /tmp/bot/dyn/NAME/runs/..., farm /tmp/task/runs/jd/runs/...: dynedge38_u4bc's three resumes, 2026-12-22).
# Prints one line per route/*.fasm (md5 of the file as is) and per route/*.sdf (md5 after every occurrence of BUILD_DIR, as
# build38.sh saw it, is replaced by @W@). Nothing else is normalised: any other byte that differs changes the identity.
# Exit 1 if the build dir has no route/*.fasm or route/*.sdf.
set -uo pipefail
W=$(cd "$1" 2>/dev/null && pwd) || { echo "route_id.sh: no directory $1" >&2; exit 1; }
cd "$W/route" 2>/dev/null && ls *.fasm *.sdf > /dev/null 2>&1 || { echo "route_id.sh: no route/*.fasm + *.sdf in $W" >&2; exit 1; }
for f in *.fasm; do echo "$(md5sum < "$f" | cut -c1-32)  $f"; done
for f in *.sdf; do
  echo "$(python3 -I -c 'import sys; sys.stdout.buffer.write(open(sys.argv[1], "rb").read().replace(sys.argv[2].encode(), b"@W@"))' "$f" "$W" \
    | md5sum | cut -c1-32)  $f (build dir -> @W@)"
done
