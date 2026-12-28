# research/data/speed/rule/dict: archived 2026-12-23T15:02:46Z

What it was (the first lines of its README.md, which stays here):

> # rule_dict: skew.walk in the forked runs -- the profile, and an exact speed-up of its graph sync (on top of rulefast7 v3 + rulefast8_c)
> A helper of the research agent made this, 2026-12-22 09:12-13:41 UTC. Nothing in the shared tree was changed, nothing
> was committed there or filed. OLD = HEAD 2106402e04 + rulefast7_v3.patch (04acc999c5263bdf) + rulefast8_c.patch
> (08efd9786de27341), committed locally in that order (both applied cleanly); _walkc-929caf8fb0a7233a. NEW = OLD +
> rule_dict.patch (sha256 prefix 5aeb0defb96a47c4; _walkc-806f57a6e62c1fea, printed by every NEW run). Inputs: the kept
> sizer rounds in /tmp/bot/speed/rule/rounds (horner s2 x8 r1-r5, usqrt s1 x2 r1-r4, fibcall r1 / r3; routed with

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 66 files, 187197 bytes, cut from commit
8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__speed__rule__dict.tar.xz` (39252 bytes, md5 5069372453c2a0345bf3cc2598bb061f); every file's md5 in `research/data/archive/research_data__speed__rule__dict.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (1): README.md 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__speed__rule__dict.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09 research/data/speed/rule/dict | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
