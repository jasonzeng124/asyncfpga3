# research/data/speed/over15: archived 2026-12-23T15:02:49Z

What it was (the first lines of its README.md, which stays here):

> # Helper over15: the two kernels over 1.5x (quadrec, varshift), 2026-12-23
> The main session saved this from the helper's final message (the harness refused a REPORT.md). Read diagnosis.md
> first; MANIFEST.txt has the md5s. Paths to the scratch pool were replaced by $SHARED after the copy.
> Everything here is simulation or static timing, not the board. Ours: the shipped routes, npnr_a18 8eb763d9512916cd
> (toolchain.sh ok). Dynamatic: npnr_a21 e5015ac1c00ecc25.
> ## What was run

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 33 files, 399228 bytes, cut from commit
8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__speed__over15.tar.xz` (52768 bytes, md5 a3d9b7d232535a17933f7ef5e89bae54); every file's md5 in `research/data/archive/research_data__speed__over15.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (2): README.md diagnosis.md 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__speed__over15.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09 research/data/speed/over15 | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
