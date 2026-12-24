# research/data/dynsil/collatz: archived 2026-12-23T15:02:48Z

What it was: no README.md. Its first files: edges.tsv negctl.txt s1/edge_suite.txt s1/edge_suite_sta.txt s1/edge_suite_sweep.tsv 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 42 files, 136674 bytes, cut from commit
8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__dynsil__collatz.tar.xz` (9688 bytes, md5 d7b9a5dfe4cd1beb432ea2476b1fe793); every file's md5 in `research/data/archive/research_data__dynsil__collatz.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (1): edges.tsv 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__dynsil__collatz.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09 research/data/dynsil/collatz | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
