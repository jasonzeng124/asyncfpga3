# research/data/kwin/evidence: archived 2026-12-23T19:12:56Z

What it was: no README.md. Its first files: MOCK_ours_kw.tsv MOCK_table_kw.md ab_pair_ctl_regression.txt landing/kwin_NEG_wt3.txt landing/neg_chosen.txt 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 253 files, 267139 bytes, cut from commit
58b4e40459c55f12dd5130cdf9563dd72afe9068; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__kwin__evidence.tar.xz` (33156 bytes, md5 f1b3a3d995ff17dd4ff811a41ea058c7); every file's md5 in `research/data/archive/research_data__kwin__evidence.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (4): MOCK_ours_kw.tsv MOCK_table_kw.md qr_d1_kwin.tsv vs_d3_kwin.tsv 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__kwin__evidence.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 58b4e40459c55f12dd5130cdf9563dd72afe9068 research/data/kwin/evidence | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
