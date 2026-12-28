# research/data/speed/ckpt: archived 2026-12-23T15:02:48Z

What it was (the first lines of its README.md, which stays here):

> # ckpt: in-run checkpoint / resume for the Dynamatic edges (PROGRAM 5 item 7; helper ckpt, 2026-12-23)
> The main session saved this report from the helper's final message (the harness refused it a REPORT.md).
> MANIFEST.txt gives the md5 of every file. m2/kill4.txt had a user path replaced by `$SHARED` / `$HOME` after the copy,
> so its md5 no longer matches MANIFEST.txt.
> **LANDED 2026-12-23** without the generator hunks: `git apply --exclude='research/data/speed/gen/*' ckpt.patch`.
> What landed: research/tools/ckpt/ (sweepsave.sh, gen_ckpt_pin.patch + .sha256, test_ckpt.sh, dieafter.c) and the

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 45 files, 170757 bytes, cut from commit
8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__speed__ckpt.tar.xz` (30380 bytes, md5 345c5fd0d55516f683bc568d83c264b3); every file's md5 in `research/data/archive/research_data__speed__ckpt.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (2): README.md ckpt.patch 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__speed__ckpt.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09 research/data/speed/ckpt | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
