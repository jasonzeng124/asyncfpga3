# research/data/speed/held/gen_annot: archived 2026-12-23T15:02:49Z

What it was: no README.md. Its first files: MANIFEST_helper.txt REPORT.md annot/README.md annot/evidence/census.txt annot/evidence/e2e.txt 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 34 files, 389900 bytes, cut from commit
8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__speed__held__gen_annot.tar.xz` (50092 bytes, md5 19207c25b2dc3b9e72fab290718e579e); every file's md5 in `research/data/archive/research_data__speed__held__gen_annot.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (2): REPORT.md switch_README_landing.md 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__speed__held__gen_annot.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09 research/data/speed/held/gen_annot | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
