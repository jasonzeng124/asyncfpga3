# research/data/ackscan/evidence: archived 2026-12-23T15:02:44Z

What it was: no README.md. Its first files: if_loop_3_s3_shipped/ca_0.20_ctl.txt if_loop_3_s3_shipped/ca_0.20_cut.txt if_loop_3_s3_shipped/ca_0.20_div.txt if_loop_3_s3_shipped/ca_0.31_ctl.txt if_loop_3_s3_shipped/ca_0.31_cut.txt 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 117 files, 1480020 bytes, cut from commit
8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__ackscan__evidence.tar.xz` (37588 bytes, md5 35004bf476da061145617cb8bacb5d30); every file's md5 in `research/data/archive/research_data__ackscan__evidence.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__ackscan__evidence.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09 research/data/ackscan/evidence | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
