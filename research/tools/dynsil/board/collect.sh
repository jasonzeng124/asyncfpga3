#!/usr/bin/env bash
# collect.sh ROOT -- copy the records of the board edge bench from ROOT/collatz_sS (board/build.sh, gls_build.sh,
# edge.sh, cdc_check.py; S = 1..4) into research/data/dynsil/board/:
#   src/        the Verilog every seed was routed from (dynb_top.v, v/*.v; identical across seeds -- checked), kernel,
#               hw_mlir_md5.txt: what rebuild.sh routes
#   vec.hex vec.exp est.txt est_all.txt   the calls, the C's answers, the estimator's cycles (+ law), as judged
#   dynedge_vec.tcl   gen_vec_tcl.py on the committed copies (what xsdb_dynedge.tcl sources)
#   sS/         dynb_top.bit, md5.txt (fasm, bitstream from the sync word, .bit file, routed json, sdf, nextpnr sha256),
#               route.txt, toolchain.txt, gls_provenance.txt, rtl_summary.txt, sta.txt, edge.txt, sweep_sorted.tsv, cdc.txt,
#               predict.tsv (predict.sh, if run)
#   negctl/     ROOT/../negctl/*.txt and ROOT/../negcdc/{a,b}/cdc.txt, if present (the negative controls' outputs)
#   edges.tsv   one row per seed (edge.sh's columns, with a header)
set -euo pipefail
RT=$1
R=$(cd "$(dirname "$0")/../../../.." && pwd); BD=$R/research/tools/dynsil/board; DD=$R/research/data/dynsil/board
mkdir -p "$DD/src/v"
S1=$RT/collatz_s1
for S in 2 3 4; do
  cmp -s "$S1/dynb_top.v" "$RT/collatz_s$S/dynb_top.v" || { echo "dynb_top.v differs on seed $S"; exit 1; }
  diff -rq "$S1/v" "$RT/collatz_s$S/v" > /dev/null || { echo "export differs on seed $S"; exit 1; }
done
cp "$S1/dynb_top.v" "$S1/kernel" "$S1/hw_mlir_md5.txt" "$DD/src/"; cp "$S1"/v/*.v "$DD/src/v/"
cp "$S1/vec.hex" "$S1/vec.exp" "$S1/est.txt" "$S1/est_all.txt" "$DD/"
python3 "$BD/gen_vec_tcl.py" "$DD/vec.hex" "$DD/vec.exp" "$DD/est_all.txt" "$(cat "$S1/nwords")" 32 > "$DD/dynedge_vec.tcl"
printf 'kernel\tseed\tnextpnr_clk_ps\tsta_nextpnr_sdf_ps\tsta_slowmax_ps\tsta_meas_dyncorner_ps\tsta_meas_gls_ps\tedge_ps\tfirst_fail_ps\tedge_over_sta\tcalls\tnonmonotone_passes\tsta_wrapper_only_ps\tsta_host_ps\tnextpnr_hclk_ps\tref_ps\tref_verdict\n' > "$DD/edges.tsv"
for S in 1 2 3 4; do
  W=$RT/collatz_s$S; O=$DD/s$S; mkdir -p "$O"
  cp "$W/route/dynb_top.bit" "$W/route/route.txt" "$W/route/toolchain.txt" "$O/"
  cp "$W/gls/provenance.txt" "$O/gls_provenance.txt"; cp "$W/rtl/summary.txt" "$O/rtl_summary.txt"
  cp "$W/edge/sta.txt" "$W/edge/edge.txt" "$W/edge/sweep/sweep_sorted.tsv" "$O/"
  [ -f "$W/predict/predict.tsv" ] && cp "$W/predict/predict.tsv" "$O/"
  python3 "$BD/cdc_check.py" "$W/route/dynb_top_routed.json" > "$O/cdc.txt" || true
  { echo "fasm           $(md5sum < "$W/route/dynb_top.fasm" | cut -c1-32)"
    echo "bit_from_sync  $(python3 "$BD/bitmd5.py" "$W/route/dynb_top.bit" | cut -d' ' -f1)"
    echo "bit_file       $(md5sum < "$W/route/dynb_top.bit" | cut -c1-32)   (header carries the build date)"
    echo "routed_json    $(md5sum < "$W/route/dynb_top_routed.json" | cut -c1-32)"
    echo "sdf            $(md5sum < "$W/route/dynb_top.sdf" | cut -c1-32)"
    echo "nextpnr        $(head -1 "$W/route/toolchain.txt")"; } > "$O/md5.txt"
  tail -1 "$W/edge/edge.txt" >> "$DD/edges.tsv"
done
N=$(dirname "$RT")
if [ -d "$N/negctl" ] || [ -d "$N/negcdc" ]; then
  mkdir -p "$DD/negctl"
  cp "$N"/negctl/*.txt "$DD/negctl/" 2>/dev/null || true
  for v in a b; do [ -f "$N/negcdc/$v/cdc.txt" ] && cp "$N/negcdc/$v/cdc.txt" "$DD/negctl/cdc_variant_$v.txt"; done
fi
echo "collected into $DD"
