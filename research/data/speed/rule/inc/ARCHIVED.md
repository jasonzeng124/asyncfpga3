# research/data/speed/rule/inc: archived 2026-12-23T15:02:47Z

What it was (the first lines of its README.md, which stays here):

> # rule_inc: the rule incremental across sizer rounds (owner 2026-12-21 21:20 / 2026-12-22 01:20 UTC, "the rule out of Python and incremental across sizer rounds")
> A helper of the research agent (NAME=rule_inc) made this, 2026-12-22 03:07-04:35 UTC, on top of rulefast7 v3
> (research/data/speed/rule/README.md). Nothing in the tree was changed and nothing was adopted. Trees: OLD = HEAD
> a2c78c3d83 + rulefast7_v3.patch (rule code identical at 7df5a771a7), NEW = OLD + rule_inc.patch. No route was built: the
> inputs are the sizer rounds the rule helper kept in /tmp/bot/speed/rule/rounds/ (horner s2 x8 r1-r5, usqrt s1 x2 r1-r4,
> fibcall r1 / r3; their xray.sdf / routed.json / sizes.vh as size_step.sh hands them to corner_audit), so no nextpnr ran

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 52 files, 503372 bytes, cut from commit
8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__speed__rule__inc.tar.xz` (38032 bytes, md5 2c84be51e77d7fd2b3c63554e5c3f00d); every file's md5 in `research/data/archive/research_data__speed__rule__inc.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (2): README.md REPORT.md 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__speed__rule__inc.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09 research/data/speed/rule/inc | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
