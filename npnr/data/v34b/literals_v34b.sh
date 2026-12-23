#!/usr/bin/env bash
# literals_v34b.sh -- check (f)'s literals: each part's fingerprint in tc/v34b, tc/v34bc, tc/v34bt and its absence in
# tc/a21, the installed binary and (for M5b's verdict and v34b's residue line) tc/v34; then the test-hook names and
# NEXTPNR_NET_WEIGHTS in each binary's strings (the flow and compat builds must have none).
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr
I=$(readlink -f $HOME/dev2/lib/fpgatoolchain)/openxc7/bin/nextpnr-xilinx
L=("hold_fix: same-clock flop hold repaired by an INT-tile detour"
   "hold_fix: hold3: registered DSP48E1 arcs in the check, a wider second detour search"
   "sizer: in-process rounds: %d ok"
   "races in C++ (%s; research race scripts %s)"
   "cycle: selection: %s"
   "verdict: %s -- %d sized row(s) below slack"
   "comparison(s) within %g ps of their bound read as at the bound"
   "race scripts of none of a3cb05fa07 + R1 2, f095e385ee, 08a7630309")
H=(NEXTPNR_SIZER_INPROC_FAIL NEXTPNR_SIZER_INPROC_NEGCTL NEXTPNR_SIZER_INPROC_KEEP NEXTPNR_SIZER_INPROC_ANYREV
   NEXTPNR_SIZER_INPROC_THREADS NEXTPNR_SIZER_INPROC_RACE_NEGCTL NEXTPNR_SIZER_XRAY_CHECK NEXTPNR_SIZER_XRAY_KEEP
   NEXTPNR_HOLD_PLANT_HOLD NEXTPNR_HOLD_SDF NEXTPNR_XRAY_SDF NEXTPNR_XRAY_ARCS NEXTPNR_XRAY_RAW NEXTPNR_XRAY_CHECK
   NEXTPNR_XRAY_SELECT XRAY_DB_ORDER XRAY_RC_NEGCTL RULEC_TRACE RULEC_SENS_LIMIT RULEC_INJECT NEXTPNR_NET_WEIGHTS nojson)
for b in tc/v34b tc/v34bc tc/v34bt tc/v34 tc/a21 installed; do
  f=$D/$b/openxc7/bin/nextpnr-xilinx; [ $b = installed ] && f=$I
  s=$(mktemp); strings -a "$f" > "$s"
  line="$b ($(sha256sum < "$f" | cut -c1-16)):"
  for l in "${L[@]}"; do grep -qF -- "$l" "$s" && line+=" Y" || line+=" -"; done
  hn=""; for h in "${H[@]}"; do grep -qF -- "$h" "$s" && hn+=" $h($(grep -cF -- "$h" "$s"))"; done
  echo "$line | hook names:${hn:- none}"
  rm -f "$s"
done
echo "columns: ${#L[@]} literals in this order:"; for l in "${L[@]}"; do echo "  $l"; done
