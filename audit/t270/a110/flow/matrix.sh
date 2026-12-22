#!/usr/bin/env bash
# matrix.sh: the gy7 / gv1 / gx129 runs (and the 4 A/B kernels) across the four trees. Sequential (1 core).
A=/tmp/bot/t270/a110; R=$A/flow/run_one.sh
for k in gy7 gv1 gx129; do
  $R neg     $A/tree_neg     $k FE_UNROLL_N=1 FE_EXITMERGE=1
  $R v2      $A/tree_v2      $k FE_UNROLL_N=1 FE_EXITMERGE=1
  $R a110    $A/tree_a110    $k FE_UNROLL_N=1 FE_EXITMERGE=1
  $R ctl     $A/tree_a110    $k FE_UNROLL_N=1
  $R ctlL    $A/tree_landed  $k FE_UNROLL_N=1
  $R negU2   $A/tree_neg     $k FE_EXITMERGE=1
  $R a110U2  $A/tree_a110    $k FE_EXITMERGE=1
  $R ctlU2   $A/tree_a110    $k
done
for k in binary_search ns_search prime expint; do
  $R v2      $A/tree_v2      $k FE_EXITMERGE=1
  $R a110    $A/tree_a110    $k FE_EXITMERGE=1
done
