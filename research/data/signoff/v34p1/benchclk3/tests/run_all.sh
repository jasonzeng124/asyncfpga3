#!/bin/bash
# run_all.sh TREE -- every benchclk3 test that needs no route (t_latsum, t_fullstack, t_rerun, t_tables) against TREE (a
# checkout root: the patched tree must PASS all; claude/research 0ffb8934490 must FAIL each test's HEAD-FAIL cases).
# The route tests (t_bench_sta.sh, t_build_ps.sh) need rebuilt envs: see their headers.
H=$(cd "$(dirname "$0")" && pwd); export TMPDIR=${TMPDIR:-/tmp}; rc=0
for t in t_latsum t_fullstack t_rerun t_tables; do echo "## $t"; "$H/$t.sh" "$1" || rc=1; done
echo "## run_all rc=$rc"; exit $rc
