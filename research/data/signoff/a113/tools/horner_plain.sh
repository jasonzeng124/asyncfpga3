#!/usr/bin/env bash
# the 4 horner_s2 plain jobs the killed first instance had not finished, 2 at a time, in run_so.sh's environment
cd /tmp/bot/tmp/signoff2
export TMPDIR=/tmp/bot/tmp/signoff2/tmp PYTHONDONTWRITEBYTECODE=1
export BD_SKEW_MUXN=1 PYTHONHASHSEED=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_JOBS=1
python3 scripts/one_run.py slow/min & python3 scripts/one_run.py slow/max & wait
python3 scripts/one_run.py today_0.20 & python3 scripts/one_run.py today_0.31 & wait
echo "horner plain done $(date -u +%H:%M:%S)"
