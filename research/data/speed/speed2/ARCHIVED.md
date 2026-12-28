# research/data/speed/speed2: archived 2026-12-23T15:02:42Z

What it was: no README.md. Its first files: MANIFEST.txt PREDICTION.txt REPORT.md profile.tsv profile_bykind.txt 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 195 files, 426870 bytes, cut from commit
8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__speed__speed2.tar.xz` (37048 bytes, md5 aa1d5cccbc580bf80a1b95daa88feff9); every file's md5 in `research/data/archive/research_data__speed__speed2.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (4): REPORT.md profile.tsv restamp_fix.txt restamp_list.txt 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__speed__speed2.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09 research/data/speed/speed2 | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
