# research/data/itercost: archived 2026-12-23T07:07:24Z

What it was (the first lines of its README.md, which stays here):

> # Where one iteration's time goes (PROGRAM.md, FIRST item)
> A measurement. It changes no design and no sizes.
> ## Method
> **Stack.** Each build is a board bench top (`*_bench_gen`, the route the board list names) on the full stack:
> - the netlist is decoded from the `.bit` (`fasm2net --ps7`, fasm_equiv VERDICT in each `provenance.txt`);
> - prjxray SDF (`xray_delay.py`), `GLS_MODEL=fid`;

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 99 files, 616930 bytes, cut from commit
1f250c0fe0be23b2db82bd88fde082ca746342a2; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__itercost.tar.xz` (68584 bytes, md5 63bd84aaf733b3d06308f94571ce88f3); every file's md5 in `research/data/archive/research_data__itercost.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (2): README.md second_latch/README.md 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__itercost.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 1f250c0fe0be23b2db82bd88fde082ca746342a2 research/data/itercost | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
