#!/usr/bin/env bash
# replay_step.sh DIR ROUND -- a stand-in for research's size_step.sh (NEXTPNR_SIZER) that replays a finished sizer run:
# round ROUND's proposal (chains.tsv, status.txt) of the sizer dir REPLAY_FROM, no rule.  With NEXTPNR_XRAY_STAMP set it
# checks DIR/xray.stamp as the patched size_step.sh does (and fails the same way); the xray files stay in DIR.
set -uo pipefail
DIR=$(cd "$1" && pwd); I=$2; S=${REPLAY_FROM:?}/r$I
if [ -n "${NEXTPNR_XRAY_STAMP:-}" ]; then
  read -r xs_n xs_s xs_a xs_l 2>/dev/null < "$DIR/xray.stamp"
  [ "${xs_n:-}" = "$NEXTPNR_XRAY_STAMP" ] && [ "${xs_s:-}" = "$(stat -c %s "$DIR/xray.sdf" 2>/dev/null)" ] &&
    [ "${xs_a:-}" = "$(stat -c %s "$DIR/arcs.tsv" 2>/dev/null)" ] && [ "${xs_l:-}" = "$(stat -c %s "$DIR/xray.log" 2>/dev/null)" ] \
    || { echo "size_step: in-process xray files are not this round's (NEXTPNR_XRAY_STAMP $NEXTPNR_XRAY_STAMP, xray.stamp ${xs_n:-none})"; exit 1; }
  echo "replay_step: xray files from nextpnr in-process (stamp $NEXTPNR_XRAY_STAMP)"
else
  echo "replay_step: no NEXTPNR_XRAY_STAMP (xray_delay.py would run here)"
fi
[ -f "$S/chains.tsv" ] && [ -f "$S/status.txt" ] || { echo "replay_step: no round $I in $REPLAY_FROM"; exit 1; }
cp "$S/chains.tsv" "$S/status.txt" "$DIR/"
echo "replay_step: round $I: $(cat "$DIR/status.txt") (replayed from $S)"
