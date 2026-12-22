#!/bin/bash
# vcmp_post.sh RUNDIR REF WT OUTDIR RUN TB -- T268 audit: vcmp.sh's three comparisons for ONE run whose vvp run.log is
# already in OUTDIR/RUN/run.log (a vcmp.sh instance that was stopped after starting that vvp; the vvp itself ran to its
# end).  Same comparisons and summary line format as vcmp.sh.
set -u
RD=$(readlink -f "$1"); REF=$(readlink -f "$2"); WT=$(readlink -f "$3"); OD=$(readlink -f "$4"); x=$5; tb=$6
r=${x%_m*}; E=$RD/g/$r/env; X=$OD/$x
EXP=$RD/exp.txt; ME=""; [ -s "$RD/memexp.txt" ] && ME=$RD/memexp.txt
[ -s "$OD/verdict.py" ] || awk 'f && /^PY$/ {exit} f {print} /<<.PY.$/ {f = 1}' "$WT/research/tools/eventgraph/bench_gate.sh" > "$OD/verdict.py"
diff "$X/run.log" "$RD/g/$x/run.log" > "$X/diff.txt"; nd=$(grep -c '^[<>]' "$X/diff.txt")
{ grep -E '^(BENCHRES|MEMPORT|RUNT)' "$X/run.log"; echo "RAMB18 lines: $(grep -c '^RAMB18' "$X/run.log")"; } > "$X/benchres.txt"
bm=$(md5sum < "$X/benchres.txt" | cut -d' ' -f1); rbm=$(sed -n "s/^run $x .*benchres_md5 \([^ ]*\) .*/\1/p" "$REF")
( cd "$X" && python3 "$OD/verdict.py" "$EXP" run.log "$(grep -o 'VERDICT: [A-Z_ ]*' "$E/fid/equiv.txt" 2>/dev/null | head -1)" "$ME" "" 2>&1 | tail -1 > verdict.txt )
vm=$(md5sum < "$X/verdict.txt" | cut -d' ' -f1); rvm=$(sed -n "s/^run $x verdict_md5 \([^ ]*\) .*/\1/p" "$REF")
printf '%s\ttb=%s\tlines vvp %s gen %s\tvvp-vs-gen differing lines %s\tbenchres-vs-farm-ref %s\tverdict-vs-farm-ref %s\tBENCHMEM %s RAMB18 %s\tvvp_user_s %s\t%s\n' "$x" "$tb" \
  "$(wc -l < "$X/run.log")" "$(wc -l < "$RD/g/$x/run.log")" "$nd" "$([ "$bm" = "$rbm" ] && echo same || echo DIFF)" \
  "$([ "$vm" = "$rvm" ] && echo same || echo DIFF)" "$(grep -c '^BENCHMEM' "$X/run.log")" "$(grep -c '^RAMB18' "$X/run.log")" \
  "$(cat "$X/vvp_user_s.txt" 2>/dev/null)" "$(head -1 "$X/verdict.txt" | cut -c1-90)" | tee -a "$OD/summary.tsv"
