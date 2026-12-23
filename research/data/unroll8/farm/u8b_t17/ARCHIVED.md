# research/data/unroll8/farm/u8b_t17: archived 2026-12-23T19:13:16Z

What it was: no README.md. Its first files: auto/ca_0.txt auto/ca_0_0.20.txt auto/ca_0_0.31.txt auto/ca_0t1.txt auto/ca_0t1_0.20.txt 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 51 files, 485353 bytes, cut from commit
58b4e40459c55f12dd5130cdf9563dd72afe9068; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__unroll8__farm__u8b_t17.tar.xz` (24780 bytes, md5 82f2b1cf4064d201285dd22eb1d6869c); every file's md5 in `research/data/archive/research_data__unroll8__farm__u8b_t17.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (2): result.txt task.txt 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__unroll8__farm__u8b_t17.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 58b4e40459c55f12dd5130cdf9563dd72afe9068 research/data/unroll8/farm/u8b_t17 | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
