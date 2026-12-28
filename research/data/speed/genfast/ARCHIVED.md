# research/data/speed/genfast: archived 2026-12-23T15:02:46Z

What it was (the first lines of its README.md, which stays here):

> # genfast: where a draw's and a rung's CPU goes, and three changes that remove most of it
> Helper genfast, 2026-12-23. PROGRAM.md 23:16 UTC, item 5 (Speed-ups), bullets 1-2. Bar: PROGRAM 22:25 UTC (the same
> verdicts, cycle counts, latency sums and edges; the negative controls stay). Base f0de91b978. HEAD 351bcd89f8 changes
> nothing under research/data/speed/gen, research/tools/eventgraph, research/tools/dyn38*, or cells/gls. Toolchain:
> `TC=$SHARED/research_tc/npnr_a18 cells/verify/toolchain.sh` PASS (nextpnr 8eb763d9512916cd). Nothing was routed here.
> Every route is an existing route from another helper's run (evidence/routes.tsv gives each one's source), so this README

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 63 files, 203344 bytes, cut from commit
8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__speed__genfast.tar.xz` (42776 bytes, md5 15d338758b83abfce5d872b75bb8057c); every file's md5 in `research/data/archive/research_data__speed__genfast.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (2): README.md genfast_repin.patch 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__speed__genfast.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09 research/data/speed/genfast | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
