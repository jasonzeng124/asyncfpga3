# research/data/speed/rule/walk: archived 2026-12-23T15:02:47Z

What it was (the first lines of its README.md, which stays here):

> # rule_walk: tighten.walk's longest walks without re-expansions (on top of rulefast7 v3 + rulefast8_c)
> A helper of the research agent made this, 2026-12-22 05:12-08:19 UTC (brief: $SHARED/helpers/rule_walk/BRIEF.txt; owner's
> speed item, PROGRAM 2026-12-21 21:20 / 22:37). Nothing in the shared tree was changed, nothing was committed or filed.
> No route was built for the checks below (inputs: the kept sizer rounds in /tmp/bot/speed/rule/rounds, routed with
> npnr_a18 8eb763d9512916cd per ../README.md); the local farm task rebuilt one route with npnr_a18 8eb763d9512916cd,
> toolchain.sh passing.

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 54 files, 120008 bytes, cut from commit
8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__speed__rule__walk.tar.xz` (30104 bytes, md5 000ba0e9ec0b5c4cc628ff8a02c404d5); every file's md5 in `research/data/archive/research_data__speed__rule__walk.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (1): README.md 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__speed__rule__walk.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09 research/data/speed/rule/walk | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
