#!/usr/bin/env bash
# mk_specs.sh TABLEDIR WORKDIR -- item 80's specs from scratch (helper board80), from the repo root of a checkout with
# item 80's tools.  TABLEDIR: research/tools/static/mk_kernel_table.sh's OUTDIR made at a tree whose rule code is the
# routes' (v34.1c: f21ecea3e632, e.g. a worktree at 522afa5ac30).  Steps:
#   1. the farm tasks of every reported row (git archive of origin/claude/cluster results/REQ/TASK, + each v34c request's
#      status.txt and its resume parts' REQ_rN/status.txt) into WORKDIR/farm;
#   2. research/tools/suite/mk_v34_specs.py (one spec per reported CLEAN row: src/K_sS.spec + _start.vh + _trims.txt,
#      ROUTES.tsv, LEFT_OUT.tsv), then research/tools/suite/v34_emit_check.sh (each spec's MLIR at BUILD, emitted by BUILD's
#      bdc, must be what the farm task emitted) and mk_v34_specs.py again with --emits (a mismatch refuses the row);
#   3. research/tools/suite/pin_spec.py --write (BUILD / PIN), then the npnr field dropped from PIN (the desk's nextpnr
#      is its own build of m13: board_rebuild.sh refuses a pinned spec on any other binary before building; the ship
#      request checks the farm's m13 sha itself);
#   4. mk_ship_lists.py: ship_v34c_list.txt / ship_v34cx8_list.txt.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../../../.." && pwd); cd "$R" || exit 1
TD=$(readlink -f "${1:?usage: mk_specs.sh TABLEDIR WORKDIR}"); W=$(readlink -f "${2:?usage: mk_specs.sh TABLEDIR WORKDIR}")
D=research/data/suite/board/v34c; mkdir -p "$W/farm"
python3 - "$TD" > "$W/tasks.txt" <<'PY'
import csv, sys
d = sys.argv[1]
p = {r["kernel"]: r for r in csv.DictReader(open(d + "/v34_picks.tsv"), delimiter="\t")}
for r in csv.DictReader(open(d + "/v34_routes.tsv"), delimiter="\t"):
    q = p.get(r["kernel"])
    if q and r["form"] == q["pick"] and r["seed"] in (("1", "2", "3", "4") if "," not in q["forms"] else ("2", "3", "4", "5")):
        print("results/%s/%s" % (r["src"], r["task"]))
PY
# shellcheck disable=SC2046
git archive origin/claude/cluster -- $(sort -u "$W/tasks.txt") | tar -x -C "$W/farm" || exit 1
for q in $(sed 's#results/\([^/]*\)/.*#\1#' "$W/tasks.txt" | sort -u); do
  for r in $(git ls-tree --name-only origin/claude/cluster results/ | sed 's#results/##' | grep -E "^${q}(_r[0-9]+)?$"); do
    mkdir -p "$W/farm/results/$r"; git show "origin/claude/cluster:results/$r/status.txt" > "$W/farm/results/$r/status.txt" 2>/dev/null
  done
done
rm -rf "$D/src"
python3 research/tools/suite/mk_v34_specs.py --table "$TD" --results "$W/farm" --out "$D/src" || exit 1
research/tools/suite/v34_emit_check.sh "$D/ROUTES.tsv" "$W/emits.tsv" "$W/emit" || exit 1
rm -rf "$D/src"
python3 research/tools/suite/mk_v34_specs.py --table "$TD" --results "$W/farm" --out "$D/src" --emits "$W/emits.tsv" || exit 1
python3 research/tools/suite/pin_spec.py --write "$D"/src/*.spec > "$W/pin.log" 2>&1 || { echo "mk_specs.sh: pin_spec.py failed (see $W/pin.log)"; exit 1; }
sed -i -E '/^PIN=/ s/ npnr:[0-9a-f]+//' "$D"/src/*.spec
python3 "$D/mk_ship_lists.py" "$D/ROUTES.tsv" "$W/farm" "$D"
echo "mk_specs.sh: $(ls "$D"/src/*.spec | wc -l) specs pinned ($(grep -h '^BUILD=' "$D"/src/*.spec | sort | uniq -c | awk '{printf "%s x%s ", substr($2, 7, 10), $1}')); $(grep -vc '^#' "$D/LEFT_OUT.tsv") rows left out"
