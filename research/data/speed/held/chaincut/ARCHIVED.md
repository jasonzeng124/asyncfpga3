# research/data/speed/held/chaincut: archived 2026-12-23T15:02:29Z

What it was: no README.md. Its first files: apply_check.txt evidence/annot_negfinal_recut.txt evidence/dg_heldhunk_contrast.txt evidence/e2e/dg_a136.out evidence/e2e/dg_a136.time 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 297 files, 1810690 bytes, cut from commit
8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__speed__held__chaincut.tar.xz` (162900 bytes, md5 f7d854109c4088e146567bbe72c6abd6); every file's md5 in `research/data/archive/research_data__speed__held__chaincut.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__speed__held__chaincut.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09 research/data/speed/held/chaincut | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
