# research/data/suite/farm: archived 2026-12-23T15:02:48Z

What it was: no README.md. Its first files: rejudge1.txt suite1/collatz64_5_sizes_final.vh suite1/collatz_1_sizes_final.vh suite1/ipow_4_sizes_final.vh suite1/ipow_5_sizes_final.vh 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 41 files, 138641 bytes, cut from commit
8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__suite__farm.tar.xz` (3928 bytes, md5 b05f6ada84412263b1a355122d1cd36c); every file's md5 in `research/data/archive/research_data__suite__farm.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (1): suite1/ipow_4_sizes_final.vh 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__suite__farm.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09 research/data/suite/farm | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
