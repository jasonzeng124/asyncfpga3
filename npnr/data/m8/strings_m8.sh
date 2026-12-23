#!/usr/bin/env bash
# strings_m8.sh LABEL=BINARY... -- m8 check 5: scratch/fix2/strings_check.sh (fix2's 17 test-hook names, 9 flow knobs), plus
# M6's two race names that m8 gates (NEXTPNR_SIZER_INPROC_RACE, NEXTPNR_SIZER_INPROC_RACE_NEGCTL) and fix2's log line
# "TEST BUILD (NPNR_TEST_HOOKS)"; whole words (strings -a).
set -u
bash $HOME/dev2/proj/afpga-npnr/scratch/fix2/strings_check.sh "$@"
for lb in "$@"; do
  L=${lb%%=*}; B=${lb#*=}; T=$(mktemp); strings -a "$B" > "$T"
  echo "$L: NEXTPNR_SIZER_INPROC_RACE $(grep -cwF NEXTPNR_SIZER_INPROC_RACE "$T"), NEXTPNR_SIZER_INPROC_RACE_NEGCTL $(grep -cwF NEXTPNR_SIZER_INPROC_RACE_NEGCTL "$T"), 'TEST BUILD (NPNR_TEST_HOOKS)' $(grep -cF 'TEST BUILD (NPNR_TEST_HOOKS)' "$T"); hook-name lines: $(grep -wE 'NEXTPNR_SIZER_INPROC_(NEGCTL|FAIL|KEEP|ANYREV|THREADS)|NEXTPNR_SIZER_XRAY_(NEGCTL|CHECK|KEEP)|XRAY_RC_NEGCTL|NEXTPNR_XRAY_(SDF|ARCS|RAW|CHECK|SELECT)|RULEC_TRACE|RULEC_SENS_LIMIT|RULEC_INJECT' "$T" | head -3 | tr '\n' '|')"
  rm -f "$T"
done
