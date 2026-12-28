# research/data/storetoken: archived 2026-12-23T07:07:30Z

What it was (the first lines of its README.md, which stays here):

> # A store's completion off the loop's cycle: BDC_STORE_LOOPTOKEN (2026-11-29, opt-in)
> **ON SILICON (BOARD-QUEUE item 51, 2026-11-29 18:47-18:52 UTC, claude/board results/2026-11-29-item51-store-token; the
> August ring route at 0.9237 of August):** fill s1 under flow v14 without and with BDC_STORE_LOOPTOKEN=1, both PASS
> 5 / 5 (out0 and the array after every call = the C): 27.374 vs 21.553 ns per iteration, **ratio 1.270** (predicted
> 1.28 from the simulation at the measured band, range 1.20-1.36).
> **THE FARM A/B (suite13t_s5a_v14st2, 2026-11-30, done): =2 + TOKLINK against flow v14 on the same seeds, 37 pairs

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 164 files, 77905 bytes, cut from commit
1f250c0fe0be23b2db82bd88fde082ca746342a2; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__storetoken.tar.xz` (19056 bytes, md5 a1a968abbcc27679f752ab370d0b2124); every file's md5 in `research/data/archive/research_data__storetoken.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (1): README.md 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__storetoken.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 1f250c0fe0be23b2db82bd88fde082ca746342a2 research/data/storetoken | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
