#!/usr/bin/env bash
# test_dynsta_clockband.sh [BUILD] -- sta_meas (research/tools/static/dynsta_cols.sh's own dyn_sta.py command line, read
# from that file) must see the clock network the GLS clocks the route with (helper dyntool, 2026-12-23; dynbuf4's group A:
# 8 Dynamatic rows FAIL the GLS at P = sta_meas rounded up to 10 ps, at the STA's own critical RAMB18 address pin).
# Run from a checkout with research/data/static/patches/dynsta applied (the request bodies' patch loop).
# Synthetic routes (one value per arc, so every band gives it), PS7 FCLKCLK0 -> BUFG -> clock pins:
#   POS-a  flop -> RAMB18 ADDRARDADDR5, the RAM's CLKARDCLK reached 30 ps BEFORE the flop's CK (the BRAM clock leaf is
#          shorter in prjxray: 854 vs 861-884 ps on f20c 489's route): sta_meas must be 200 + 1000 + 566 + 30 = 1796.0
#          (an ideal clock gives 1766.0: what HEAD's column prints, so HEAD FAILS here);
#   POS-b  flop -> flop, the capture CK reached 15 ps AFTER the launch CK: 200 + 1000 + 50 - 15 = 1235.0 (the same rule
#          both ways; ideal 1250.0);
#   NEG-a  POS-a's route with the clock network removed (no PS7 -> BUFG -> pin arcs): the column must REFUSE (exit != 0),
#          not fall back to an ideal clock;
#   NEG-b  a copy of the tree's dyn_sta.py with the capture arrival's sign flipped (setup += arrival): POS-a must then
#          give another number than 1796.0 (the check can fail).
# BUILD (optional): a kept dynsta build dir (KEEP_BUILD=1, BUILD/gls/xray_sta.sdf or xray.sdf + san_routed.json): prints
# the column's sta_meas with and without the clock (information).
# Prints one line per check and TEST PASS / TEST FAIL; exit 0 only on PASS.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd); C=$R/research/tools/static/dynsta_cols.sh; STA=$R/research/tools/suite/dyn_sta.py
W=$(mktemp -d "${TMPDIR:-/tmp}/t_clkband.XXXXXX")
line=$(grep -E '^python3 "\$STA" "\$X" .*> "\$O/sta_meas.txt"' "$C") || { echo "no sta_meas line in $C"; echo "TEST FAIL"; exit 1; }
# the column's flags, as dynsta_cols.sh passes them (GC expanded), without the netlist (no DSP here)
GC=$(sed -n 's/.*[ ;]GC=\([^ ;]*\).*/\1/p' "$C" | head -1)
flags=$(echo "$line" | sed -e 's/^python3 "\$STA" "\$X" //' -e 's/ *> "\$O\/sta_meas.txt".*//' -e 's/--netlist "\$NL" //' \
        -e "s/\\\$GC/$GC/" -e 's/--census//')
