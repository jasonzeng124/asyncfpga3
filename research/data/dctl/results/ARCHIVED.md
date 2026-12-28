# research/data/dctl/results: archived 2026-12-23T19:12:57Z

What it was: no README.md. Its first files: REPORT_at_winddown.md dc_ship_ctl_s1/annotate.txt dc_ship_ctl_s1/benchres.txt dc_ship_ctl_s1/build.txt dc_ship_ctl_s1/ca_0.20.txt 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 142 files, 2249060 bytes, cut from commit
58b4e40459c55f12dd5130cdf9563dd72afe9068; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__dctl__results.tar.xz` (128240 bytes, md5 d50b16eb741ac8d8f728c6ad41631539); every file's md5 in `research/data/archive/research_data__dctl__results.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (2): REPORT_at_winddown.md results2.txt 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__dctl__results.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 58b4e40459c55f12dd5130cdf9563dd72afe9068 research/data/dctl/results | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
