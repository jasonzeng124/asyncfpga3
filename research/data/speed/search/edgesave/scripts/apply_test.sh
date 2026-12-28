#!/bin/bash
# apply_test.sh REPO KEEP -- the patches against 8acc13adfc's files (git show), the way the request bodies apply
# edge38_cache.patch (git apply in the worktree, then sha256sum -c): scan alone, stop alone, cache+scan in both orders,
# cache+scan+stop; and bench_gate_stop.patch against HEAD's bench_gate.sh + edge_task.sh.
set -u
R=$1; K=$2; T=$(mktemp -d); C=$R/research/tools/dyn38c/edge38_cache.patch
mk() { rm -rf $T/$1; mkdir -p $T/$1/research/tools/dyn38 $T/$1/research/tools/eventgraph $T/$1/research/tools/ouredge
  git -C $R show HEAD:research/tools/ouredge/edge_task.sh > $T/$1/research/tools/ouredge/edge_task.sh
  for f in edge38.sh sweep38.sh; do git -C $R show 8acc13adfc:research/tools/dyn38/$f > $T/$1/research/tools/dyn38/$f; done
  git -C $R show HEAD:research/tools/eventgraph/bench_gate.sh > $T/$1/research/tools/eventgraph/bench_gate.sh; }
run() { local n=$1 sha=$2; shift 2; mk $n; ( cd $T/$n && for p in "$@"; do git apply "$p" || exit 1; done && sha256sum -c --quiet $sha ) && echo "$n: applies, sha256 OK" || echo "$n: FAILED"; }
run scan $K/edge38_scan.sha256 $K/edge38_scan.patch
run stop $K/sweep38_stop.sha256 $K/sweep38_stop.patch
run cache_then_scan $K/edge38_cache_scan.sha256 $C $K/edge38_scan.patch
run scan_then_cache $K/edge38_cache_scan.sha256 $K/edge38_scan.patch $C
run cache_scan_stop $K/edge38_cache_scan.sha256 $C $K/edge38_scan.patch $K/sweep38_stop.patch
mk cs2; ( cd $T/cs2 && git apply $C $K/edge38_scan.patch $K/sweep38_stop.patch && sha256sum -c --quiet $K/sweep38_stop.sha256 ) && echo "cache_scan_stop: sweep38.sh sha256 OK"
run bench_gate $K/bench_gate_stop.sha256 $K/bench_gate_stop.patch
mk ctl; ( cd $T/ctl && git apply $K/edge38_scan.patch && sha256sum -c --quiet $R/research/tools/dyn38c/edge38_cache.sha256 ) > /dev/null 2>&1 && echo "control: scan-only checked against the cache sha256 PASSES (bad)" || echo "control: scan-only checked against the cache patch's sha256 fails (as it must)"
rm -rf $T
