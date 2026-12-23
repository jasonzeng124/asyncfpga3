#!/usr/bin/env bash
# build_after_refs.sh -- wait for the pin reference worker (runs/m5d/ref/ref.log "worker done"), then build_both.sh (2 cores)
D=$HOME/dev2/proj/afpga-npnr
while ! grep -q "worker done" $D/runs/m5d/ref/ref.log 2>/dev/null; do sleep 20; done
exec bash $D/scratch/m5d/build_both.sh
