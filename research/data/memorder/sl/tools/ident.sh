#!/bin/bash
# ident.sh OUT [EXTRA.mlir ...] -- HEAD's bdc against the working tree's bdc on every flow fixture (cloud/fixtures/frontend*/K,
# research/data/memorder{,/xblock}/fixtures) and the extra inputs, in two forms: plain (bdc/emit.py FX --no-top --host-mem)
# and the flow's exact one (bdc/auto.py, then BDC_AUTO=1 bdc/emit.py --host-mem, with the export lines of
# research/cluster/requests/suite13t_s5a_v24u4r.sh = flow v24 / v25's environment). Per input and form: identical (the
# Verilog less its first line, which names the input), refused-both (the same last error line less paths), NEWLY-EMITS,
# LOST or DIFF. HEAD's bdc is `git archive HEAD bdc` in a temp tree.
R=$(cd "$(dirname "$0")/../../../../.." && pwd); OUT=$(readlink -f "$1"); shift; W=$(mktemp -d); export R W
mkdir -p "$W/head" && git -C "$R" archive HEAD bdc | tar -x -C "$W/head"
sed -n 's/^export //p' "$R/research/cluster/requests/suite13t_s5a_v24u4r.sh" | grep -v '^TC=' > "$W/env"
one() {
  local F=$1 n d m f B; n=$(echo "$F" | md5sum | cut -c1-8); d=$W/$n; mkdir -p "$d/a0" "$d/a1"
  for m in 0 1; do
    if [ $m = 0 ]; then B=$W/head/bdc; else B=$R/bdc; fi
    ( cd "$R" && python3 "$B/emit.py" "$F" --no-top --host-mem -o "$d/p$m.v" > "$d/pl$m" 2>&1 ); echo $? > "$d/prc$m"
    ( set -a; . "$W/env"; set +a; cd "$R" && python3 "$B/auto.py" "$F" "$d/a$m/auto.mlir" > "$d/fl$m" 2>&1 \
        && BDC_AUTO=1 python3 "$B/emit.py" "$d/a$m/auto.mlir" --no-top --host-mem -o "$d/f$m.v" >> "$d/fl$m" 2>&1 ); echo $? > "$d/frc$m"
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
{ ls "$R"/cloud/fixtures/frontend*/*/comp/handshake_transformed.mlir "$R"/research/data/memorder/fixtures/*.mlir \
   "$R"/research/data/memorder/xblock/fixtures/*.mlir; for x in "$@"; do readlink -f "$x"; done; } \
  | xargs -P "${JOBS:-8}" -I{} bash -c 'one {}' | sort -k3 > "$OUT"
{ echo "# summary ($(date -u +%FT%TZ), HEAD $(git -C "$R" rev-parse --short HEAD) against the working tree's bdc):"; awk '{print $1, $2}' "$OUT" | sort | uniq -c; } >> "$OUT"
rm -rf "$W"
