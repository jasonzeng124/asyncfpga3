# research/data/reaudit/starttest: archived 2026-12-23T19:13:00Z

What it was: no README.md. Its first files: binary_search_s1/code.txt binary_search_s1/gating.tsv binary_search_s1/result.txt binary_search_s1/verdict_0.20.tsv binary_search_s1/verdict_0.31.tsv 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 53 files, 223994 bytes, cut from commit
58b4e40459c55f12dd5130cdf9563dd72afe9068; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__reaudit__starttest.tar.xz` (12968 bytes, md5 98d9e0a0ec4e9ec65bf99dc241d2851a); every file's md5 in `research/data/archive/research_data__reaudit__starttest.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__reaudit__starttest.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 58b4e40459c55f12dd5130cdf9563dd72afe9068 research/data/reaudit/starttest | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
