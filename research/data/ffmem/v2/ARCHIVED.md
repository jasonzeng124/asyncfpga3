# research/data/ffmem/v2: archived 2026-12-23T19:13:01Z

What it was (the first lines of its README.md, which stays here):

> # ffmem v2: the memory fast fall, in a version that can be adopted (helper ffm2, 2026-12-22/23)
> Owner 2026-12-22 02:05 UTC (PROGRAM): "The memory kernels: they get no fast fall (bdc/emit.py), so the handshake pays its
> line twice." ffm (research/data/ffmem, ffm.patch) gave them one; ffm_ab2 judged it NOT ADOPTED on edn_fir's 1.049 (rule 2:
> no sampled kernel above 1.03). This directory says why, and prepares v2 and its A/B. Nothing here is filed or landed.
> ## 1. Why ffm was not adopted: edn_fir's 1.049 is the flow's route comparison, not the fast fall
> Per seed, ffm_ab2 arm (8b5a9d81c4 + ffm.patch) against v30's build of the same (kernel, seed) (lat = lat_call_sum_ns,

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 28 files, 141775 bytes, cut from commit
58b4e40459c55f12dd5130cdf9563dd72afe9068; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__ffmem__v2.tar.xz` (32820 bytes, md5 9a2d45869884147dff5ec64bf49eacba); every file's md5 in `research/data/archive/research_data__ffmem__v2.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (2): README.md ffm2_ab.sh 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__ffmem__v2.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 58b4e40459c55f12dd5130cdf9563dd72afe9068 research/data/ffmem/v2 | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
