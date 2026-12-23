# research/data/ouredge/benchres: archived 2026-12-23T15:02:46Z

What it was: no README.md. Its first files: s1_all1.txt s1_all1_killed_t60us.txt s1_d1.txt s1_d1_m1.txt s1_d1_m2.txt 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 77 files, 313341 bytes, cut from commit
8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__ouredge__benchres.tar.xz` (7872 bytes, md5 ac85674b9d9ffb6be9bbb9f662fbd2c0); every file's md5 in `research/data/archive/research_data__ouredge__benchres.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__ouredge__benchres.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09 research/data/ouredge/benchres | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
