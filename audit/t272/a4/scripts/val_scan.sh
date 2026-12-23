#!/bin/bash
# my re-run of the RTL check on the VAL store rows of rtl_scan.tsv (151), serially, with dynsta_route.sh's VAL block
# (validation fixture copy, wide/narrow_args patches) applied in my scratch tree copy (st/tree), default wrapper, then
# port B on the default failures
R=/tmp/bot/t272/a4/st/tree; S=/tmp/bot/t272/a4/scripts/rtl_only_st.sh; O=/tmp/bot/t272/a4/rtl/val; mkdir -p $O
valsetup() { # K F
  local K=$1 F=$2 VF=$R/research/data/validation/fixtures SUF=
  [ "$F" = x2 ] || SUF=_$( [ "$F" = x4 ] && echo u4 || echo "$F" )
  mkdir -p "$R/build/frontend/$K/comp" && cp "$VF/frontend/$K/comp/"* "$R/build/frontend/$K/comp/" \
    && { [ -z "$SUF" ] || cp "$VF/frontend${SUF}/$K/comp/handshake_transformed.mlir" "$R/build/frontend/$K/comp/handshake_transformed.mlir"; } || return 1
  unset DYN38_WIDE_ARGS
  for P in wide_args narrow_args; do
    if grep -qx "$K" "$R/research/data/validation/dyn/$P.txt"; then
      (cd $R && { git apply --check "research/data/validation/dyn/$P.patch" 2>/dev/null && git apply "research/data/validation/dyn/$P.patch"; } || git apply -R --check "research/data/validation/dyn/$P.patch" 2>/dev/null) || return 2
    fi
  done
  grep -qx "$K" "$R/research/data/validation/dyn/wide_args.txt" && export DYN38_WIDE_ARGS=1
  return 0
}
run() { # K F FR pb
  local K=$1 F=$2 FR=$3 pb=$4
  local o=$O/$(echo "$K-$FR-$pb" | tr '/' '_')
  valsetup $K $F || { echo -e "$K\t$FR\t$pb\tSETUP-FAILED"; return; }
  if [ "$pb" = 1 ]; then WRAP38_PORTB=1 nice bash $S "$SHARED/dyn38/$FR/$K" "$K" "$o" 1 > "$o.log" 2>&1; else env -u WRAP38_PORTB nice bash $S "$SHARED/dyn38/$FR/$K" "$K" "$o" 1 > "$o.log" 2>&1; fi
  echo -e "$K\t$FR\t$pb\t$?\t$(head -1 $o/rtl/judge.txt 2>/dev/null | grep -o 'collision=[0-9]* \|VERDICT [A-Z]*' | tr '\n' ' ')\t$(tail -1 $o.log | cut -c1-100)"
  rm -rf "$o"
}
grep -v '^#' /tmp/bot/t272/a4/rs/research/data/dynbuf/rtl_scan.tsv | awk -F'\t' '$4=="VAL"{print $1" "$2" "$3}' | while read K F FR; do run $K $F $FR 0; done > $O/res0.tsv
awk -F'\t' '$5 !~ /VERDICT PASS/' $O/res0.tsv | while IFS=$'\t' read K FR rest; do F=$(grep -v '^#' /tmp/bot/t272/a4/rs/research/data/dynbuf/rtl_scan.tsv | awk -F'\t' -v k=$K -v f=$FR '$1==k && $3==f {print $2}'); run $K $F $FR 1; done > $O/res1.tsv
echo done
