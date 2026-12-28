#!/usr/bin/env bash
# runstable.sh K VEC.hex [NRUNS] -- does every call of a v2 (memory) vector file return the same word on each of the
# bench's NRUNS runs (default GATE_NRUNS, else 2)? Exit 0 and "runstable: ok" if so; else exit 1, one line per call
# that differs.
#
# Why (2026-12-08, farm xblock_neg tasks 9-12): the bench's FIXED mode runs each call NRUNS times on the same arrays
# without refilling them, and bench_gate.sh fails a batch whose runs did not all return one value (mism_st bit 0,
# the repeatability latch; odata is the last run's). A kernel whose return reads a word that an earlier run of the
# same call wrote (au_it: b[i] > i reads a[b[i]] before this run stores it) returns different words on a right route,
# so the gate says FAIL with the last run's word right and every array right. Such a file cannot judge a route; this
# says so before the route is built. Expected values come from the C (oracle_mem.sh), never from a run.
set -uo pipefail
cd "$(dirname "$0")/../../.."
K=$1; V=$2; NR=${3:-${GATE_NRUNS:-2}}
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
for r in $(seq 1 "$NR"); do
  ORACLE_RUNS=$r research/tools/suite/oracle_mem.sh "$K" "$V" > "$T/r$r" 2> "$T/err" || { echo "runstable: NO-ORACLE at $r run(s): $(head -1 "$T/err")"; exit 2; }
done
python3 - "$NR" "$T" <<'EOF'
import sys
nr, t = int(sys.argv[1]), sys.argv[2]
runs = [open("%s/r%d" % (t, r)).read().split() for r in range(1, nr + 1)]
bad = []
for j, words in enumerate(zip(*runs)):
    if len(set(words)) > 1:
        bad.append("runstable: call %d returns %s after 1..%d run(s): the bench's repeatability latch fails a right route"
                   % (j, " / ".join(words), nr))
if len(set(map(len, runs))) > 1:
    bad.append("runstable: the oracle printed %s lines at 1..%d run(s)" % ("/".join(str(len(r)) for r in runs), nr))
print("\n".join(bad) if bad else "runstable: ok (%d calls, %d runs each)" % (len(runs[0]), nr))
sys.exit(1 if bad else 0)
EOF
