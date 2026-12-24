#!/bin/bash
# final_e2e.sh -- the two patched scripts end to end with the FINAL gate: gls38.sh on crcu8 s1 x2, bench_gate.sh
# GATE_ANNOTATE=1 on lfsrfind s2 x4 (draw:10101)
SH=/orcd/scratch/orcd/012/zjason/afpga/shared; WT=$SH/helpers/gen_annot/wt
export TMPDIR=/tmp/bot/tmp/gen_annot TC=$SH/research_tc/npnr_a18
B=/tmp/bot/tmp/gen_annot/dynb/A_crcu8_s1_x2; rm -rf $B/gls_final
T0=$(date +%s); $WT/research/tools/dyn38/gls38.sh $B $B/gls_final > $B/gls_final.log 2>&1; echo "gls38 crcu8 rc=$? $(( $(date +%s) - T0 )) s"
grep -E '^(annotate|annotgate):' $B/gls_final/provenance.txt
O=/tmp/bot/tmp/gen_annot/ours/lfsr_s2; rm -rf $O/wfinal
T0=$(date +%s); GATE_ANNOTATE=1 $WT/research/tools/eventgraph/bench_gate.sh $O/hw lfsrfind_bench_gen $O/wfinal $WT/kernels/lfsrfind/vec.hex $WT/kernels/lfsrfind/vec.exp draw:10101 > $O/bench_final.out 2>&1
echo "bench_gate lfsr_s2 rc=$? $(( $(date +%s) - T0 )) s: $(tail -1 $O/bench_final.out)"
grep -E '^GENANNOT|^unused' $O/wfinal/draw_10101/annotate.log | cut -c1-250
echo E2E-DONE
