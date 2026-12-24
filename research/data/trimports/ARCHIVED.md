# research/data/trimports: archived 2026-12-23T07:07:32Z

What it was (the first lines of its README.md, which stays here):

> # The memory port's own lines in the cycle-scoped trim: AUTO_TRIM_PORTS (2026-11-21)
> **Why.** On a memory kernel the port is often the critical cycle: across flow v10's 63 rule-CLEAN memory-kernel routes
> it is a median 42 % of the cycle (18-89 %, >= 50 % on 24). Its two matched lines per RAM (usetup, uco) are sized
> raise-only by the loop, so the shipped route usually carries more than its own rule asks (v12's memsum s1: the rule asks
> usetup 12 -> 1, uco 12 -> 8). The post-route trim (AUTO_TRIM_SCOPE=cycle, flow v10 on) shortens lines on the critical
> cycle by LUT INIT only -- but research/tools/auto/cycle_macros.py maps an instance on the cycle to BD_SZ_<instance>, and

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 58 files, 41165 bytes, cut from commit
1f250c0fe0be23b2db82bd88fde082ca746342a2; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__trimports.tar.xz` (6280 bytes, md5 929c9da3bb47cb84ba99161953b32011); every file's md5 in `research/data/archive/research_data__trimports.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (1): README.md 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__trimports.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 1f250c0fe0be23b2db82bd88fde082ca746342a2 research/data/trimports | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