mk() {  # mk FILE CLOCK(0/1) RAMCLK FFCLK2 -- the synthetic SDF
  local f=$1 ck=$2 ramclk=$3 ff2=$4
  {
  echo '(DELAYFILE (SDFVERSION "3.0") (DESIGN "t") (DIVIDER /) (TIMESCALE 1ps)'
  echo ' (CELL (CELLTYPE "PS7_PS7") (INSTANCE ps7_i))'
  echo ' (CELL (CELLTYPE "BUFGCTRL") (INSTANCE bufg) (DELAY (ABSOLUTE (IOPATH I0 O (80:80:80) (80:80:80)))))'
  echo ' (CELL (CELLTYPE "SLICE_FFX") (INSTANCE ffa) (DELAY (ABSOLUTE (IOPATH (posedge CK) Q (200:200:200) (200:200:200)))))'
  echo ' (CELL (CELLTYPE "SLICE_FFX") (INSTANCE ffb) (DELAY (ABSOLUTE (IOPATH (posedge CK) Q (200:200:200) (200:200:200))))'
  echo '   (TIMINGCHECK (SETUPHOLD D (posedge CK) (50) (60))))'
  echo ' (CELL (CELLTYPE "RAMB18E1_RAMB18E1") (INSTANCE ram) (DELAY (ABSOLUTE (IOPATH CLKARDCLK DOADO0 (900:900:900) (900:900:900))))'
  echo '   (TIMINGCHECK (SETUPHOLD (posedge ADDRARDADDR5) (posedge CLKARDCLK) (566:566:566) (360:360:360))))'
  echo ' (CELL (CELLTYPE "top") (INSTANCE ) (DELAY (ABSOLUTE'
  if [ "$ck" = 1 ]; then
    echo '   (INTERCONNECT ps7_i/FCLKCLK0 bufg/I0 (300:300:300) (300:300:300))'
    echo "   (INTERCONNECT bufg/O ffa/CK (520:520:520) (520:520:520))"
    echo "   (INTERCONNECT bufg/O ffb/CK ($ff2:$ff2:$ff2) ($ff2:$ff2:$ff2))"
    echo "   (INTERCONNECT bufg/O ram/CLKARDCLK ($ramclk:$ramclk:$ramclk) ($ramclk:$ramclk:$ramclk))"
  fi
  echo '   (INTERCONNECT ffa/Q ram/ADDRARDADDR5 (1000:1000:1000) (1000:1000:1000))'
  echo '   (INTERCONNECT ffa/Q ffb/D (900:900:900) (900:900:900))'
  echo '   (INTERCONNECT ram/DOADO0 ffb/D (100:100:100) (100:100:100))'
  echo ' )))'
  echo ')'
  } > "$f"
}
per() { grep -oP '(?<=period_ps )\S+' "$1" | head -1; }
ok=1
# POS-a: ffa CK at 300+80+520 = 900, ram CLK at 870 (30 early); ffb far away in time (its path is shorter)
mk "$W/a.sdf" 1 490 520
# shellcheck disable=SC2086
python3 "$STA" "$W/a.sdf" $flags --paths 1 --dsp off > "$W/a.txt" 2> "$W/a.err"; pa=$(per "$W/a.txt")
echo "POS-a flop -> RAMB18 ADDR, RAM clock 30 ps early: sta_meas ${pa:-none} (must be 1796.0; ideal clock 1766.0)  [flags: $flags]"
[ "$pa" = 1796.0 ] || ok=0
# POS-b: only the flop -> flop path matters: drop the RAM path's weight by giving ffb a far later... use a route with the
# RAM path short: ADDR arc 100 -> RAM path 200+100+566 = 866; ffb CK 15 ps after ffa's
mk "$W/b.sdf" 1 520 535; sed -i 's/ffa\/Q ram\/ADDRARDADDR5 (1000:1000:1000) (1000:1000:1000)/ffa\/Q ram\/ADDRARDADDR5 (100:100:100) (100:100:100)/; s/ffa\/Q ffb\/D (900:900:900) (900:900:900)/ffa\/Q ffb\/D (1000:1000:1000) (1000:1000:1000)/; s/ram\/DOADO0 ffb\/D (100:100:100) (100:100:100)/ram\/DOADO0 ffb\/D (10:10:10) (10:10:10)/' "$W/b.sdf"
# shellcheck disable=SC2086
python3 "$STA" "$W/b.sdf" $flags --paths 1 --dsp off > "$W/b.txt" 2> "$W/b.err"; pb=$(per "$W/b.txt")
echo "POS-b flop -> flop, capture clock 15 ps late: sta_meas ${pb:-none} (must be 1235.0; ideal clock 1250.0)"
[ "$pb" = 1235.0 ] || ok=0
# NEG-a: no clock network
mk "$W/n.sdf" 0 490 520
# shellcheck disable=SC2086
python3 "$STA" "$W/n.sdf" $flags --paths 1 --dsp off > "$W/n.txt" 2> "$W/n.err"; rc=$?
pn=$(per "$W/n.txt")
echo "NEG-a no clock network: exit $rc, period ${pn:-none} -- must refuse (exit != 0): $(tail -1 "$W/n.err" | cut -c1-120)"
[ "$rc" != 0 ] || ok=0
# NEG-b: a mutant with the capture arrival's sign flipped must not give POS-a's number
sed 's/            setup\[node\] -= ca$/            setup[node] += ca/' "$STA" > "$W/dyn_sta_mut.py"
if cmp -s "$STA" "$W/dyn_sta_mut.py"; then
  echo "NEG-b mutant: the line 'setup[node] -= ca' is not in $STA (nothing to mutate)"; ok=0
else
  # shellcheck disable=SC2086
  python3 "$W/dyn_sta_mut.py" "$W/a.sdf" $flags --paths 0 --dsp off > "$W/m.txt" 2>&1; pm=$(per "$W/m.txt")
  echo "NEG-b sign-flipped mutant on POS-a: sta_meas ${pm:-none} (must differ from 1796.0)"
  [ -n "$pm" ] && [ "$pm" != 1796.0 ] || ok=0
fi
if [ -n "${1:-}" ]; then
  B=$(cd "$1" && pwd); X=$B/gls/xray_sta.sdf; [ -f "$X" ] || X=$B/gls/xray.sdf
  # shellcheck disable=SC2086
  i=$(python3 "$STA" "$X" --netlist "$B/gls/san_routed.json" $(echo "$flags" | sed 's/--clock band//') --paths 0 2>/dev/null | grep -oP '(?<=period_ps )\S+' | head -1)
  # shellcheck disable=SC2086
  b=$(python3 "$STA" "$X" --netlist "$B/gls/san_routed.json" $flags --paths 0 2>/dev/null | grep -oP '(?<=period_ps )\S+' | head -1)
  echo "BUILD $B: the column's sta_meas $b (ideal clock $i)"
fi
[ "${KEEP_TEST:-0}" = 1 ] && echo "kept $W" || rm -rf "$W"
[ $ok = 1 ] && { echo "TEST PASS"; exit 0; } || { echo "TEST FAIL"; exit 1; }
