#!/usr/bin/env bash
# After the full Mathlib build: put back the five Signoff files EXACTLY as committed (import Mathlib), rebuild them,
# re-run the axiom audit and every witness file.
set -u
cd /tmp/bot/t272/f/proj
export PATH=$HOME/.elan/toolchains/leanprover--lean4---v4.35.0/bin:$PATH
mkdir -p /tmp/bot/t272/f/subset_copies && cp Formal/Signoff/*.lean /tmp/bot/t272/f/subset_copies/
for f in Starts Ix Walks Credit Corner; do cp /tmp/bot/t272/f/fm/formal/lean/Formal/Signoff/$f.lean Formal/Signoff/$f.lean; done
for f in Starts Ix Walks Credit Corner; do cmp Formal/Signoff/$f.lean /tmp/bot/t272/f/fm/formal/lean/Formal/Signoff/$f.lean && echo "identical to e9f692661b: $f"; done
date -u
LEAN_NUM_THREADS=4 taskset -c 1,3,5,9 lake build Formal.Signoff.Starts Formal.Signoff.Ix Formal.Signoff.Walks Formal.Signoff.Credit Formal.Signoff.Corner > /tmp/bot/t272/f/out/build_committed.log 2>&1; echo "BUILD_RC=$?"
grep -E "error|declaration uses|Build completed|✖" /tmp/bot/t272/f/out/build_committed.log | head
date -u
LEAN_NUM_THREADS=2 /tmp/bot/t272/f/out/axiom_audit_signoff.sh /tmp/bot/t272/f/proj Formal.Signoff.Starts Formal.Signoff.Ix Formal.Signoff.Walks Formal.Signoff.Credit Formal.Signoff.Corner > /tmp/bot/t272/f/out/axiom_audit_committed.out 2>&1
grep -E "AUDIT|BAD" /tmp/bot/t272/f/out/axiom_audit_committed.out
for w in W_Starts W_Ix W_IxLive W_IxExtra W_Credit W_Walks W_Corner; do /tmp/bot/t272/f/out/chk.sh AuditF/$w.lean | tail -1; done
