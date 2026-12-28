#!/bin/bash
# rtl_checks.sh OUTDIR -- the prefetch helper's zero-delay RTL checks of ns_search (research/data/prefetch/README.md
# "Correctness"): rtl_addr.sh (rtl_bench.sh + the PFMON address monitor, BDC_AUTO=1 as the flow emits) on four fixtures x
# two vector files; expected values from the C (oracle_mem.sh). Run from a tree whose build/frontend/ns_search is the
# CONTROL fixture (gen_bench.py reads the signature there; all four fixtures have the same signature). Sequential (1 core).
#   fixtures (FX dir, env): pf = the arm (fixtures_x2/ns_search), base = the control (validation fixture), neg1 =
#   FE_PREFETCH_NEG=1 (off by one), noguard = FE_PREFETCH_NEG=noguard (no bound guard)
#   vectors: kvec = kernels/ns_search/vec.hex (13 calls), ext = ext.hex (15 calls: first / last / no element, in-row
#   positions, duplicates in one row and across rows, INT_MIN; built by memvec.py, ext.cmd)
O=$1; mkdir -p "$O"; FX=${FX:?the directory of ns_search_pf.mlir, _base, _neg_1, _neg_noguard}; V=${V:?dir with ext.hex ext.exp}
for f in pf base neg_1 neg_noguard; do
  for v in kvec ext; do
    if [ $v = kvec ]; then H=kernels/ns_search/vec.hex; E=$V/vec_c.exp; else H=$V/ext.hex; E=$V/ext.exp; fi
    W=$O/w_${f}_$v; rm -rf "$W"
    r=$(BDC_AUTO=1 RTL_MLIR=$FX/ns_search_$f.mlir timeout 5400 research/data/prefetch/rtl_addr.sh ns_search $H $E $W 2>&1 | tail -1)
    m=$(grep '^PFMON' $W/run.log | grep -c 'OUT OF RANGE')
    mx=$(grep '^PFMON.*max addr' $W/run.log | sed -E 's/.*(umem_controller[0-9]+).*max addr ([0-9]+).*/\1=\2/' | sort -t= -k1,1 -k2,2n | awk -F= '{m[$1]=$2} END {for (k in m) printf "%s max %s; ", k, m[k]}')
    echo "$f $v :: $r :: PFMON out-of-range lines $m; $mx" | tee -a "$O/rtl_checks.txt"
    rm -rf "$W/build" "$W/rtl.vvp"
  done
done
