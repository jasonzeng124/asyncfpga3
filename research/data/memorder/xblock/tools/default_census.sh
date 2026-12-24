#!/bin/bash
# default_census.sh OUT -- BDC_MEM_XBLOCK's default (on) against BDC_MEM_XBLOCK=0 on every flow fixture
# (cloud/fixtures/frontend*/K and research/data/memorder{,/xblock}/fixtures), in two forms: plain (bdc/emit.py FX --no-top)
# and the flow's exact one (suite_one.sh: bdc/auto.py, then BDC_AUTO=1 bdc/emit.py, with flow v24's environment from
# research/cluster/requests/suite13t_s5a_v24u4r.sh's export lines). Each fixture: identical (the Verilog, less its first
# line, which names the input file), refused-both (the same last error line, less file paths), NEWLY-EMITS, LOST or DIFF.
R=$(cd "$(dirname "$0")/../../../../.." && pwd); OUT=$(readlink -f "$1"); W=$(mktemp -d); export R W
sed -n 's/^export //p' "$R/research/cluster/requests/suite13t_s5a_v24u4r.sh" | grep -v '^TC=' > "$W/env"
one() {
  local F=$1 n d m f; n=$(echo "$F" | md5sum | cut -c1-8); d=$W/$n; mkdir -p "$d"
  for m in 0 1; do
    ( cd "$R" && BDC_MEM_XBLOCK=$m python3 bdc/emit.py "$F" --no-top -o "$d/p$m.v" > "$d/pl$m" 2>&1 ); echo $? > "$d/prc$m"
    ( set -a; . "$W/env"; set +a; cd "$R" && BDC_MEM_XBLOCK=$m python3 bdc/auto.py "$F" "$d/a$m/auto.mlir" > "$d/fl$m" 2>&1 \
        && BDC_MEM_XBLOCK=$m BDC_AUTO=1 python3 bdc/emit.py "$d/a$m/auto.mlir" --no-top -o "$d/f$m.v" >> "$d/fl$m" 2>&1 ); echo $? > "$d/frc$m"
  done
  for f in p f; do
    local r0 r1 s; r0=$(cat "$d/${f}rc0"); r1=$(cat "$d/${f}rc1")
    if [ "$r0" = 0 ] && [ "$r1" = 0 ]; then cmp -s <(tail -n +2 "$d/${f}0.v") <(tail -n +2 "$d/${f}1.v") && s=identical || s=DIFF
    elif [ "$r0" != 0 ] && [ "$r1" != 0 ]; then
      cmp -s <(grep -E 'Error' "$d/${f}l0" | tail -1 | sed "s#$W/[^ :]*##g") <(grep -E 'Error' "$d/${f}l1" | tail -1 | sed "s#$W/[^ :]*##g") && s=refused-both || s=refused-both-DIFFMSG
    elif [ "$r0" != 0 ]; then s=NEWLY-EMITS; else s=LOST; fi
    echo "$( [ $f = p ] && echo plain || echo flow ) $s ${F#$R/}"
  done
}
export -f one
mkdir -p "$W/a0" "$W/a1"
ls "$R"/cloud/fixtures/frontend*/*/comp/handshake_transformed.mlir "$R"/research/data/memorder/fixtures/*.mlir \
   "$R"/research/data/memorder/xblock/fixtures/*.mlir | sed 's#^#X #' | while read -r _ F; do
  n=$(echo "$F" | md5sum | cut -c1-8); mkdir -p "$W/$n/a0" "$W/$n/a1"; echo "$F"; done \
  | xargs -P "${JOBS:-8}" -I{} bash -c 'one {}' | sort -k3 > "$OUT"
{ echo "# summary ($(date -u +%FT%TZ), bdc at $(git -C "$R" rev-parse --short HEAD) + working tree):"; awk '{print $1, $2}' "$OUT" | sort | uniq -c; } >> "$OUT"
rm -rf "$W"
