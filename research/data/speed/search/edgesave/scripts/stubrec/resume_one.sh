#!/bin/bash
# resume_one.sh CO_DIR TASKDIR OUT_ROOT REF_DIR -- the cache resume (edge38_cache.patch) composed with the walk
# (edge38_scan.patch) on one recorded task, against REF_DIR (the uninterrupted walk, all_tasks.sh scan_f):
#  A: cache+walk killed at k rows, then at k+5, then run to the end (three starts, DYN38_RESUME=1);
#  B: today's search (8acc13adfc) killed at k rows with DYN38_RESUME=1, then resumed to the end by cache+walk;
#  C: the negative control -- the walk alone (no cache patch: 8acc13adfc's resume, the rows kept and re-read) killed at
#     k and resumed; it may differ, and must, somewhere, for this test to be able to see a resume gap.
# k is drawn from [1, N-1] (N = the reference's rows) by the task name. Prints: task k A_same B_same C_same C_same_edge
# (same = edge.txt's row and the set of rows equal the reference's; same_edge = EDGE / FIRST_FAIL equal).
CO=$1; T=$2; OR=$3; REF=$4; n=$(basename $T); S=$(cd "$(dirname "$0")" && pwd)
N=$(wc -l < $REF/$n/sweep/sweep.tsv); [ "$N" -gt 2 ] || { echo "$n - skip skip skip"; exit 0; }
k=$(python3 -c "import hashlib,sys; h=int(hashlib.sha256(sys.argv[1].encode()).hexdigest()[:8],16); print(1 + h % ($N - 1))" "$n")
canon() { cut -f1-12 "$1" | sort; }
R=$(tail -1 $REF/$n/edge.txt); RS=$(canon $REF/$n/sweep/sweep.tsv)
same() { [ "$(tail -1 $1/edge.txt 2>/dev/null)" = "$R" ] && [ "$(canon $1/sweep/sweep_sorted.tsv)" = "$RS" ] && echo yes || echo no; }
sameE() { [ "$(tail -1 $1/edge.txt 2>/dev/null | cut -f8,9)" = "$(cut -f8,9 <<< "$R")" ] && echo yes || echo no; }
O=$OR/A/$n; rm -rf $O; mkdir -p $O
STUB_KILL_AFTER=$k DYN38_RESUME=1 $S/run_one.sh $CO/cachescan $T $O
STUB_KILL_AFTER=$((k + 5)) DYN38_RESUME=1 $S/run_one.sh $CO/cachescan $T $O
DYN38_RESUME=1 $S/run_one.sh $CO/cachescan $T $O
a=$(same $O)
O=$OR/B/$n; rm -rf $O; mkdir -p $O
STUB_KILL_AFTER=$k DYN38_RESUME=1 $S/run_one.sh $CO/base $T $O
DYN38_RESUME=1 $S/run_one.sh $CO/cachescan $T $O
b=$(same $O)
O=$OR/C/$n; rm -rf $O; mkdir -p $O
STUB_KILL_AFTER=$k DYN38_RESUME=1 $S/run_one.sh $CO/scan $T $O
DYN38_RESUME=1 $S/run_one.sh $CO/scan $T $O
c=$(same $O); ce=$(sameE $O)
echo "$n $k $a $b $c $ce"; rm -rf $OR/A/$n $OR/B/$n $OR/C/$n $OR/A/$n.log $OR/B/$n.log $OR/C/$n.log
