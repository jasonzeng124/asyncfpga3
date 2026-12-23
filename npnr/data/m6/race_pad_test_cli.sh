#!/usr/bin/env bash
# race_pad_test_cli.sh TREE PAD... -- (M6: research f095e385ee research/data/signoff/tests/race_pad_test.sh with the command "python3 $RP" replaced by PAD..., e.g. race_cli pad) race_pad.py's verdict rows on synthetic race_find / race_kappa outputs. Each case must add
# the named gating row to NEG.tsv; on HEAD every case FAILS (nothing parsed or the step's failure is not seen: the
# route reads as a pass), with gates.patch every case PASSES. The control (one parsed race at 19 sd) adds no row.
set -uo pipefail
TREE=$1; shift; PAD=("$@"); D=${KEEP_DIR:-$(mktemp -d "${TMPDIR:-/tmp}/rptest.XXXX")}; mkdir -p "$D"; bad=0
RP=$TREE/research/tools/auto/race_pad.py
OK='ucond_br8.u$LUT6 (O6 cond A5, req A1) link ulink_n35_folink: corners 1581 ps / 1607 ps / 1798 ps / 1824 ps | margin F - S mean 1701 ps, sd 86 ps (mean / sd 19.86); quantiles 1e-4 1416 | below   0 ps: 0 of 20000 (0)'
SHORT='ucond_br9.u$LUT6 (O6 cond A5, req A1) link ulink_nolink: corners 81 ps / 107 ps / 98 ps / 124 ps | margin F - S mean 101 ps, sd 86 ps (mean / sd 1.17); quantiles 1e-4 -16 | below   0 ps: 1 of 20000 (0)'
K_OK='ucond_br8.u$LUT6 link ulink_n35_folink: kappa 0.432 (fast 0.432: F 1709 / S 678 ps; slow 0.432: F 3992 / S 1583 ps) | target 0.13: +0 (element 215 / 512 ps)'
printf '`define BD_SZ_BRIDGE_I_UDUT_ULINK_N35_FOLINK 3\n' > "$D/cur.vh"
case_() {  # case_ NAME REGEX RACE_TXT_CONTENT [extra args...]
  local n=$1 rx=$2 body=$3; shift 3
  printf '%s\n' "$body" > "$D/$n.race"; cp "$D/cur.vh" "$D/$n.prop"; printf 'rule\tmargin\tkey\tfix\n' > "$D/$n.neg"
  "${PAD[@]}" "$D/$n.race" 4.5 "$D/cur.vh" "$D/$n.prop" "$D/$n.neg" "$@" > "$D/$n.out" 2>&1
  if [ -z "$rx" ]; then
    if [ "$(tail -n +2 "$D/$n.neg" | grep -c .)" = 0 ]; then echo "PASS $n (control): no row; $(cat "$D/$n.out")"; else echo "FAIL $n (control): $(tail -n +2 "$D/$n.neg")"; bad=1; fi
  elif tail -n +2 "$D/$n.neg" | grep -qE "$rx"; then echo "PASS $n: $(tail -n +2 "$D/$n.neg" | grep -E "$rx" | head -1 | cut -c1-150)"
  else echo "FAIL $n: no row /$rx/; out: $(cut -c1-150 "$D/$n.out")"; bad=1; fi
}
printf '%s\n' "$K_OK" > "$D/k_ok.txt"; : > "$D/k_empty.txt"
case_ control "" "$OK" --kappa "$D/k_ok.txt" 0.13
case_ skipped '^R!	-1	R! unparsed race_find line: ucond_br3.u\$LUT6 bridge_i.udut.ulink_n4: skipped' "$OK
ucond_br3.u\$LUT6 bridge_i.udut.ulink_n4: skipped (enable pins 2, request-line entries 1)" --kappa "$D/k_ok.txt" 0.13
case_ mc_failed '^R!	-1	R! unparsed race_find line: ucond_br4' "$OK
ucond_br4.u\$LUT6 (O6 cond A5, req A1) link ulink_n35_folink: corners  | Traceback (most recent call last): ZeroDivisionError | " --kappa "$D/k_ok.txt" 0.13
case_ all_skipped '^R!	-1	R! unparsed race_find line' "ucond_br3.u\$LUT6 bridge_i.udut.ulink_n4: skipped (request line not traced)"
case_ find_failed '^R!	-1	R! race_find failed' "" --failed race_find
case_ kappa_failed '^R!	-1	R! race_kappa failed' "$OK" --failed race_kappa
case_ kappa_missing '^R!	-1	R! race_kappa gave 0 line\(s\) for 1 race' "$OK" --kappa "$D/k_empty.txt" 0.13
case_ no_line '^R!	-?[0-9]+	R! ucond_br9.u\$LUT6 \(latch ulink_nolink: 1.17 sd, below 4.5\) has no line' "$OK
$SHORT"
[ -n "${KEEP_DIR:-}" ] || rm -rf "$D"; exit $bad
