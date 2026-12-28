# research/data/exitmerge/pilot: archived 2026-12-23T15:02:46Z

What it was: no README.md. Its first files: README.md.prediction_1057Z out1/auto/ca_0.txt out1/auto/ca_0_0.20.txt out1/auto/ca_0_0.31.txt out1/auto/ca_0t1.txt 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 68 files, 176990 bytes, cut from commit
8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__exitmerge__pilot.tar.xz` (15128 bytes, md5 067ec40d988199162d40b8adf60b59e8); every file's md5 in `research/data/archive/research_data__exitmerge__pilot.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (1): README.md.prediction_1057Z 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__exitmerge__pilot.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09 research/data/exitmerge/pilot | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
