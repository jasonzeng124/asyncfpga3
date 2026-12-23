#!/usr/bin/env bash
# chain_1a.sh -- M5d at v34.1a: build_both.sh (tc/m5d, tc/m5dc at npnr-m5d's head, -j2), then queue_m5d.sh tm_pQ tm_fQ.
# Started under taskset -c 6,7, so everything in it (builds, lanes) shares two CPUs.
D=$HOME/dev2/proj/afpga-npnr; cd "$D" || exit 1
bash scratch/m5d/build_both.sh || { echo "$(date -u +%FT%TZ) chain: builds FAILED, no lanes" >> runs/m5d/build.log; exit 1; }
bash scratch/m5d/queue_m5d.sh tm_pQ tm_fQ
