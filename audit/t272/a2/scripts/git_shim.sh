#!/bin/bash
# auditor shim (PATH-first): research scripts may not write git state. Reads pass through.
#  - `git -C DIR checkout -q --detach REV` where DIR's HEAD already is REV: skipped as a verified no-op (board_rebuild.sh's
#    BUILD tree, which the auditor pre-created with `git worktree add --detach`), anything else refused.
#  - fetch / commit / push / reset / pull / worktree / gc / sparse-checkout: refused.
L=/tmp/bot/t272/a2/work/shim.log
if [ "$1" = -C ] && [ "$3" = checkout ]; then
  rev=${!#}
  h=$(/usr/bin/git -C "$2" rev-parse HEAD 2>/dev/null); w=$(/usr/bin/git -C "$2" rev-parse -q --verify "$rev^{commit}" 2>/dev/null)
  if [ -n "$h" ] && [ "$h" = "$w" ]; then echo "$(date -u +%FT%TZ) no-op checkout skipped: $*" >> $L; exit 0; fi
  echo "$(date -u +%FT%TZ) REFUSED checkout: $*" >> $L; echo "shim: refused git checkout" >&2; exit 1
fi
for a in "$@"; do case $a in fetch|commit|push|checkout|reset|pull|worktree|gc|sparse-checkout|prune) echo "$(date -u +%FT%TZ) REFUSED: $*" >> $L; echo "shim: refused git $a" >&2; exit 1;; esac; done
exec /usr/bin/git "$@"
