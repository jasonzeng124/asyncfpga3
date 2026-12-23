#!/bin/bash
# preludecheck.sh TREE ROUTES_DIR OUT -- the set-v fixture preludes of the unfinished re-time / re-judge requests, run for
# every distinct set-v (kernel, form) of their route tables, on a scratch copy of TREE's inputs (TREE is never written):
#   kw  = the prelude of research/cluster/requests/kwin_ship_cpl.sh (kw_body.sh's, the same text in kwin_hr / kwin_ship_x8r);
#   rj  = research/tools/static/rj_task.sh's fixtures() (rj_ship_a / rj_ship_x8 / rj_ship_ar).
# One line per (prelude, kernel, form): md5 of every file under build/frontend/K and of the vector file it copies.
# Route tables (ROUTES_DIR = a checkout with them): research/data/kwin/routes_{kw,cpl,x8}.tsv, research/data/reaudit/routes_rj_{a,ar,x8}.tsv.
T=$(readlink -f "$1"); RD=$(readlink -f "$2"); O=$3; S=$(mktemp -d "${TMPDIR:-/tmp}/prel.XXXXXX"); trap 'rm -rf "$S"' EXIT
# the kw prelude: from its 'if [ "$ST" = v ]; then' to the second column-0 'fi' (the vec block's fi is the first)
KW=$(awk '/^if \[ "\$ST" = v \]; then$/ {p = 1} p {print} p && /^fi$/ {if (++n == 2) exit}' "$T/research/cluster/requests/kwin_ship_cpl.sh")
RJ=$(sed -n '/^fixtures() {/,/^}$/p' "$T/research/tools/static/rj_task.sh")
[ -n "$KW" ] && [ -n "$RJ" ] && bash -n <(echo "$KW") && bash -n <(echo "$RJ") || { echo "STOP: prelude text not found / not whole"; exit 1; }
for f in "$RD"/research/data/kwin/routes_{kw,cpl,x8}.tsv "$RD"/research/data/reaudit/routes_rj_{a,ar,x8}.tsv; do
  grep -v '^#' "$f" | awk -F'\t' '$2 == "v" {print $3, $5}'; done | sort -u > "$S/pairs"
mk() { rm -rf "$S/b"; mkdir -p "$S/b/research/data/suite" "$S/b/cloud"; ln -s "$T/cloud/fixtures" "$S/b/cloud/fixtures"
  ln -s "$T/kernels" "$S/b/kernels"; ln -s "$T/research/data/validation" "$S/b/research/data/validation"
  cp -r "$T/research/data/suite/vec" "$S/b/research/data/suite/vec"; }
sum() { ( cd "$S/b" && find build/frontend -type f | sort | xargs md5sum | awk '{printf "%s:%s ", $2, substr($1,1,8)}'
          echo "vec:$( [ -f research/data/suite/vec/$1.hex ] && md5sum < research/data/suite/vec/$1.hex | cut -c1-8 || echo -)" ); }
while read -r K F; do
  mk; rm -f "$S/result.txt"; ( cd "$S/b" && ST=v OUT=$S SPEC=x; eval "$KW" ) > /dev/null 2>&1
  echo "kw $K $F $( [ -f "$S/result.txt" ] && echo "REFUSED($(tr ' ' _ < "$S/result.txt"))" || echo ok) $(sum $K)"
  mk; ( cd "$S/b" && ST=v; eval "$RJ"; fixtures "$S/b" ) > /dev/null 2>&1; echo "rj $K $F rc=$? $(sum $K)"
done < "$S/pairs" > "$O"
echo "$(wc -l < "$S/pairs") pairs, $(wc -l < "$O") lines -> $O"
