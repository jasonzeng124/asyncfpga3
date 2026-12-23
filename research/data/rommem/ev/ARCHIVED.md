# research/data/rommem/ev: archived 2026-12-23T19:13:01Z

What it was: no README.md. Its first files: after_tca3.log ediff_summary.txt queue1.log romnet_tca.txt routed_tca/auto_log.txt 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 42 files, 116614 bytes, cut from commit
58b4e40459c55f12dd5130cdf9563dd72afe9068; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__rommem__ev.tar.xz` (24128 bytes, md5 7f6a901b654ef97d3794c691edc9436a); every file's md5 in `research/data/archive/research_data__rommem__ev.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (5): ediff_summary.txt queue1.log romnet_tca.txt rtl_verdicts.txt tests_at_head.txt 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__rommem__ev.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 58b4e40459c55f12dd5130cdf9563dd72afe9068 research/data/rommem/ev | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
