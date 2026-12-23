#!/bin/bash
# test_negctl.sh -- negative controls for cmp_kwin.py's route match and per-call vector match (helper boardcmp).
# NEG1: binary_search_s1 (item 75) with one hex digit of its board sdf changed -> must NOT match any kwin route.
# NEG2: one op0 of binary_search_s1's board calls changed -> n_common must drop from 7 to 6.
# NEG3: fir_s1's board calls pointed at binary_search_s1's kwin result -> no common call (ops differ) -> row must not be ok.
# POS : the unmodified inputs reproduce kwin_board.tsv byte for byte.
set -u; S=/tmp/bot/tmp/boardcmp; T=$(mktemp -d /tmp/bot/tmp/boardcmp/negXXXX); fail=0
cp $S/ours_routes.tsv $S/ours_calls.tsv $T/; mkdir -p $T/kt; cp $S/kt/kernel_table.tsv $T/kt/
D=results/2026-12-22-item75-v29-seed1/kernels/binary_search_s1
cp $S/board_routes.tsv $S/board_calls.tsv $T/; BOARDCMP_DIR=$T/ python3 $S/py/cmp_kwin.py && cmp -s $T/kwin_board.tsv $S/kwin_board.tsv && echo "POS ok: reproduces" || { echo "POS FAIL"; fail=1; }
awk -F'\t' -v OFS='\t' -v d=$D '$1==d{$4="46615870"}1' $S/board_routes.tsv > $T/board_routes.tsv; cp $S/board_calls.tsv $T/
BOARDCMP_DIR=$T/ python3 $S/py/cmp_kwin.py; n=$(awk -F'\t' -v d=$D '$2==d' $T/kwin_board.tsv | wc -l)
[ "$n" = 0 ] && echo "NEG1 ok: mutated sdf matches nothing" || { echo "NEG1 FAIL: $n rows"; fail=1; }
cp $S/board_routes.tsv $T/; awk -F'\t' -v OFS='\t' -v d=$D '$1==d && $2=="3"{$3="80000001"}1' $S/board_calls.tsv > $T/board_calls.tsv
BOARDCMP_DIR=$T/ python3 $S/py/cmp_kwin.py; n=$(awk -F'\t' -v d=$D '$2==d{print $15}' $T/kwin_board.tsv)
[ "$n" = 6 ] && echo "NEG2 ok: n_common 7 -> 6" || { echo "NEG2 FAIL: n_common $n"; fail=1; }
F=results/2026-12-22-item75-v29-seed1/kernels/fir_s1
awk -F'\t' -v OFS='\t' -v d=$F '$1==d{$4="46615871"; $5="6f7a4c07"}1' $S/board_routes.tsv > $T/board_routes.tsv; cp $S/board_calls.tsv $T/
BOARDCMP_DIR=$T/ python3 $S/py/cmp_kwin.py 2>/dev/null; rc=$?; n=$(awk -F'\t' -v d=$F '$2==d{print $15}' $T/kwin_board.tsv)
[ "$rc" = 0 ] && [ "$n" = 0 ] && echo "NEG3 ok: wrong route's calls give no comparison (rc $rc, n_common '${n}')" || { echo "NEG3 FAIL: n_common $n"; fail=1; }
rm -rf $T; exit $fail
