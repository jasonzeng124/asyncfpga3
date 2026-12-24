#!/usr/bin/env bash
# review_m12.sh -- m12 copy of scratch/m5d/review_m5d.sh.  The ackcut case's expectation, decided for m12: rc 0, status
# "clean 0" (M5d's, which m10 passed and m11 failed with rc 3).  Why: the case renames tm_r4's uload0.uhold to
# "uload0.uhold$LUT5" in the xray SDF's arcs.  M5b's refusal (npnr-m5b, rc 3) was there because the ACK CUT was not
# ported; M5d dropped it (v34 had no ACK CUT); v341b / m11 refused again (research c2d4f478bc3 has the ACK CUT, not
# ported); npnr-dack ports it, and m12 = m11 + dack drops the refusal in run_band and run_so.  So under m12 such a cell is
# no longer refused: the round runs, ack_cut decides at every candidate C node (here: no uhold$LUT6 half, so the S check
# refuses the cut or there is no candidate), no walk is cut, and the rows are the uncut ones (clean 0, as m10).  rc 3
# would now mean a refusal m12 does not have.  The case also prints the round's ACKCUT decision lines (ca_*.txt).
# review_m5b.sh BIN OUT -- M5b: the independent review of npnr-v34 (scratch/review/REVIEW.md), its refusals tested in
# the C++ round (rulec_round_test or rulec_round) on test_memory_10 s2 round 3 (runs/m5b/ref/tm_r3, a CLEAN route; as
# negctl_m5b.sh, without the race step).  Each case must give the named result:
#   ok        XRAY_NEGCTL_WRONG_PIP=0 CA_FAST_SELFCHECK=0 (the Python's "off" values)   -> rc 0, status "clean 0"
#   wrongpip  XRAY_NEGCTL_WRONG_PIP=1 (review 10)                                     -> rc 3, UNSUPPORTED ... =1 (not ported)
#   selfcheck CA_FAST_SELFCHECK=1 (review 10)                                         -> rc 3, UNSUPPORTED ... =1 (not ported)
#   linkdc    an instance named "<x>.ctl.ub" (a bd_link_dc controller; review 4)      -> rc 3, UNSUPPORTED bd_link_dc controller
#   ackcut    an instance named "<x>.uhold$LUT5" (R1 1's ack-cut site)                -> rc 3, UNSUPPORTED ack-cut site
#   noswitch  CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 (review 7: carried, written in inproc.txt's config lines) -> rc 0
# The renamed instance is uload0.uhold in the xray SDF's arcs (8 lines; its CELL entry keeps its name).  PASS / FAIL.
set -u
BIN=$(readlink -f "$1"); mkdir -p "$2"; OUT=$(readlink -f "$2")
D=$HOME/dev2/proj/afpga-npnr; RES=${RES_DIR:-$D/runs/m5b/resR1}; R=${TEST_R:-$D/runs/m5b/ref/tm_r3}; RN=${TEST_ROUND:-3}   # TEST_R / TEST_ROUND as negctl_m5b.sh
SPEC=$RES/research/data/suite/board/tree/test_memory_10_s2.spec
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
for kv in $(get ENV); do export "$kv"; done
export SZ_R=$RES SZ_START=$RES/$(get SIZES)
unset AUTO_RACE_Z AUTO_RACE_KAPPA
. ~/.venvs/afpga/bin/activate
X0=$R/seed1/pnr/soak_xray.sdf
sed 's|bridge_i\.udut\.uload0\.uhold/|bridge_i.udut.uload0.uhold.ctl.ub/|g' "$X0" > "$OUT/xray_linkdc.sdf"
sed 's|bridge_i\.udut\.uload0\.uhold/|bridge_i.udut.uload0.uhold\\$LUT5/|g' "$X0" > "$OUT/xray_ackcut.sdf"
declare -A WANT=(
  [ok]='rc 0 status clean 0'
  [wrongpip]='rc 3 UNSUPPORTED: environment: XRAY_NEGCTL_WRONG_PIP=1 (not ported)'
  [selfcheck]='rc 3 UNSUPPORTED: environment: CA_FAST_SELFCHECK=1 (not ported)'
  [linkdc]='rc 3 UNSUPPORTED: bd_link_dc controller bridge_i.udut.uload0.uhold.ctl.ub: rules L / K are not ported'
  [ackcut]='rc 0 status clean 0'   # m12: decided (ack_cut), not refused; see the header
  [noswitch]='rc 0 config: CA_CELL_BAND m36'
)
bad=0
for c in ok wrongpip selfcheck linkdc ackcut noswitch; do
  W=$OUT/$c; rm -rf "$W"; mkdir -p "$W/r3"
  ln -s "$R/seed1/pnr/soak_routed.json" "$W/r3/routed.json"; cp "$R/arcs.tsv" "$W/r3/arcs.tsv"
  X=$X0; [ $c = linkdc ] && X=$OUT/xray_linkdc.sdf; [ $c = ackcut ] && X=$OUT/xray_ackcut.sdf
  ( case $c in
      ok) export XRAY_NEGCTL_WRONG_PIP=0 CA_FAST_SELFCHECK=0 ;;
      wrongpip) export XRAY_NEGCTL_WRONG_PIP=1 ;;
      selfcheck) export CA_FAST_SELFCHECK=1 ;;
      noswitch) export CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 ;;
    esac
    nice -n 10 "$BIN" --dir "$W/r3" --round $RN --json "$W/r3/routed.json" --xray "$X" --threads 1 ${NOREV:+--no-rev-check} > "$W/out.txt" 2> "$W/err.txt" )
  rc=$?
  st=$(cat "$W/r3/status.txt" 2>/dev/null); msg=$(grep -m1 "UNSUPPORTED" "$W/err.txt" | sed 's/^rulec_round[a-z_]*: //')
  case $c in
    ok|ackcut) got="rc $rc status $st" ;;
    noswitch) got="rc $rc $(grep -m1 -o 'config: CA_CELL_BAND m36' "$W/r3/inproc.txt" 2>/dev/null)"
              got="$got; $(grep -m1 -o 'CA_PAD_STALL_PS [0-9-]*' "$W/r3/inproc.txt" 2>/dev/null); status $st" ;;
    *) got="rc $rc $msg" ;;
  esac
  case "$got" in "${WANT[$c]}"*) echo "PASS $c: $got" ;; *) echo "FAIL $c: $got (want: ${WANT[$c]})"; bad=1 ;; esac
  [ $c = ackcut ] && { grep -h '^ACKCUT' "$W"/r3/ca_*.txt 2>/dev/null | sort | uniq -c | sed 's/^/  ackcut decision: /'; echo "  ackcut decision lines: $(grep -h '^ACKCUT' "$W"/r3/ca_*.txt 2>/dev/null | wc -l)"; }
done
exit $bad
