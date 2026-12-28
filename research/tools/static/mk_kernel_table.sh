#!/bin/bash
# mk_kernel_table.sh [OUTDIR] -- THE re-based static, kernel-only table (research/PROGRAM.md section 5 item 3; the rules
# are 4.1 / 4.2, stated in research/tools/static/kernel_table.py's docstring and the table's header) from whatever results
# are on origin/claude/cluster when it runs. Fetches origin claude/cluster first. Writes OUTDIR (default
# research/data/static/kernel_table):
# Dynamatic's periods: research/data/static/dyn_cols_{a21,v32,cmp}.tsv (collect_cols.py; cmp once dynsta_cmp is collected).
#   ours_kw_ship.tsv / ours_x8.tsv / ours_cmp.tsv / ours_cpl.tsv   table_kw.py on each kwin request that has results (kwin_ship with the
#                                                  kwin_ship_r30 reruns; kwin_ship_x8; kwin_ship_cmp, once filed)
#   ours_area.tsv                                  collect_ours_area.py (our area, where a kwin task wrote area.tsv)
#   dyn_route_info.tsv                             collect_dyn_routes.py on the a21 / v32 / cmp Dynamatic re-time requests
#                                                  (cycles from each route's own est.txt, area.tsv)
#   rejudge.tsv                                    collect_rejudge.py on the static re-judge requests (rj_ship_a, its rerun rj_ship_ar (replaces a row of a), rj_ship_x8,
#                                                  research/data/reaudit/routes_rj_*.tsv): each shipped route's verdict under
#                                                  the landed rule; kernel_table.py counts only rows carrying THIS checkout's
#                                                  rule code (research/tools/static/rule_code.sh), so a rule change makes
#                                                  every kernel "not re-judged" until the wave is run again
#   kernel_table.md / kernel_table.tsv             the table, its geomeans, coverage, metrics, every gap
#   inputs.txt                                     what each input request's status was at the time (state lines)
# Routes of a request whose results are not all in are "waiting REQ" in the table, never silently absent.
# FLOW v34 (helper table3, 2026-12-23): once any request filed with research/data/v34/v34_build.sh (research/cluster/
# requests/*.sh naming it) has results on origin/claude/cluster, ours comes ONLY from those results: they are archived
# (result.txt, task.txt) into OUTDIR/v34_results/<request>, research/data/v34/collect_v34.py turns them into
# OUTDIR/v34_routes.tsv (later requests, in the order their files were added to git, replace earlier ones' rows only where the
# earlier task left no result.txt (resume parts) or the later request is a declared rerun (V34_RERUN=1 in its file); any
# other duplicate stops the table: audit T274 C1-11), and kernel_table.py gets --v34 instead of the kwin / re-judge inputs, which are not read (research/data/signoff/
# v34/README.md: kwin rows from before and after the landing are never mixed).  A route counts as signed off only under
# THIS checkout's rule code.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd); cd "$R" || exit 1
O=${1:-$R/research/data/static/kernel_table}; mkdir -p "$O"
K=$R/research/data/kwin; S=$R/research/data/static; TS=$R/research/tools/static
git fetch -q origin claude/cluster || echo "WARNING: git fetch origin claude/cluster failed: reading the local origin/claude/cluster" >&2
CL=$(git rev-parse --short=10 origin/claude/cluster)
has() { git cat-file -e "origin/claude/cluster:results/$1/status.txt" 2>/dev/null; }
{ echo "# inputs to kernel_table.md, $(date -u +%FT%TZ), origin/claude/cluster $CL, research $(git rev-parse --short=10 HEAD)"
  echo "rule code (research/tools/static/rule_code.sh): $("$TS/rule_code.sh" "$R")"
  for q in kwin_ship kwin_ship_r30 kwin_ship_x8 kwin_ship_x8r kwin_ship_cmp kwin_ship_cpl kwin_hr dynsta_a21a dynsta_a21b dynsta_v32 dynsta_cmp rj_ship_a rj_ship_x8; do
    if has "$q"; then echo "$q	$(git show "origin/claude/cluster:results/$q/status.txt" | awk '$1 == "state" {$1 = ""; print substr($0, 2)}')"
    else echo "$q	no results on origin/claude/cluster"; fi
  done
  # the model error named beside the headline and in every summary line (audit T274 C1-14; kernel_table.py --model-error)
  ME=research/data/boardcmp/model_error.tsv
  if [ -s "$ME" ]; then echo "model error: $ME md5 $(md5sum < "$ME" | cut -c1-12) (git $(git log -1 --format=%h -- "$ME"))"
  else echo "model error: $ME absent: every label says NOT AVAILABLE"; fi; } > "$O/inputs.txt"
