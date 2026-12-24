#!/bin/bash
# test_collect_ours_area.sh [COLLECT_OURS_AREA.py] -- audit T274 C1-11 for our area column: one row per routes line, from
# the task whose result table_kw.py uses (a declared rerun REQ:ROWS with a result.txt, else the plain request's task);
# two plain requests holding one line stop it (rc 1, identical or differing area.tsv), with nothing on stdout.
# A throwaway git repo under $TMPDIR stands in for origin/claude/cluster (collect_ours_area.py reads results with
# `git show origin/claude/cluster:...` in its working directory).
#   kq  (plain)  tasks 1-3 = lines 1-3, area k_lut 101 / 102 / 103
#   kqr (rerun ROWS 2,3): task 1 -> line 2 (result, k_lut 202); task 2 -> line 3 (area.tsv but NO result.txt)
#   kqs (rerun ROWS 2): task 1 -> line 2 (result, k_lut 302), declared after kqr
#   kqc (plain) task 1 = kq's task 1, identical; kqd (plain) task 1, k_lut 901
# POS kq kqr:2,3        -> 3 rows: line 1 kq (101), line 2 kqr (202), line 3 kq (103: the rerun task has no result)
# POS kq kqr:2,3 kqs:2  -> line 2 from kqs (302): the later declaration wins (table_kw.py --rerun's rule)
# NEG kq kqc / kq kqd   -> rc 1, "identical" / "differing", nothing on stdout
set -uo pipefail
CA=$(readlink -f "${1:-$(cd "$(dirname "$0")" && pwd)/collect_ours_area.py}")
T=$(mktemp -d "${TMPDIR:-/tmp}/test_coa.XXXXXX"); trap 'rm -rf "$T"' EXIT
cd "$T" || exit 1
git init -q . || exit 1
AH="lut	ff	carry4	dsp	ramb18	slices	dline_lut	k_lut	k_ff	k_carry4	k_dsp	k_ramb18	k_slices	k_dline_lut	unattr"
task() {  # task REQ N K_LUT [noresult]
  mkdir -p "results/$1/$2"; printf '%s\n%s\t1\t1\t0\t0\t1\t0\t%s\t1\t1\t0\t0\t1\t0\t0\n' "$AH" "$3" "$3" > "results/$1/$2/area.tsv"
  [ -n "${4:-}" ] || echo "status=OK kernel=x" > "results/$1/$2/result.txt"; }
task kq 1 101; task kq 2 102; task kq 3 103
task kqr 1 202; task kqr 2 203 noresult
task kqs 1 302
mkdir -p results/kqc; cp -r results/kq/1 results/kqc/1; task kqd 1 901
for q in kq kqr kqs kqc kqd; do echo "state     done" > "results/$q/status.txt"; done
git add -A && git -c user.name=t -c user.email=t@t commit -qm fixture && git update-ref refs/remotes/origin/claude/cluster HEAD || exit 1
printf '# n\tset\tkernel\tseed\tform\n1\th\tka\t1\tx2\n2\th\tkb\t1\tx2\n3\th\tkc\t1\tx2\n' > routes.tsv
bad=0
chk() { if eval "$2"; then echo "ok   $1"; else echo "FAIL $1"; bad=1; fi; }
kl() { awk -F'\t' -v n="$2" 'NR == 1 {for (i = 1; i <= NF; i++) h[$i] = i} NR > 1 && $3 == n {print $1 ":" $h["k_lut"]}' "$1" | tr '\n' ' ' | sed 's/ $//'; }
python3 "$CA" routes.tsv kq kqr:2,3 > a.tsv 2> a.err; rc=$?
chk "POS one row per line: rc $rc, $(($(wc -l < a.tsv) - 1)) rows; line 1 $(kl a.tsv 1), line 2 $(kl a.tsv 2), line 3 $(kl a.tsv 3)" \
    '[ $rc = 0 ] && [ "$(wc -l < a.tsv)" = 4 ] && [ "$(kl a.tsv 1)" = kq:101 ] && [ "$(kl a.tsv 2)" = kqr:202 ] && [ "$(kl a.tsv 3)" = kq:103 ]'
python3 "$CA" routes.tsv kq kqr:2,3 kqs:2 > b.tsv 2> b.err; rc=$?
chk "POS the later declared rerun wins line 2: rc $rc, $(kl b.tsv 2)" '[ $rc = 0 ] && [ "$(kl b.tsv 2)" = kqs:302 ] && [ "$(wc -l < b.tsv)" = 4 ]'
python3 "$CA" routes.tsv kq kqc > c.tsv 2> c.err; rc=$?
chk "NEG two plain requests, identical line 1: rc $rc, $(wc -l < c.tsv) lines out ($(tail -n 1 c.err | cut -c1-90))" '[ $rc = 1 ] && [ ! -s c.tsv ] && grep -q identical c.err'
python3 "$CA" routes.tsv kq kqd > d.tsv 2> d.err; rc=$?
chk "NEG two plain requests, differing line 1: rc $rc, $(wc -l < d.tsv) lines out ($(tail -n 1 d.err | cut -c1-90))" '[ $rc = 1 ] && [ ! -s d.tsv ] && grep -q differing d.err'
exit $bad
