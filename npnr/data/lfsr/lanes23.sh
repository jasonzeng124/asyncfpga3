#!/usr/bin/env bash
# lanes23.sh -- lfsr helper: iteration 1 rebuilt alone twice (rebuild_it1.sh), one after the other under the lane lock:
#   L2 k:   tc/lfsrk (npnr-m11 flow semantics + test hooks), keeping each round's in-process xray SDF and corner SDFs
#   L3 a21: tc/a21 (the farm's a21 source, a desktop build) with research's Python step (size_step.sh) each round
S=$HOME/dev2/proj/afpga-npnr/scratch/lfsr; T=$HOME/dev2/proj/afpga-npnr/tc
echo "L2 start $(date -u +%T)"
bash $S/rebuild_it1.sh k $T/lfsrk NEXTPNR_SIZER_XRAY_KEEP=1 NEXTPNR_SIZER_INPROC_KEEP=1
echo "L2 end $(date -u +%T); L3 start"
bash $S/rebuild_it1.sh a21 $T/a21
echo "L3 end $(date -u +%T)"
