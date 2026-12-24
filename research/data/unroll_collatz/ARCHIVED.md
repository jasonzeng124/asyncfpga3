# research/data/unroll_collatz: archived 2026-12-23T15:02:41Z

What it was (the first lines of its README.md, which stays here):

> # Predicated unrolling of collatz on the single-loop testbed (PROGRAM, Owner 2026-12-04 16:00 UTC, item 2)
> Testbed: research/data/single_loop/ (collatz with all its loop logic in one stage; flow-trimmed 13.78 ns per
> iteration, 4 seeds, 12.78-14.51, against shipped v16's 14.02).
> The predicated form for x2, from the owner: one exit test per trip, the second step guarded rather than tested:
>     n1 = step(n); d1 = (n1 == 1); n2 = d1 ? n1 : step(n1); steps += d1 ? 1 : 2;   loop while n2 != 1
> x4 is the same with three guards (d1, d2, d3, each holding the value once 1 is reached, steps += 1..4).

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 457 files, 375364 bytes, cut from commit
8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__unroll_collatz.tar.xz` (46188 bytes, md5 99c2126eaa16e5bd47865744e3e23ad7); every file's md5 in `research/data/archive/research_data__unroll_collatz.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (16): README.md collatz_x2.v collatz_x4.v ctl_x2_inc2.v ctl_x2_nohold.v ctl_x4_inc4.v dyn/collatz_x2.c dyn/collatz_x2.h dyn/collatz_x2sel.c dyn/collatz_x2sel.h dyn/collatz_x4.c dyn/collatz_x4.h dyn/collatz_x4sel.c dyn/collatz_x4sel.h start_x2.vh start_x4.vh 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__unroll_collatz.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09 research/data/unroll_collatz | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
