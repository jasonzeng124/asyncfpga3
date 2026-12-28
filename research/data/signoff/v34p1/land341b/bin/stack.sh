#!/bin/bash
# stack.sh TAG BASE PATCH... -- land341b: a fresh sparse worktree at BASE (a commit), the PATCHes applied in order with
# git apply (no fuzz allowed: a patch that needs --3way or fuzz stops the stack), the rule code after each, and the
# stacked tree's one landing patch (git diff incl. new files) with its md5. Output in /tmp/bot/tmp/l341b/stacks/TAG/.
# The worktree stays at /tmp/bot/tmp/l341b/stacks/TAG/wt for the checks (remove: rm -rf it; git worktree prune).
set -uo pipefail
TAG=$1; BASE=$2; shift 2
O=/tmp/bot/tmp/l341b/stacks/$TAG; WT=$O/wt
[ -e $O ] && { echo "$O exists"; exit 1; }
mkdir -p $O
git -C /tmp/bot/repo worktree add -q --detach --no-checkout $WT $BASE || exit 1
cd $WT && git sparse-checkout set --no-cone '/*' '!/research/data/' '!/research/board/' '/research/data/signoff/' '/research/data/static/' \
  '/research/data/dynbuf/' '/research/data/reaudit/' '/research/data/suite/' '/research/data/tripfuse/' && git checkout -q || exit 1
{ echo "stack $TAG at $(git rev-parse --short=10 HEAD) $(date -u +%FT%TZ)"
  echo "part 0 (base) $(bash research/tools/static/rule_code.sh .)"
  k=0
  for p in "$@"; do
    k=$((k+1))
    if out=$(git apply -v --whitespace=nowarn "$p" 2>&1); then
      off=$(echo "$out" | grep -c 'offset\|fuzz')
      echo "part $k $(basename $p) md5 $(md5sum < $p | cut -c1-8) APPLIED (hunks with offset: $off) $(bash research/tools/static/rule_code.sh .)"
      echo "$out" | grep 'offset\|fuzz' | sed 's/^/    /'
    else
      echo "part $k $(basename $p) md5 $(md5sum < $p | cut -c1-8) DOES NOT APPLY:"; echo "$out" | grep -v '^Checking' | sed 's/^/    /'
      echo "STACK STOPPED"; exit 1
    fi
  done
  git ls-files -z --others --exclude-standard | xargs -0 -r git add -N; git diff --binary > $O/landing.patch; git reset -q
  echo "landing.patch md5 $(md5sum < $O/landing.patch | cut -d' ' -f1) files $(grep -c '^diff --git' $O/landing.patch)"
  bash research/tools/static/rule_code.sh --detail $O/rule_code_detail.txt . > $O/rule_code.txt; cat $O/rule_code.txt
} 2>&1 | tee $O/stack.txt
