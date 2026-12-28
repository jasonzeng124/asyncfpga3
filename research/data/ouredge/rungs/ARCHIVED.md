# research/data/ouredge/rungs: archived 2026-12-23T15:02:45Z

What it was: no README.md. Its first files: s1/all1.txt s1/d1.txt s1/d10.txt s1/d2.txt s1/d3.txt 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 86 files, 27171 bytes, cut from commit
8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__ouredge__rungs.tar.xz` (1304 bytes, md5 58884f314d255a30331c916e8c0aae0b); every file's md5 in `research/data/archive/research_data__ouredge__rungs.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__ouredge__rungs.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09 research/data/ouredge/rungs | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
