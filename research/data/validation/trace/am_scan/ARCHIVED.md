# research/data/validation/trace/am_scan: archived 2026-12-23T15:02:42Z

What it was: no README.md. Its first files: MANIFEST.txt REPORT.md am_kernels.tsv am_lines.tsv.gz am_routes.tsv 

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 204 files, 2930133 bytes, cut from commit
8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__validation__trace__am_scan.tar.xz` (376656 bytes, md5 de709d74896c784085faf677fc28efcd); every file's md5 in `research/data/archive/research_data__validation__trace__am_scan.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (10): REPORT.md am_kernels.tsv am_routes.tsv am_rows_full.tsv arms.tsv divmux.tsv fix_lines.tsv nom_compare.tsv routes.tsv uack_lines.tsv 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__validation__trace__am_scan.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09 research/data/validation/trace/am_scan | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