# kwin_ship_r30's rows are kwin_ship's routes listed in its request file (kw_body.sh's ROWS)
R30=$(cat "$R"/research/cluster/requests/kwin_ship_r30.sh "$K"/requests*/kwin_ship_r30.sh 2>/dev/null | sed -n 's/.*\bROWS="\([0-9,]*\)".*/\1/p' | head -1)
V34Q=(); V34R=()
for f in $(cd "$R" && git log --no-renames --diff-filter=A --format= --name-only --reverse -- research/cluster/requests/ 2>/dev/null); do
  [ -f "$R/$f" ] && grep -q '^exec bash research/data/v34/v34_build.sh' "$R/$f" || continue
  q=$(basename "$f" .sh); has "$q" && V34Q+=("$q")
  # a declared rerun (its request file sets V34_RERUN=1: mk_requests_v34.py --declare-rerun) replaces earlier rows of its
  # lines (collect_v34.py --rerun; audit T274 C1-11); a resume part needs no declaration (the task it resumes left no
  # result.txt); any other duplicate stops collect_v34.py (exit 1) and so this script
  has "$q" && grep -q '^V34_RERUN=1' "$R/$f" && V34R+=(--rerun "$q")
done
if [ ${#V34Q[@]} -gt 0 ]; then
  [ -f "$R/research/data/v34/collect_v34.py" ] || { echo "mk_kernel_table.sh: v34 results (${V34Q[*]}) but no research/data/v34/collect_v34.py" >&2; exit 1; }
  rm -rf "$O/v34_results"; mkdir -p "$O/v34_results"; VD=()
  for q in "${V34Q[@]}"; do
    # only the files that exist: a request whose every task died without result.txt / task.txt (v34rr1_x8, 12-24: one
    # silent FAILED) made the glob pathspec match nothing and git archive fail; its tasks then read as having no result
    # (+ kwin_<corner>.tsv and bfall_<corner>.log: research/tools/static/benchfall.py table, weekly review 1b)
    VF=$(git ls-tree -r --name-only origin/claude/cluster "results/$q/" | grep -E "^results/$q/[^/]+/((result|task)\.txt|kwin_(smax|meas)\.tsv|bfall_(smax|meas)\.log)$")
    mkdir -p "$O/v34_results/results/$q"
    if [ -n "$VF" ]; then
      # shellcheck disable=SC2086
      git archive origin/claude/cluster -- $VF | tar x -C "$O/v34_results" \
        || { echo "mk_kernel_table.sh: git archive of results/$q failed" >&2; exit 1; }
    fi
    VD+=("$O/v34_results/results/$q")
    echo "$q	$(git show "origin/claude/cluster:results/$q/status.txt" | awk '$1 == "state" {$1 = ""; print substr($0, 2)}') (v34)" >> "$O/inputs.txt"
  done
  RJC=$("$TS/rule_code.sh" "$R" | sed -n 's/^rule_code=\([0-9a-f]*\).*/\1/p')
  # our area per route: collect_v34.py --area (v34_build.sh step d's area= token) when this collect_v34.py has it
  VA=(); grep -q -- '--area' "$R/research/data/v34/collect_v34.py" && VA=(--area "$O/ours_area.tsv")
  : > "$O/ours_area.tsv"
  python3 "$R/research/data/v34/collect_v34.py" --code "${RJC:-none}" --routes "$O/v34_routes.tsv" --picks "$O/v34_picks.tsv" "${VA[@]}" "${V34R[@]}" "${VD[@]}" \
    || { echo "mk_kernel_table.sh: collect_v34.py failed" >&2; exit 1; }
  OURS=(--v34 "$O/v34_routes.tsv"); PLAN=(); RJ=(--rejudge-code "${RJC:-none}")
  # the bench's request fall out (weekly review 1b): every task that ran the ideal bench (v34_build.sh step c', its
  # bfall_<corner>.log); a task without one gives a no-ideal-run row, which kernel_table.py does not read
  python3 "$TS/benchfall.py" table "$O"/v34_results/results/*/*/ > "$O/benchfall.tsv" 2> "$O/benchfall.err" || true
  grep -qP '\tok\t' "$O/benchfall.tsv" && OURS+=(--benchfall "$O/benchfall.tsv")
else
  OURS=(); PLAN=()
  # kwin_hr (filed 12-23 12:28Z after the gsplit half-period read fix ed1103290f): SLOW_MAX re-measures of routes whose
  # earlier result carried that harness artifact. Task i -> the routes file's line ("-": not in that file). Task 2 is the
  # NEG control (GSPLIT_NEG=nohalf) and never enters the table. Given after the other reruns, so it replaces them.
  declare -A HR=([kw]="-,-,41,148,149,-" [x8]="12,-,-,-,-,-" [cpl]="-,-,-,-,-,5")
  if has kwin_ship; then
    RR=(); [ -n "$R30" ] && has kwin_ship_r30 && RR=(--rerun "kwin_ship_r30:$R30")
    has kwin_hr && RR+=(--rerun "kwin_hr:${HR[kw]}")
    python3 "$K/table_kw.py" "$K/routes_kw.tsv" kwin_ship "${RR[@]}" --out-tsv "$O/ours_kw_ship.tsv" --md "$O/ours_kw_ship.md" > /dev/null
    OURS+=(--ours "kwin_ship=$O/ours_kw_ship.tsv")
    if [ -n "$R30" ]; then
      awk -F'\t' -v L="$R30" 'BEGIN {n = split(L, x, ","); for (i = 1; i <= n; i++) w[x[i]] = 1} /^#/ || ($1 in w)' "$K/routes_kw.tsv" > "$O/routes_r30.tsv"
      PLAN+=(--planned "kwin_ship_r30=$O/routes_r30.tsv")
    fi
  fi
  for q in x8 cmp cpl; do
    # a rerun of request kwin_ship_Q (kwin_ship_Qr, e.g. kwin_ship_x8r): its ROWS are routes_Q.tsv lines; its result replaces
    # the first request's for that route (as kwin_ship_r30 for kwin_ship)
    QR=$(cat "$R"/research/cluster/requests/kwin_ship_${q}r.sh "$K"/requests*/kwin_ship_${q}r.sh 2>/dev/null | sed -n 's/.*\bROWS="\([0-9,]*\)".*/\1/p' | head -1)
    RR=(); [ -n "$QR" ] && has "kwin_ship_${q}r" && RR=(--rerun "kwin_ship_${q}r:$QR")
    [ -n "${HR[$q]:-}" ] && has kwin_hr && RR+=(--rerun "kwin_hr:${HR[$q]}")
    if has "kwin_ship_$q"; then
      python3 "$K/table_kw.py" "$K/routes_$q.tsv" "kwin_ship_$q" "${RR[@]}" --out-tsv "$O/ours_$q.tsv" --md "$O/ours_$q.md" > /dev/null
      OURS+=(--ours "kwin_ship_$q=$O/ours_$q.tsv")
    fi
    [ -s "$K/routes_$q.tsv" ] && PLAN+=(--planned "kwin_ship_$q=$K/routes_$q.tsv")
  done
  # our area: area.tsv of kwin tasks run with kw_body.sh's area.py line (none before kwin_ship_cmp)
  { AR=(); has kwin_ship && AR=(kwin_ship); [ -n "$R30" ] && has kwin_ship_r30 && AR+=("kwin_ship_r30:$R30")
    has kwin_hr && AR+=("kwin_hr:${HR[kw]}")
    # collect_ours_area.py keeps one row per route (the declared rerun's, as table_kw.py) and exits 1 on an undeclared
    # duplicate (audit T274 C1-11): stop here then, never build the table on a partial area file
    if [ ${#AR[@]} -gt 0 ]; then python3 "$TS/collect_ours_area.py" "$K/routes_kw.tsv" "${AR[@]}" || exit 1; fi
    for q in x8 cmp cpl; do
      QR=$(cat "$R"/research/cluster/requests/kwin_ship_${q}r.sh "$K"/requests*/kwin_ship_${q}r.sh 2>/dev/null | sed -n 's/.*\bROWS="\([0-9,]*\)".*/\1/p' | head -1)
      AQ=("kwin_ship_$q"); [ -n "$QR" ] && has "kwin_ship_${q}r" && AQ+=("kwin_ship_${q}r:$QR")
      [ -n "${HR[$q]:-}" ] && has kwin_hr && AQ+=("kwin_hr:${HR[$q]}")
      if has "kwin_ship_$q"; then python3 "$TS/collect_ours_area.py" "$K/routes_$q.tsv" "${AQ[@]}" | tail -n +2 || exit 1; fi; done
  } > "$O/ours_area.tsv"
  # the static re-judge of our shipped routes (rj_task.sh): CLEAN needs every seed of the pick CLEAN under THIS rule code
  RJC=$("$TS/rule_code.sh" "$R" | sed -n 's/^rule_code=\([0-9a-f]*\).*/\1/p')
  RQ=(); for q in a ar x8; do has "rj_ship_$q" && RQ+=("rj_ship_$q=$R/research/data/reaudit/routes_rj_$q.tsv"); done
  RJ=(--rejudge-code "${RJC:-none}")
  if [ ${#RQ[@]} -gt 0 ]; then python3 "$TS/collect_rejudge.py" "${RQ[@]}" > "$O/rejudge.tsv" && RJ+=(--rejudge "$O/rejudge.tsv"); fi
  # the stated rerun rule (audit T274 C1-11): rj_ship_ar re-ran rj_ship_a's NO-CHECK routes; its rows replace them. Any
  # other route judged twice stops kernel_table.py (exit 1)
  has rj_ship_ar && RJ+=(--rejudge-rerun rj_ship_ar)
fi
DQ=(dynsta_a21a dynsta_a21b dynsta_v32); has dynsta_cmp && DQ+=(dynsta_cmp)
python3 "$TS/collect_dyn_routes.py" "${DQ[@]}" > "$O/dyn_route_info.tsv"
DC=(); for f in "$S"/dyn_cols_a21.tsv "$S"/dyn_cols_v32.tsv "$S"/dyn_cols_cmp.tsv; do [ -s "$f" ] && DC+=(--dyn-cols "$f"); done
DB=(); for d in "$R"/research/data/dynbuf*/; do [ -s "$d/routes.tsv" ] && [ -s "$d/arms.tsv" ] && DB+=(--dynbuf "$d"); done
# Dynamatic per PROGRAM 4.2 (pick.py table mode: seed-1 pick, held-out seeds 2-5): the headline figure once the table exists
D42=$R/research/data/dynbuf/table_all.tsv
[ -s "$D42" ] && { DB+=(--dyn-best "$D42"); echo "dyn-best	research/data/dynbuf/table_all.tsv md5 $(md5sum < "$D42" | cut -c1-12)" >> "$O/inputs.txt"
  for c in cols_p2 cols_p2_pb; do [ -s "$R/research/data/dynbuf/$c.tsv" ] && DB+=(--dyn-best-cols "$R/research/data/dynbuf/$c.tsv"); done
  # the 4.2 picks' held-out routes re-routed with npnr's hold repair (dynbuf_hold3*, collect_hold.py): one summary line
  # and the dynbest_rep_* columns (kernel_table.py --dyn-best-repaired); the headline stays the a21 setup figure
  # every hold wave's table (cols_hold3.tsv = hold3a / b / c; cols_hold3d.tsv = the picks held out after hold3 was drafted)
  for H3 in "$R"/research/data/dynhold/cols_hold3*.tsv; do
    [ -s "$H3" ] && DB+=(--dyn-best-repaired "$H3") && echo "dyn-best-repaired	${H3#"$R"/} md5 $(md5sum < "$H3" | cut -c1-12)" >> "$O/inputs.txt"
  done; }
# BENCHFALL_TSV (optional): a benchfall.py table of routes measured outside the flow (helper benchfall's local sample)
[ -n "${BENCHFALL_TSV:-}" ] && [ -s "$BENCHFALL_TSV" ] && OURS+=(--benchfall "$BENCHFALL_TSV") && echo "benchfall	$BENCHFALL_TSV md5 $(md5sum < "$BENCHFALL_TSV" | cut -c1-12)" >> "$O/inputs.txt"
python3 "$TS/kernel_table.py" "${OURS[@]}" "${PLAN[@]}" "${DC[@]}" "${RJ[@]}" \
  --dyn-info "$O/dyn_route_info.tsv" --ours-area "$O/ours_area.tsv" "${DB[@]}" --rolled "$R/research/data/headline38/dyn.tsv" \
  --extra-refusal "modul64=Dynamatic refuses it (its i128 constant); bdc builds it (research/data/validation/table)" \
  --title "THE RE-BASED STATIC, KERNEL-ONLY TABLE (DRAFT, $(date -u +%FT%TZ), origin/claude/cluster $CL)" \
  --md "$O/kernel_table.md" --tsv "$O/kernel_table.tsv" || { echo "mk_kernel_table.sh: kernel_table.py exited nonzero: no table" >&2; exit 1; }
sed 's/^/# /' "$O/inputs.txt" >> "$O/kernel_table.md"
