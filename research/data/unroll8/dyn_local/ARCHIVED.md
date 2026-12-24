# research/data/unroll8/dyn_local: archived 2026-12-23T19:13:12Z

What it was: no README.md. Its first files: u8_countloop_s1/edge.txt u8_countloop_s1/flip.judge u8_countloop_s1/local_result.txt u8_countloop_s1/phases.txt u8_countloop_s1/result.txt 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 163 files, 186287 bytes, cut from commit
58b4e40459c55f12dd5130cdf9563dd72afe9068; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__unroll8__dyn_local.tar.xz` (16652 bytes, md5 f1df35423b7e7a6e00c9e40918fea03b); every file's md5 in `research/data/archive/research_data__unroll8__dyn_local.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (36): u8_countloop_s1/edge.txt u8_countloop_s1/result.txt u8_countloop_s1/sweep_sorted.tsv u8_countloop_s2/edge.txt u8_countloop_s2/result.txt u8_countloop_s2/sweep_sorted.tsv u8_countloop_s3/edge.txt u8_countloop_s3/result.txt u8_countloop_s3/sweep_sorted.tsv u8_countloop_s4/edge.txt u8_countloop_s4/result.txt u8_countloop_s4/sweep_sorted.tsv u8_quadrec_s1/edge.txt u8_quadrec_s1/result.txt u8_quadrec_s1/sweep_sorted.tsv u8_varshift_s1/edge.txt u8_varshift_s1/result.txt u8_varshift_s1/sweep_sorted.tsv u8_varshift_s2/edge.txt u8_varshift_s2/result.txt u8_varshift_s2/sweep_sorted.tsv u8b_twoloops_s1/edge.txt u8b_twoloops_s1/result.txt u8b_twoloops_s1/sweep_sorted.tsv u8b_xorshift_s1/edge.txt u8b_xorshift_s1/result.txt u8b_xorshift_s1/sweep_sorted.tsv u8b_xorshift_s2/edge.txt u8b_xorshift_s2/result.txt u8b_xorshift_s2/sweep_sorted.tsv u8b_xorshift_s3/edge.txt u8b_xorshift_s3/result.txt u8b_xorshift_s3/sweep_sorted.tsv u8b_xorshift_s4/edge.txt u8b_xorshift_s4/result.txt u8b_xorshift_s4/sweep_sorted.tsv 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__unroll8__dyn_local.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 58b4e40459c55f12dd5130cdf9563dd72afe9068 research/data/unroll8/dyn_local | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
