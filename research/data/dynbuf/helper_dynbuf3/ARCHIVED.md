# research/data/dynbuf/helper_dynbuf3: archived 2026-12-23T19:12:59Z

What it was: no README.md. Its first files: MANIFEST.txt PREDICTION_starttest.txt REPORT.md cbc_endinserted_scan.txt expint_cycles.txt 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 56 files, 168368 bytes, cut from commit
58b4e40459c55f12dd5130cdf9563dd72afe9068; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__dynbuf__helper_dynbuf3.tar.xz` (89800 bytes, md5 8169be82865cb0083fc45eeddca1b084); every file's md5 in `research/data/archive/research_data__dynbuf__helper_dynbuf3.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (8): REPORT.md cbc_endinserted_scan.txt failures.tsv flip_control_scan.tsv missing_arms.tsv starttest_f22_670_video_filter/result.txt starttest_milp_edn_1/result.txt starttest_ompb_37_matrix_x4/result.txt 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__dynbuf__helper_dynbuf3.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 58b4e40459c55f12dd5130cdf9563dd72afe9068 research/data/dynbuf/helper_dynbuf3 | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
