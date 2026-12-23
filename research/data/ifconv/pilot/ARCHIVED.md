# research/data/ifconv/pilot: archived 2026-12-23T15:02:49Z

What it was: no README.md. Its first files: README.md.prediction_0459Z dryrun.txt dryrun2.txt out1/benchres_10101.txt out1/benchres_10102.txt 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 31 files, 184129 bytes, cut from commit
8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__ifconv__pilot.tar.xz` (14632 bytes, md5 06f51040ee965ead08017a076b488e2d); every file's md5 in `research/data/archive/research_data__ifconv__pilot.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (1): README.md.prediction_0459Z 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__ifconv__pilot.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09 research/data/ifconv/pilot | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
