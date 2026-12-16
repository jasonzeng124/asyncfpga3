#!/usr/bin/env bash
# cov_vecs.sh -- puts the 8 xblock_cov kernels in the suite's places, as research/data/tree/vecs.sh did for tree_cov:
#   * their C, copied byte for byte from Dynamatic's integration tests into research/data/suite/dynsrc/K/ (not edited);
#   * their vectors: this folder's vec/K.hex (made by tools/vecs.sh; the domain notes are there) copied to
#     research/data/suite/vec/K.hex. Every array is small (a[4], A[30], a[100]), so the gate gets every call.
# Then the UB check (ORACLE_UBCHECK=1) of every file at 1 and 2 runs per call (the bench's GATE_NRUNS). Expected values
# never come from here: oracle_mem.sh compiles the C at run time.
set -uo pipefail
cd "$(dirname "$0")/../../../.."
DYN=${DYN:-dynamatic/integration-test}
X=research/data/memorder/xblock; V=research/data/suite/vec
for k in insertion_sort test_memory_3 test_memory_7 test_memory_8 test_memory_11 test_memory_13 nested_conditionals_1 wrap_if; do
  d=$(find -L "$DYN" -type d -name "$k" | head -1); mkdir -p research/data/suite/dynsrc/$k
  cp "$d/$k.c" research/data/suite/dynsrc/$k/; [ -f "$d/$k.h" ] && cp "$d/$k.h" research/data/suite/dynsrc/$k/
  cp $X/vec/$k.hex $V/$k.hex
  for r in 1 2; do
    u=$(ORACLE_UBCHECK=1 ORACLE_RUNS=$r research/tools/suite/oracle_mem.sh $k $V/$k.hex 2>&1 >/dev/null | tail -1 | cut -c1-200)
    e=$(ORACLE_RUNS=$r ORACLE_MEMOUT=/tmp/xbcov_memexp_${k}_$r.txt research/tools/suite/oracle_mem.sh $k $V/$k.hex 2>/dev/null | tr '\n' ' ' | cut -c1-80)
    echo "$k runs=$r calls=$(grep -c '^// call' $V/$k.hex) out0: $e ubcheck: ${u:-clean} memout_lines=$(wc -l < /tmp/xbcov_memexp_${k}_$r.txt)"
    rm -f /tmp/xbcov_memexp_${k}_$r.txt
  done
done
