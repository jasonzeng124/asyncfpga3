# research/data/judge/results: archived 2026-12-23T19:12:58Z

What it was: no README.md. Its first files: A_ctl/collatz_meas.NEG.ctl.txt A_ctl/collatz_meas.ctl.txt A_ctl/collatz_meas.test.txt A_ctl/collatz_s1_v1.NEG.ctl.txt A_ctl/collatz_s1_v1.ctl.txt 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 62 files, 619352 bytes, cut from commit
58b4e40459c55f12dd5130cdf9563dd72afe9068; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__judge__results.tar.xz` (62620 bytes, md5 2377813fb9c25aa793e1ad4822981076); every file's md5 in `research/data/archive/research_data__judge__results.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__judge__results.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 58b4e40459c55f12dd5130cdf9563dd72afe9068 research/data/judge/results | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
