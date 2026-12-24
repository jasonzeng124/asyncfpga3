#!/usr/bin/env bash
# literals_m12.sh -- m12 copy of scratch/m11/literals_m11.sh: m11's 13 literals (the farm request's eleven -- np_build_m11.sh's
# fp lines -- plus m10's "decision(s) of the rule's own" and P4's X row) and m12's own: the parallel-arc refusal
# "parallel arc(s) into the joined pin %s from %s" (rulec_ackcut.cc; absent in tc/m11* and tc/dack*), in tc/m12, tc/m12c,
# tc/m12t against tc/m11*, tc/dack*, tc/a21 and the installed binary; hook names adds dack's RULEC_NEG_ACKCUT (test
# builds only) and RULEC_DEBUG_FOREIGN (dack's diagnosis file, read by every build: debug lines only).
# literals_m11.sh -- m11 copy of scratch/m10/literals_m10.sh, with v341b's literals (carrydi's FAIL line, P4's X row) and
# tc/m11*, tc/m10*, tc/v341b* in the table.  m10 header: scratch/v34b/literals_v34b.sh for m10: v34b's 7 fingerprint literals (np_build_v34b.sh) and the
# sign-off's two (np_build_m10.sh) in tc/m10, tc/m10c, tc/m10t, against tc/m9, tc/v34b, tc/a21 and the installed binary;
# m10's own residue line; then the test-hook names in each binary's strings (the flow and compat builds: none but the
# known dead strings) and NEXTPNR_SIZER_INPROC_RACE (gone with =script) / NEXTPNR_NET_WEIGHTS.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr
# The farm request's fingerprints for m12 (np_build_m12.sh, when filed): np_build_m11.sh's eleven fp literals and m12's own
# (the twelfth: absent in tc/m11*, tc/dack*, tc/a21 and the installed binary).  Checked at the end of this script.
F=("hold_fix: same-clock flop hold repaired by an INT-tile detour"
   "hold_fix: hold3: registered DSP48E1 arcs in the check, a wider second detour search"
   "sizer: in-process rounds: %d ok"
   "races in C++ (%s; research race scripts %s)"
   "cycle: selection: %s"
   "verdict: %s -- %d sized row(s) below slack"
   "comparison(s) within %g ps of their bound read as at the bound"
   "the v34 sign-off at %s"
   "join dip gate (research's signoff_size.py --dip-gate): "
   "CARRY4 DI arcs incomplete: %zu cell(s) with no IOPATH to put them after"
   "npnr-m10 is the build for c100d8aad5"
   "parallel arc(s) into the joined pin %s from %s")
I=$(readlink -f $HOME/dev2/lib/fpgatoolchain)/openxc7/bin/nextpnr-xilinx
L=("hold_fix: same-clock flop hold repaired by an INT-tile detour"
   "hold_fix: hold3: registered DSP48E1 arcs in the check, a wider second detour search"
   "sizer: in-process rounds: %d ok"
   "races in C++ (%s; research race scripts %s)"
   "cycle: selection: %s"
   "verdict: %s -- %d sized row(s) below slack"
   "comparison(s) within %g ps of their bound read as at the bound"
   "the v34 sign-off at %s"
   "join dip gate (research's signoff_size.py --dip-gate): "
   "decision(s) of the rule's own (sign-off credits, A'j)"
   "CARRY4 DI arcs incomplete: %zu cell(s) with no IOPATH to put them after"
   "X signoff twin: %d arc read(s) with no MIN value"
   "npnr-m10 is the build for c100d8aad5"
   "parallel arc(s) into the joined pin %s from %s")
H=(NEXTPNR_SIZER_INPROC_FAIL NEXTPNR_SIZER_INPROC_NEGCTL NEXTPNR_SIZER_INPROC_KEEP NEXTPNR_SIZER_INPROC_ANYREV
   NEXTPNR_SIZER_INPROC_THREADS NEXTPNR_SIZER_INPROC_RACE_NEGCTL NEXTPNR_SIZER_INPROC_RACE NEXTPNR_SIZER_XRAY_CHECK
   NEXTPNR_SIZER_XRAY_KEEP NEXTPNR_SIZER_XRAY_NEGCTL NEXTPNR_SIZER_INPROC NEXTPNR_SIZER_XRAY
   NEXTPNR_HOLD_PLANT_HOLD NEXTPNR_HOLD_SDF NEXTPNR_XRAY_SDF NEXTPNR_XRAY_ARCS NEXTPNR_XRAY_RAW NEXTPNR_XRAY_CHECK
   NEXTPNR_XRAY_SELECT XRAY_DB_ORDER XRAY_RC_NEGCTL RULEC_TRACE RULEC_SENS_LIMIT RULEC_INJECT NEXTPNR_NET_WEIGHTS nojson
   so_dip_plant so_c_plant RULEC_NEG_ACKCUT RULEC_DEBUG_FOREIGN)
for b in tc/m12 tc/m12c tc/m12t tc/m11 tc/m11c tc/m11t tc/dack tc/dackc tc/a21 installed; do
  f=$D/$b/openxc7/bin/nextpnr-xilinx; [ $b = installed ] && f=$I
  [ -f "$f" ] || { echo "$b: no binary"; continue; }
  s=$(mktemp); strings -a "$f" > "$s"
  line="$b ($(sha256sum < "$f" | cut -c1-16)):"
  for l in "${L[@]}"; do grep -qF -- "$l" "$s" && line+=" Y" || line+=" -"; done
  hn=""; for h in "${H[@]}"; do n=$(grep -cw -- "$h" "$s"); [ "$n" -gt 0 ] && hn+=" $h($n)"; done
  echo "$line | hook names:${hn:- none}"
  rm -f "$s"
done
echo "columns: ${#L[@]} literals in this order:"; for l in "${L[@]}"; do echo "  $l"; done
echo "flow / compat strings that hold a hook name (the exact lines):"
for b in tc/m12 tc/m12c; do strings -a $D/$b/openxc7/bin/nextpnr-xilinx | grep -wE "$(IFS='|'; echo "${H[*]}")" | sort | uniq -c | sed "s|^|  $b: |"; done
echo "farm fingerprints (${#F[@]}: np_build_m11.sh's eleven + m12's own), present per binary:"
for b in tc/m12 tc/m12c tc/m12t tc/m11 tc/m11c tc/dack tc/dackc tc/a21 installed; do
  f=$D/$b/openxc7/bin/nextpnr-xilinx; [ $b = installed ] && f=$I; [ -f "$f" ] || continue
  n=0; for l in "${F[@]}"; do grep -qaF -- "$l" "$f" && n=$((n+1)); done
  echo "  $b: $n / ${#F[@]}; m12's own: $(grep -qaF -- "${F[11]}" "$f" && echo present || echo absent)"
done
