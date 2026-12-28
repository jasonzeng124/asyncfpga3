# research/data/pmarker/out: archived 2026-12-23T19:12:59Z

What it was: no README.md. Its first files: evidence.txt graphs/c1_it0/benchres.txt graphs/c1_it0/check.txt graphs/c1_it0/eventgraph.log graphs/c1_it0/line.txt 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 53 files, 112723 bytes, cut from commit
58b4e40459c55f12dd5130cdf9563dd72afe9068; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__pmarker__out.tar.xz` (8420 bytes, md5 14b4888f5ce31ceafa8b476ade4702b9); every file's md5 in `research/data/archive/research_data__pmarker__out.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (7): evidence.txt out_glue.txt out_replay_local.txt out_replay_local2.txt pm_judge_selftest_v32.txt rbstack.log toolchain_wtffm.txt 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__pmarker__out.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 58b4e40459c55f12dd5130cdf9563dd72afe9068 research/data/pmarker/out | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
