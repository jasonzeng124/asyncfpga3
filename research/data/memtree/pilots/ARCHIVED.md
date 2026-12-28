# research/data/memtree/pilots: archived 2026-12-23T19:13:02Z

What it was: no README.md. Its first files: t5/benchres_10101.txt t5/benchres_10102.txt t5/benchres_10103.txt t5/benchres_10104.txt t5/built_from.txt 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 27 files, 18410 bytes, cut from commit
58b4e40459c55f12dd5130cdf9563dd72afe9068; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__memtree__pilots.tar.xz` (4284 bytes, md5 71a33c3c085b0c0e41bfd004ec0a4d70); every file's md5 in `research/data/archive/research_data__memtree__pilots.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__memtree__pilots.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 58b4e40459c55f12dd5130cdf9563dd72afe9068 research/data/memtree/pilots | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
