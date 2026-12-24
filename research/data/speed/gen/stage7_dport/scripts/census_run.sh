#!/bin/bash
# census_run.sh SY [ours|dyn|val|all] -- the stage 7 census artefacts for every route of census.tsv: ours = emit_flow.sh,
# then synth_k.sh on every route, with or without a multiply (SY/ours/<spec>/bdc_K.json; SY/emit.txt one line per
# route); Dynamatic = synth_dyn.sh once per front (SY/dyn/<front_dir_K>/dynsil_top.json).  Resumable: a finished
# artefact is kept.
R=${R:-$(cd "$(dirname "$0")/../../../../../.." && pwd)}; S=$(cd "$(dirname "$0")" && pwd)
SY=$1; W=${2:-all}; mkdir -p "$SY/ours" "$SY/dyn"
C=$R/research/data/speed/gen/census.tsv
FRONT=${DYN38:-$SHARED/dyn38}
if [ "$W" = all ] || [ "$W" = ours ]; then
  awk -F'\t' 'NR > 1 && $1 == "ours" {print $3, $5}' "$C" | sort -u | while read -r K spec; do
    n=$(basename "$spec" .spec); o=$SY/ours/$(echo "${spec%.spec}" | tr / _)
    [ -s "$o/bdc_$K.json" ] && continue
    if [ ! -s "$o/emit/$n.v" ]; then
      l=$(R=$R "$S/emit_flow.sh" "$R/$spec" "$o/emit")
      echo "$l" >> "$SY/emit.txt"
      case "$l" in *EMITFAIL*) continue;; esac
      # a kernel without a multiply is synthesised too: its leaf cell types are checked (census_s7.py LEAF_OK)
      [ "$(echo "$l" | sed -n 's/.*mul_exprs=\([0-9]*\).*/\1/p')" = 0 ] && touch "$o/nomul"
    fi
    R=$R "$S/synth_k.sh" "$o/emit/$n.v" "bdc_$K" "$o" || echo "$n SYNTH FAILED" >> "$SY/emit.txt"
  done
fi
if [ "$W" = all ] || [ "$W" = dyn ]; then
  awk -F'\t' 'NR > 1 && $1 == "dynamatic" {print $3, $5}' "$C" | sort -u | while read -r K src; do
    o=$SY/dyn/${src//\//_}
    [ -s "$o/dynsil_top.json" ] && continue
    R=$R "$S/synth_dyn.sh" "$FRONT/$src" "$K" "$o" >> "$SY/dyn.txt" 2>&1
  done
fi
# the Dynamatic validation routes (suite/dyn/routes_dyn.tsv part v: gendyn_v's 75), not in census.tsv's list
if [ "$W" = all ] || [ "$W" = val ]; then
  awk -F'\t' '!/^#/ && $2 == "v" {print $3, $6}' "$R/research/data/speed/gen/suite/dyn/routes_dyn.tsv" | sort -u | while read -r K fr; do
    o=$SY/dyn/${fr}_$K
    [ -s "$o/dynsil_top.json" ] && continue
    # dg_task.sh's VAL set-up: research/data/validation/dyn/{wide,narrow}_args.patch applied in R (exp38.py / the oracle;
    # without them crcu8, expint and xbingcd stop at exp38) and DYN38_WIDE_ARGS=1 for the kernels of wide_args.txt
    for P in wide_args narrow_args; do
      grep -qx "$K" "$R/research/data/validation/dyn/$P.txt" && ! git -C "$R" apply -R --check "research/data/validation/dyn/$P.patch" 2> /dev/null \
        && echo "$fr/$K: research/data/validation/dyn/$P.patch is not applied in $R (dg_task.sh applies it)" >> "$SY/dyn.txt"
    done
    wa=; grep -qx "$K" "$R/research/data/validation/dyn/wide_args.txt" && wa=1
    if [ -d "$FRONT/$fr/$K" ]; then R=$R DYN38_WIDE_ARGS=$wa "$S/synth_dyn.sh" "$FRONT/$fr/$K" "$K" "$o" >> "$SY/dyn.txt" 2>&1
    else echo "$fr/$K: no front in $FRONT" >> "$SY/dyn.txt"; fi
  done
fi
echo "census_run done $W"
