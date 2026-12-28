# earlystop helper REPORT (stop a GLS run at its first failing batch / call, on the generator-switched tree)

## STATE (16:13 UTC, date -u): DONE
- Deliverables in $WD/keep/ (MANIFEST.txt gives repo paths): earlystop/earlystop.patch (10 files, md5 ceff1e7c, applies
  after gen_annot_repin at eb80b68bc0), earlystop/earlystop_dg_task_v2.patch (the dg_task.sh line for HEAD 91df5da8b9's
  dg_task v2), earlystop/held_README_landing.md (entry for research/data/speed/held/README.md), earlystop/README.md
  (sections 1 readers, 2 change, 3 evidence, 4 comparers, 5 NOT shown, 6 files), earlystop/results/, earlystop/scripts/.
- Nothing running. Worktree $WD/wt removed after the patch was saved (git diff md5 = the saved patch's) and pruned; the
  rebuild lanes' worktrees under /tmp/bot/tmp/earlystop removed and pruned. Drafts in $WD/drafts/.
- For a successor: nothing pending. To rebuild the tree: worktree at eb80b68bc0, the held chain in order (git apply
  --index), then git apply keep/earlystop/earlystop.patch.
