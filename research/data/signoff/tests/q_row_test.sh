#!/usr/bin/env bash
# q_row_test.sh TREE -- auto_size.sh rule(): a route build() kept with a C-element return below 0 (ceret_neg_I.txt)
# must get the gating row Q in the merged negative_sized.tsv. The test runs rule()'s own lines (cut from TREE's
# auto_size.sh between "local cq=" and the printf's ">> ...negative_sized.tsv") on a stub; HEAD has no such lines: FAIL.
set -uo pipefail
TREE=$1; D=$(mktemp -d "${TMPDIR:-/tmp}/qrow.XXXX"); O=$D/o; CA=$D/ca; mkdir -p "$O" "$CA/rule"
printf 'rule\tmargin\tkey\tfix\tcorner\n' > "$CA/rule/negative_sized.tsv"
echo "CERET_GATE NEG n_ce=78 worst_raw=-70 worst_guarded=-1258 n_neg_guarded=3 cell=bridge_i.udut.x loop=900 return=830" > "$O/ceret_neg_3.txt"
snip=$(sed -n '/local cq=\$O\/ceret_neg_/,/>> "\$CA\/rule\/negative_sized.tsv"/p' "$TREE/research/tools/auto/auto_size.sh")
if [ -z "$snip" ]; then echo "FAIL q_row: auto_size.sh has no Q-row lines"; rm -rf "$D"; exit 1; fi
f() { local i=$1; eval "$snip"; }
f 3t1    # route 3 re-timed by a trim step (I tK): the gate's file is route 3's
if grep -qP '^Q\t-1258\tQ C-element return below 0 guarded: CERET_GATE NEG' "$CA/rule/negative_sized.tsv"; then
  echo "PASS q_row: $(tail -1 "$CA/rule/negative_sized.tsv" | cut -c1-120)"; r=0
else echo "FAIL q_row: $(cat "$CA/rule/negative_sized.tsv" | tail -n +2)"; r=1; fi
rm -rf "$D"; exit $r
