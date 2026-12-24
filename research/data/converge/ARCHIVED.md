# research/data/converge: archived 2026-12-23T07:07:14Z

What it was: no README.md. Its first files: farm_misses.txt least_short.txt local/ringfuse1_31/builds.txt local/ringfuse1_31/draws.txt local/rs_ipow_7/it_5.txt 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 293 files, 161643 bytes, cut from commit
1f250c0fe0be23b2db82bd88fde082ca746342a2; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__converge.tar.xz` (31132 bytes, md5 08dd059f03676a9e75721d0663f1ef8a); every file's md5 in `research/data/archive/research_data__converge.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (2): notes.txt tools/rescatter.py 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__converge.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 1f250c0fe0be23b2db82bd88fde082ca746342a2 research/data/converge | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
