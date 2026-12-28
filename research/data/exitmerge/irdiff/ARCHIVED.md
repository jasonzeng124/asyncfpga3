# research/data/exitmerge/irdiff: archived 2026-12-23T15:02:47Z

What it was: no README.md. Its first files: drv_t_ifem.c ir/binary_search_negexit.ll ir/binary_search_negnexti.ll ir/binary_search_rolled.ll ir/ns_search_compose.ll 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 52 files, 121179 bytes, cut from commit
8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__exitmerge__irdiff.tar.xz` (8072 bytes, md5 fc5ca6583281700fd03e7c1ef3a417e0); every file's md5 in `research/data/archive/research_data__exitmerge__irdiff.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (2): mkdrv.py run.sh 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__exitmerge__irdiff.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09 research/data/exitmerge/irdiff | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
