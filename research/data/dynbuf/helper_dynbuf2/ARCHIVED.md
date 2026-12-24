# research/data/dynbuf/helper_dynbuf2: archived 2026-12-23T19:13:02Z

What it was: no README.md. Its first files: MANIFEST.txt REPORT.md post_sweep_reference.sh start_test/milp_1/inputs_check.txt start_test/milp_1/lines.txt 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 24 files, 25698 bytes, cut from commit
58b4e40459c55f12dd5130cdf9563dd72afe9068; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__dynbuf__helper_dynbuf2.tar.xz` (9548 bytes, md5 7e0096fec37607a7b41913013c83bac6); every file's md5 in `research/data/archive/research_data__dynbuf__helper_dynbuf2.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (1): REPORT.md 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__dynbuf__helper_dynbuf2.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 58b4e40459c55f12dd5130cdf9563dd72afe9068 research/data/dynbuf/helper_dynbuf2 | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
