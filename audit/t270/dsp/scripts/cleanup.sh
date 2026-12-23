#!/bin/bash
# cleanup.sh -- remove the large intermediates and the throwaway worktrees (git worktree remove only; no other git).
cd /tmp/bot/t270/dsp || exit 1
for w in $(git -C /tmp/bot/repo worktree list --porcelain | sed -n 's#^worktree \(/tmp/bot/t270/dsp/.*\)#\1#p'); do
  git -C /tmp/bot/repo worktree remove --force "$w" && echo "removed worktree $w"
done
rm -rf bq_* tmp_* 
find an_* -name '*.sdf' -delete
find an_* -type d -name seed1 -prune -exec rm -rf {} +
for d in gls_*/*/; do rm -rf "$d/env/fid" "$d/env/"*.sdf "$d/env/routed.json" "$d/env/names.map" "$d/env/nets.map" "$d/xray.sdf" "$d/env/ps_vec.hex"; done
find an_* gls_* -size +5M -type f -print
du -sh /tmp/bot/t270/dsp
