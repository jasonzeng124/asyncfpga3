#!/usr/bin/env bash
# literals_m15.sh -- m15pre copy of scratch/m14/literals_m14.sh: m14's sixteen columns + m15's own refusal "npnr-m14 is the
# build for ea5c9fd7c4c + sdf_unescape_all" + the pre-build's test pin "npnr-m15 pre-build" + the parallel-arc refusal's
# new words "this port does not match it" + its old words "npnr-m12 and npnr-m13 do not match it" (must be absent in
# tc/m15pre*), in tc/m15pre, tc/m15prec, tc/m15pret against tc/m14*, tc/polf*, tc/a21 and the installed binary; hook
# names as m14's (flow / compat lines against tc/m14 / tc/m14c).  m14 header:
# literals_m14.sh -- m14 copy of scratch/m13/literals_m13.sh: m13's fifteen literal columns and m14's own, "npnr-m13 is the
# build for ea5c9fd7c4c" (the ea5c9fd7c4c refusal, rulec_round.cc; absent in tc/m13* (no such refusal), tc/m12*, tc/a21 and
# the installed binary), in tc/m14, tc/m14c, tc/m14t against tc/m13*, tc/m12*, tc/a21 and the installed binary; the farm
# fingerprints: m13's thirteen (np_build_m13.sh's list, literals_m13.sh's F) plus m14's own; hook names as m13's.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr
# The farm request's fingerprints for m14: m13's thirteen and m14's own (the fourteenth: absent in tc/m13*, tc/m12*,
# tc/a21 and the installed binary).  Checked at the end of this script.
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
   "parallel arc(s) into the joined pin %s from %s"
   "npnr-m12 is the build for c2d4f478bc3"
   "npnr-m13 is the build for ea5c9fd7c4c"
   "npnr-m14 is the build for ea5c9fd7c4c + sdf_unescape_all")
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
   "parallel arc(s) into the joined pin %s from %s"
   "npnr-m12 is the build for c2d4f478bc3"
   "npnr-m13 is the build for ea5c9fd7c4c"
   "npnr-m14 is the build for ea5c9fd7c4c + sdf_unescape_all"
   "npnr-m15 pre-build"
   "this port does not match it"
   "npnr-m12 and npnr-m13 do not match it")
H=(NEXTPNR_SIZER_INPROC_FAIL NEXTPNR_SIZER_INPROC_NEGCTL NEXTPNR_SIZER_INPROC_KEEP NEXTPNR_SIZER_INPROC_ANYREV
   NEXTPNR_SIZER_INPROC_THREADS NEXTPNR_SIZER_INPROC_RACE_NEGCTL NEXTPNR_SIZER_INPROC_RACE NEXTPNR_SIZER_XRAY_CHECK
   NEXTPNR_SIZER_XRAY_KEEP NEXTPNR_SIZER_XRAY_NEGCTL NEXTPNR_SIZER_INPROC NEXTPNR_SIZER_XRAY
   NEXTPNR_HOLD_PLANT_HOLD NEXTPNR_HOLD_SDF NEXTPNR_XRAY_SDF NEXTPNR_XRAY_ARCS NEXTPNR_XRAY_RAW NEXTPNR_XRAY_CHECK
   NEXTPNR_XRAY_SELECT XRAY_DB_ORDER XRAY_RC_NEGCTL RULEC_TRACE RULEC_SENS_LIMIT RULEC_INJECT NEXTPNR_NET_WEIGHTS nojson
   so_dip_plant so_c_plant RULEC_NEG_ACKCUT RULEC_DEBUG_FOREIGN RULEC_W_TEST)
B=(tc/m15pre tc/m15prec tc/m15pret tc/m14 tc/m14c tc/m14t tc/polf tc/polfc tc/a21 installed)
for b in "${B[@]}"; do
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
echo "flow / compat strings that hold a hook name (the exact lines), tc/m15pre and tc/m15prec against tc/m14 and tc/m14c:"
for b in tc/m15pre tc/m15prec tc/m14 tc/m14c; do strings -a $D/$b/openxc7/bin/nextpnr-xilinx | grep -wE "$(IFS='|'; echo "${H[*]}")" | sort | uniq -c | sed "s|^|  $b: |"; done
echo "farm fingerprints (${#F[@]}: m13's thirteen + m14's own + m15's own), present per binary:"
for b in "${B[@]}"; do
  f=$D/$b/openxc7/bin/nextpnr-xilinx; [ $b = installed ] && f=$I; [ -f "$f" ] || continue
  n=0; for l in "${F[@]}"; do grep -qaF -- "$l" "$f" && n=$((n+1)); done
  echo "  $b: $n / ${#F[@]}; m13's own: $(grep -qaF -- "${F[12]}" "$f" && echo present || echo absent); m14's own: $(grep -qaF -- "${F[13]}" "$f" && echo present || echo absent); m15's own: $(grep -qaF -- "${F[14]}" "$f" && echo present || echo absent)"
done
