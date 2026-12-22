#!/bin/bash
# mktree.sh DEST VARIANT -- a copied tree: research/tools/dyn38/{edge38.sh (VARIANT: patched = 8acc13adfc + edge38_cache.patch,
# sha256-checked; orig = 8acc13adfc), sweep38.sh (8acc13adfc, real), judge38.py (hook shim -> 8acc13adfc judge38.py)},
# research/tools/suite/dyn_sta.py (stub)
set -euo pipefail
T=$1; V=$2; H=$(cd "$(dirname "$0")" && pwd); RP=/tmp/bot/repo; P=/tmp/bot/w/research/research/tools/dyn38c
mkdir -p "$T/research/tools/dyn38" "$T/research/tools/suite"
git -C $RP show 8acc13adfc:research/tools/dyn38/edge38.sh > "$T/research/tools/dyn38/edge38.sh"
if [ "$V" = patched ]; then
  ( cd "$T" && patch -s -p1 < $P/edge38_cache.patch && sha256sum -c --quiet $P/edge38_cache.sha256 )
fi
git -C $RP show 8acc13adfc:research/tools/dyn38/sweep38.sh > "$T/research/tools/dyn38/sweep38.sh"
git -C $RP show 8acc13adfc:research/tools/dyn38/judge38.py > "$T/research/tools/dyn38/judge38_real.py"
cp "$H/judge38_hook.py" "$T/research/tools/dyn38/judge38.py"; cp "$H/dyn_sta_stub.py" "$T/research/tools/suite/dyn_sta.py"
chmod +x "$T"/research/tools/dyn38/*.sh "$T"/research/tools/dyn38/*.py
