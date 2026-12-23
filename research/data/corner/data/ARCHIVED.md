# research/data/corner/data: archived 2026-12-23T07:07:16Z

What it was: no README.md. Its first files: dyn/binary_search.tsv dyn/branchloop.tsv dyn/brhash.tsv dyn/cmpchain.tsv dyn/collatz.tsv 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 815 files, 747725 bytes, cut from commit
1f250c0fe0be23b2db82bd88fde082ca746342a2; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__corner__data.tar.xz` (99200 bytes, md5 154ef55b48821d8dba7f19a374c98ce0); every file's md5 in `research/data/archive/research_data__corner__data.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (1): dyn_namefix/unesc.diff 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__corner__data.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 1f250c0fe0be23b2db82bd88fde082ca746342a2 research/data/corner/data | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
