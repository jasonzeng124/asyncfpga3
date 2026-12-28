# research/data/trace37/out: archived 2026-12-23T15:02:48Z

What it was: no README.md. Its first files: binary_search.loop1_hops.txt binary_search.loop1_kinds.txt binary_search.loop2_hops.txt binary_search.loop2_kinds.txt binary_search_s1_d1.annotate.txt 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 36 files, 93908 bytes, cut from commit
8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__trace37__out.tar.xz` (13768 bytes, md5 b03808a00be6802ca7c1c0849753de81); every file's md5 in `research/data/archive/research_data__trace37__out.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__trace37__out.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09 research/data/trace37/out | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
