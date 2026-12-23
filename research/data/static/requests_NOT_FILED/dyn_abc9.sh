#!/bin/bash
#CLUSTER array=1-16 cores=2 mem=16G time=30
# dyn_abc9 (DRAFT, NOT FILED; helper sta, 2026-12-23; PROGRAM 23:16 item 3h "one sample with yosys -abc9 for
# Dynamatic's synthesis"): 4 kernels x 4 seeds of research/data/static/dyn_routes.tsv -- binary_search (RAM + control,
# rows 1-4), collatz p8 (control, rows 20-23), fir x2 (memory loop, rows 79-82), share_test_2 (DSP + RAM, rows
# 174-177) -- synthesised with synth_xilinx -abc9 (build38.sh's DYN38_ABC9=1, helper sta's build38_abc9.patch) and
# routed by npnr_a18, everything else as dynsta_a18.sh's arm 1 (the comparison: dynsta_a18 tasks 1-4, 20-23, 79-82,
# 174-177, same seeds, same nextpnr). Report per kernel: mean / range of the period (GLS band and --signoff slow) and
# of the LUT count (area.tsv), abc9 vs abc; adopt abc9 for Dynamatic only if it is faster.
# NEEDS AT THE FILING HEAD: what dynsta_a18.sh needs + build38_abc9.patch (the version where only DYN38_ABC9=1 turns
# it on). TESTED LOCALLY 2026-12-23 00:21Z on row 1 (binary_search s1, npnr_a18 as is): synth.log shows
# "synth_xilinx ... -noclkbuf -abc9", RTL judge + gls38 gates passed, status OK; LUTs 1040 vs 1184 with abc, GLS-band STA
# 6760.0 vs 7167.7 ps, SLOW_MAX 13097 vs 13348 (one seed: NOT a result; research/data/static/evidence/abc9_test.txt).
set -uo pipefail
NT=$SHARED/research_tc/npnr_a18
[ "$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = 8eb763d9512916cd ] || { echo "status=FLOW-FAILED (npnr_a18 is not 8eb763d9512916cd)" > "$OUT/result.txt"; exit 0; }
ROWS=(1 2 3 4 20 21 22 23 79 80 81 82 174 175 176 177)
N=${ROWS[$((TASK - 1))]}
export TC=$NT NP_WANT=8eb763d9512916cd DYN38_ABC9=1 DYNSTA_U_PS=${DYNSTA_U_PS:-0}
research/tools/static/dynsta_task.sh "$N" "$OUT" > "$OUT/log.txt" 2>&1
rc=$?
cat "$OUT/result.txt" 2>/dev/null
exit $rc
