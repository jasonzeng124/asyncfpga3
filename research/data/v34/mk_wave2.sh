#!/bin/bash
# mk_wave2.sh [NAME] -- wave 2 of flow v34's refresh (research/data/v34/README.md sec. 4): the picked forms' seeds 2-5, from
# the wave-1 results on origin/claude/cluster.  Fetches, archives every filed v34 request's result.txt / task.txt (requests
# whose body execs research/data/v34/v34_build.sh (not an A/B arm that runs it on a private tree), in the order they were added to git; V34_RERUN=1 ones declared as reruns),
# runs collect_v34.py --wave2 at THIS checkout's rule code, and writes the wave-2 request files (mk_requests_v34.py --wave 2)
# into research/data/v34/requests_NOT_FILED/ (NAME default v34w2; a later part: v34w2b, ...).  Not filed: file them as main does.
# Guards: a kernel whose pick is WAITING (a form's seed 1 has no verdict) gets no wave-2 row (collect_v34.py); a line that a
# FILED request already names (results back or not) is never written again (no duplicate task: audit T274 C1-11); exit 1 when
# no row is left.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd); cd "$R" || exit 1
NAME=${1:-v34w2}
git fetch -q origin claude/cluster || echo "mk_wave2.sh: WARNING: fetch failed, reading the local origin/claude/cluster" >&2
W=$(mktemp -d "${TMPDIR:-/tmp}/v34w2.XXXXXX"); trap 'rm -rf "$W"' EXIT
has() { git cat-file -e "origin/claude/cluster:results/$1/status.txt" 2>/dev/null; }
VD=(); VR=(); FILED=""
for f in $(git log --no-renames --diff-filter=A --format= --name-only --reverse -- research/cluster/requests/ 2>/dev/null); do
  [ -f "$f" ] && grep -q '^exec bash research/data/v34/v34_build.sh' "$f" || continue
  q=$(basename "$f" .sh)
  FILED="$FILED,$(sed -n 's/^ROWS="\([0-9,]*\)".*/\1/p' "$f" | head -1)"
  has "$q" || continue
  git archive origin/claude/cluster -- ":(glob)results/$q/*/result.txt" ":(glob)results/$q/*/task.txt" | tar x -C "$W" 2>/dev/null
  [ -d "$W/results/$q" ] || mkdir -p "$W/results/$q"
  VD+=("$W/results/$q"); grep -q '^V34_RERUN=1' "$f" && VR+=(--rerun "$q")
done
[ ${#VD[@]} -gt 0 ] || { echo "mk_wave2.sh: no v34 request has results yet"; exit 1; }
RC=$(research/tools/static/rule_code.sh . | sed -n 's/^rule_code=\([0-9a-f]*\).*/\1/p')
python3 research/data/v34/collect_v34.py --code "$RC" --picks "$W/picks.tsv" "${VR[@]}" --wave2 "${VD[@]}" > "$W/wave2.txt" || exit 1
cp "$W/picks.tsv" research/data/v34/picks_at_wave2.tsv
ROWS=$(python3 - "$W/wave2.txt" "$FILED" <<'PY'
import sys
filed = set(x for x in sys.argv[2].split(",") if x)
rows = [r for l in open(sys.argv[1]) for r in l.rstrip("\n").split("\t")[2].split(",") if r and r not in filed]
print(",".join(rows))
PY
)
[ -n "$ROWS" ] || { echo "mk_wave2.sh: no wave-2 row to write (picks: research/data/v34/picks_at_wave2.tsv)"; exit 1; }
python3 research/data/v34/mk_requests_v34.py --wave 2 --rows "$ROWS" --name "$NAME" --cost research/data/v34/cost_$NAME.txt
echo "picks: research/data/v34/picks_at_wave2.tsv; kernels written: $(cut -f1 "$W/wave2.txt" | tr '\n' ' ')"
