# research/data/rcache/evidence: archived 2026-12-23T15:02:45Z

What it was: no README.md. Its first files: current_names.txt farm_repeats.txt farmcost.tsv item5_fasm2frames_profile.txt landed/H_hit_gs86/cost.tsv 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 115 files, 133616 bytes, cut from commit
8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__rcache__evidence.tar.xz` (26072 bytes, md5 394203d94c91d34e6ff5be280369b170); every file's md5 in `research/data/archive/research_data__rcache__evidence.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (1): farmcost.tsv 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__rcache__evidence.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09 research/data/rcache/evidence | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
