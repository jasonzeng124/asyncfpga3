#!/bin/bash
# after_B_run_A.sh -- start the control rebuild A only when B's rebuild has finished (two x8 in-place sizers at once
# exceeded the job's 64 GB at 22:57Z: A's rule at 0.31 was killed, status 9, and A's sdf came out 94137f4e, not fb9daeec)
WD=$SHARED/helpers/idxreset
until grep -q "^rebuild rc=" "$WD/out_B/log.txt" 2>/dev/null && ! grep -q "^rebuild rc=[1-9]" "$WD/out_B/log.txt" \
      || ! ps -p "$1" > /dev/null 2>&1; do sleep 30; done
echo "$(date -u +%FT%TZ) after_B_run_A: B rebuild line: $(grep '^rebuild rc=' "$WD/out_B/log.txt" | tail -1 | cut -c1-120)"
exec "$WD/scripts/build_draw.sh" A "$WD/wt/research/data/idxreset/specs/A_iterative_sqrt_s4_u8.spec" "10403"
