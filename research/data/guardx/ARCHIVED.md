# research/data/guardx: archived 2026-12-23T07:07:19Z

What it was (the first lines of its README.md, which stays here):

> # A 10 % guard at the steers: what it costs (2026-11-21)
> Why: formal's B24 steer screen calls a route fine only with no pulses at a path error of x <= 0.10 (condition side
> +x, request side -x, at research's bands). Flow v10's collatz64 s1 (rule CLEAN, PASS 4 / 4) has pulses at x = 0.08:
> its loop-exit steer ucond_br6 sees the request 954 ps after the 64-bit n == 2 compare's output (6572 vs 5618 ps at
> band 0.20), +588 ps after the rule's E guard (0.97 x request vs 1.03 x select). The rule and formal's screen agree on
> the margin; they differ on how much is enough. (The 3 % is corner_audit's residual within-die guard on top of the band

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 22 files, 62531 bytes, cut from commit
1f250c0fe0be23b2db82bd88fde082ca746342a2; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__guardx.tar.xz` (9184 bytes, md5 e868126ec410926ed845f396b3714d4c); every file's md5 in `research/data/archive/research_data__guardx.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (3): README.md gate/guarded_gate.txt guard_est_table.md 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__guardx.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 1f250c0fe0be23b2db82bd88fde082ca746342a2 research/data/guardx | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
