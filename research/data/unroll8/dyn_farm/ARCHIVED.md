# research/data/unroll8/dyn_farm: archived 2026-12-23T19:13:11Z

What it was: no README.md. Its first files: u8_quadrec_s2/SKIPPED.txt u8_quadrec_s2/cache.txt u8_quadrec_s2/cache_use.txt u8_quadrec_s2/edge.txt u8_quadrec_s2/exp.log 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 209 files, 166471 bytes, cut from commit
58b4e40459c55f12dd5130cdf9563dd72afe9068; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__unroll8__dyn_farm.tar.xz` (18020 bytes, md5 3880d47287592ff60498bc7697c549d5); every file's md5 in `research/data/archive/research_data__unroll8__dyn_farm.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (33): u8_quadrec_s2/edge.txt u8_quadrec_s2/result.txt u8_quadrec_s2/sweep_sorted.tsv u8_quadrec_s3/edge.txt u8_quadrec_s3/result.txt u8_quadrec_s3/sweep_sorted.tsv u8_quadrec_s4/edge.txt u8_quadrec_s4/result.txt u8_quadrec_s4/sweep_sorted.tsv u8_varshift_s3/edge.txt u8_varshift_s3/result.txt u8_varshift_s3/sweep_sorted.tsv u8_varshift_s4/edge.txt u8_varshift_s4/result.txt u8_varshift_s4/sweep_sorted.tsv u8b_horner_s2/edge.txt u8b_horner_s2/result.txt u8b_horner_s2/sweep_sorted.tsv u8b_horner_s4/edge.txt u8b_horner_s4/result.txt u8b_horner_s4/sweep_sorted.tsv u8b_iterative_sqrt_s2/edge.txt u8b_iterative_sqrt_s2/result.txt u8b_iterative_sqrt_s2/sweep_sorted.tsv u8b_twoloops_s2/edge.txt u8b_twoloops_s2/result.txt u8b_twoloops_s2/sweep_sorted.tsv u8b_twoloops_s3/edge.txt u8b_twoloops_s3/result.txt u8b_twoloops_s3/sweep_sorted.tsv u8b_twoloops_s4/edge.txt u8b_twoloops_s4/result.txt u8b_twoloops_s4/sweep_sorted.tsv 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__unroll8__dyn_farm.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 58b4e40459c55f12dd5130cdf9563dd72afe9068 research/data/unroll8/dyn_farm | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
