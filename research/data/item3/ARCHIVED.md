# research/data/item3: archived 2026-12-23T07:07:22Z

What it was (the first lines of its README.md, which stays here):

> # PROGRAM item 3: shrink the matched delays to what the sim proves
> Base: BQ#2's gcd_hw R5 sizes (research/data/gcd_hw_sizes_R5.vh). Each step is research/tools/shrink_sizes.py
> (every size n -> ceil(f*n)) routed on BQ#2's 8 seeds (6,7,8,9,10,11,13,14; pinned NEXTPNR_SEED, same pads and v4
> placement), then the full stack: the combined worst case first (the gate: matched-delay chains at 0.21,
> CARRY4/F7F8/FF at SLOW_MAX, the rest 0.288, + the measured residual as scatter), then SLOW_MAX and FAST_MIN.
> A step that fails is reverted. nextpnr 9c732bc6303458df. Speed: laps in the fixed window on vectors 6/12/13 of the

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 20 files, 57233 bytes, cut from commit
1f250c0fe0be23b2db82bd88fde082ca746342a2; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__item3.tar.xz` (13996 bytes, md5 0e6727d664f46382e2c2fe290484658b); every file's md5 in `research/data/archive/research_data__item3.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (7): README.md kernels.tsv s75_corners.tsv s75_worstcase.tsv s75ff_corners.tsv s75ff_worstcase.tsv s90_worstcase.tsv 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__item3.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 1f250c0fe0be23b2db82bd88fde082ca746342a2 research/data/item3 | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
