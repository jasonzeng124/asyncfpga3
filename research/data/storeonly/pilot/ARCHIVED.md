# research/data/storeonly/pilot: archived 2026-12-23T15:02:43Z

What it was: no README.md. Its first files: t1/auto/su/ca_0.txt t1/auto/su/ca_0_0.20.txt t1/auto/su/ca_0_0.31.txt t1/auto/su/ca_0t1.txt t1/auto/su/ca_0t1_0.20.txt 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 183 files, 355840 bytes, cut from commit
8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__storeonly__pilot.tar.xz` (17944 bytes, md5 4bbacab78d42e2ecc99dd341e661ccdc); every file's md5 in `research/data/archive/research_data__storeonly__pilot.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__storeonly__pilot.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09 research/data/storeonly/pilot | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
