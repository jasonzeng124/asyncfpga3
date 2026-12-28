# research/data/trace38/out: archived 2026-12-23T15:02:45Z

What it was: no README.md. Its first files: c64ladder.log chain.log collatz64.m11.txt collatz64.main_iter_hops.txt collatz64.main_iter_kinds.txt 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 106 files, 317533 bytes, cut from commit
8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__trace38__out.tar.xz` (34368 bytes, md5 c2c7d332c0b722c66cf30bd546ede470); every file's md5 in `research/data/archive/research_data__trace38__out.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__trace38__out.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09 research/data/trace38/out | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
