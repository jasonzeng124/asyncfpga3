#!/usr/bin/env bash
# strings_check.sh LABEL=BINARY... -- fix2 item 3: which test-hook environment names, and which flow knobs, a nextpnr
# binary holds (strings -a; whole words).  The flow build (hooks off) must hold no hook name and every flow knob.
HOOKS="NEXTPNR_SIZER_INPROC_NEGCTL NEXTPNR_SIZER_INPROC_FAIL NEXTPNR_SIZER_INPROC_KEEP NEXTPNR_SIZER_INPROC_ANYREV
NEXTPNR_SIZER_INPROC_THREADS NEXTPNR_SIZER_XRAY_NEGCTL NEXTPNR_SIZER_XRAY_CHECK NEXTPNR_SIZER_XRAY_KEEP XRAY_RC_NEGCTL
NEXTPNR_XRAY_SDF NEXTPNR_XRAY_ARCS NEXTPNR_XRAY_RAW NEXTPNR_XRAY_CHECK NEXTPNR_XRAY_SELECT RULEC_TRACE RULEC_SENS_LIMIT
RULEC_INJECT"
KNOBS="NEXTPNR_SIZER NEXTPNR_SIZER_DIR NEXTPNR_SIZER_INPROC NEXTPNR_SIZER_XRAY NEXTPNR_SIZER_SDF NEXTPNR_SIZE_SET
NEXTPNR_XRAY_STAMP XRAY_NEGCTL_WRONG_PIP CA_FAST_SELFCHECK"
for lb in "$@"; do
  L=${lb%%=*}; B=${lb#*=}; T=$(mktemp); strings -a "$B" > "$T"
  h=""; nh=0; for n in $HOOKS; do c=$(grep -cwF "$n" "$T"); [ "$c" -gt 0 ] && { h="$h $n($c)"; nh=$((nh+1)); }; done
  k=""; nk=0; for n in $KNOBS; do c=$(grep -cwF "$n" "$T"); if [ "$c" -gt 0 ]; then nk=$((nk+1)); else k="$k $n"; fi; done
  echo "$L: sha256 $(sha256sum "$B" | cut -c1-16); hook names $nh of 17:${h:- none}; flow knobs $nk of 9${k:+, missing:$k}"
  rm -f "$T"
done
