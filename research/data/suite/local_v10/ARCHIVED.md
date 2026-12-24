# research/data/suite/local_v10: archived 2026-12-23T15:02:44Z

What it was (the first lines of its README.md, which stays here):

> # Flow v10 tasks finished locally (2026-11-21)
> digitsum s2, digitdiv s2 and video_filter s1: their farm tasks (and resume parts) stopped at the 240-min task limit
> each time, because a resume redoes the final stack and trim. Each was finished here from the loop state its last farm
> part saved (results/<part>/<task>/auto/), with /tmp/bot/scripts/v10loc.sh: the request body's own environment
> (flow v10's export line), AUTO_RESUME on that state (AUTO_TRIM_ONLY where the loop had shipped), no time limit.
> Per kernel: result.txt (the line the suite table reads), draw_*.txt, task.txt (the source part / task and the head the

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 128 files, 120811 bytes, cut from commit
8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__suite__local_v10.tar.xz` (11136 bytes, md5 e1719fbfe9a12ade7c47d86071e6a2ed); every file's md5 in `research/data/archive/research_data__suite__local_v10.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (1): README.md 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__suite__local_v10.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09 research/data/suite/local_v10 | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
