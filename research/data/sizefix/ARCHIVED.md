# research/data/sizefix: archived 2026-12-23T07:07:29Z

What it was (the first lines of its README.md, which stays here):

> # The sizer fix (unroll_collatz lead 1; owner 2026-12-04 19:00: "the sizer fix goes on beside it")
> **The cause** (research/data/unroll_collatz/README.md, "What holds the chain"):
> - Step 2 of corner_audit.py's CA_SIZERULE proposal is a greedy shrink, longest line first. It prices each element it
>   takes off a line at a constraint's slope (the rule's nominal one, or what the line's zeroed-sensitivity run saw), from
>   the line's length down, and stops at the first element a constraint's budget cannot pay for.
> - A constraint whose latest input arrives another way is flat over the whole range the shrink works in. It moves only

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 24 files, 45548 bytes, cut from commit
1f250c0fe0be23b2db82bd88fde082ca746342a2; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__sizefix.tar.xz` (11144 bytes, md5 964d536982266bc60751042716e104b8); every file's md5 in `research/data/archive/research_data__sizefix.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (3): README.md reach_v20_rows.tsv suite61_rows.tsv 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__sizefix.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 1f250c0fe0be23b2db82bd88fde082ca746342a2 research/data/sizefix | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
