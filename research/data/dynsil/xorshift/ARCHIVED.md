# research/data/dynsil/xorshift: archived 2026-12-23T15:02:50Z

What it was: no README.md. Its first files: edges.tsv headline_name_defect.tsv name_defect_sta.tsv negctl.txt s1/edge_suite.txt 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 29 files, 53105 bytes, cut from commit
8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__dynsil__xorshift.tar.xz` (6596 bytes, md5 d5bee3d411fd76ce846fd8ba482c04ce); every file's md5 in `research/data/archive/research_data__dynsil__xorshift.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (3): edges.tsv headline_name_defect.tsv name_defect_sta.tsv 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__dynsil__xorshift.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09 research/data/dynsil/xorshift | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
