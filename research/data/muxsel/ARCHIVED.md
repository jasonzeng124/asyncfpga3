# research/data/muxsel: archived 2026-12-23T07:07:26Z

What it was: no README.md. Its first files: diag_selrace_from_cnode.txt emit_survey.txt fastcheck_cmp25_muxn.txt fastcheck_isp5_muxn.txt gls/cmp25/draw.txt 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 174 files, 756311 bytes, cut from commit
1f250c0fe0be23b2db82bd88fde082ca746342a2; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__muxsel.tar.xz` (44944 bytes, md5 66bf7e3d918b77eca0560fb2cbd2c1fa); every file's md5 in `research/data/archive/research_data__muxsel.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (2): notes.txt survey_rows.tsv 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__muxsel.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 1f250c0fe0be23b2db82bd88fde082ca746342a2 research/data/muxsel | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
