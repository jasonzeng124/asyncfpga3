# research/data/twophase/results: archived 2026-12-23T15:02:44Z

What it was: no README.md. Its first files: area.txt area2.txt builds.txt builds2.txt cut_probe_10500.txt 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 121 files, 328862 bytes, cut from commit
8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__twophase__results.tar.xz` (29132 bytes, md5 31eff5e66cb053d0d1dbcb1559100102); every file's md5 in `research/data/archive/research_data__twophase__results.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (1): builds2.txt 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__twophase__results.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09 research/data/twophase/results | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
