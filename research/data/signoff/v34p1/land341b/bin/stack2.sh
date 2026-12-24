#!/bin/bash
# stack2.sh TAG BASE PATCH... -- land341b, re-made after the 12-23 19:32Z requeue (stack.sh + the dynsta loop after every
# part, which the lost version had): a fresh sparse worktree at BASE ($WT, default /tmp/bot/tmp/l341b/stacks/TAG/wt), the
# PATCHes applied in order with plain git apply (no fuzz / 3-way: a patch that needs them stops the stack), after each part
# the rule code and bin/dynsta_loop.sh on a clean copy, then the stacked tree's one landing patch (git diff incl. new files)
# and its md5. Output in /tmp/bot/tmp/l341b/stacks/TAG/. FULL=1: a full (not sparse) checkout.
set -uo pipefail
TAG=$1; BASE=$2; shift 2
B=$(dirname $(readlink -f $0)); O=/tmp/bot/tmp/l341b/stacks/$TAG; WT=${WT:-$O/wt}
[ -e $O ] && { echo "$O exists"; exit 1; }
mkdir -p $O
git -C /tmp/bot/repo worktree add -q --detach --no-checkout $WT $BASE || exit 1
if [ "${FULL:-0}" = 1 ]; then cd $WT && git checkout -q || exit 1   # FULL=1: a full checkout (v33_check needs research/data)
else cd $WT && git sparse-checkout set --no-cone '/*' '!/research/data/' '!/research/board/' '/research/data/signoff/' '/research/data/static/' \
  '/research/data/dynbuf/' '/research/data/reaudit/' '/research/data/suite/' '/research/data/tripfuse/' && git checkout -q || exit 1; fi
{ echo "stack $TAG at $(git rev-parse --short=11 HEAD) $(date -u +%FT%TZ) wt $WT"
  echo "part 0 (base) $(bash research/tools/static/rule_code.sh .)"
  echo "    dynsta loop after part 0: $(bash $B/dynsta_loop.sh .)"
  k=0
  for p in "$@"; do
    k=$((k+1))
    if out=$(git apply -v --whitespace=nowarn "$p" 2>&1); then
      off=$(echo "$out" | grep -c 'offset\|fuzz')
      echo "part $k $(basename $p) md5 $(md5sum < $p | cut -c1-8) APPLIED (hunks with offset: $off) $(bash research/tools/static/rule_code.sh .)"
      echo "$out" | grep 'offset\|fuzz' | sed 's/^/    /'
      echo "    dynsta loop after part $k: $(bash $B/dynsta_loop.sh .)"
    else
      echo "part $k $(basename $p) md5 $(md5sum < $p | cut -c1-8) DOES NOT APPLY:"; echo "$out" | grep -v '^Checking' | sed 's/^/    /'
      echo "STACK STOPPED"; exit 1
    fi
  done
  git ls-files -z --others --exclude-standard | xargs -0 -r git add -N; git diff --binary > $O/landing.patch; git reset -q
  echo "landing.patch md5 $(md5sum < $O/landing.patch | cut -d' ' -f1) files $(grep -c '^diff --git' $O/landing.patch)"
  bash research/tools/static/rule_code.sh --detail $O/rule_code_detail.txt . > $O/rule_code.txt; cat $O/rule_code.txt
} 2>&1 | tee $O/stack.txt
