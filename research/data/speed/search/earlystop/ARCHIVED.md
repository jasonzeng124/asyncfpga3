# research/data/speed/search/earlystop: archived 2026-12-23T15:02:43Z

What it was (the first lines of its README.md, which stays here):

> # earlystop: stop a generator GLS run at its first failing batch / first wrong call (helper earlystop, 2026-12-22)
> On top of the held chain (gensim_switch, repin, gen_vcd v2, gen_annot, gen_annot_repin, applied in that order with
> `git apply --index` at eb80b68bc0): earlystop.patch (research/data/speed/held/earlystop/earlystop.patch). Nothing filed.
> Toolchain: nextpnr npnr_a18 8eb763d9512916cd for every ours run (toolchain.sh OK); Dynamatic image 6e5d224472232d5d.
> No new route: every route is a recorded one, rebuilt byte for byte where needed (digitsum s4: sdf = the spec's);
> sections 3a, 3b name them.

Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): 180 files, 204410 bytes, cut from commit
8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09; the row is in research/data/ARCHIVE.tsv.

- Tar: `research/data/archive/research_data__speed__search__earlystop.tar.xz` (31176 bytes, md5 a74e24e238dbb70c0e5c2a2b0d8aacfb); every file's md5 in `research/data/archive/research_data__speed__search__earlystop.tar.xz.md5`.
- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's.
- Kept in git (2): README.md REPORT.md 

Restore (into a scratch folder if you only need to read it; do not commit the restored files):

```
tar -xJf research/data/archive/research_data__speed__search__earlystop.tar.xz -C "$(git rev-parse --show-toplevel)"                    # from the archive
git archive 8ed08fa81c0e6528dfc9e182f0cecbc4aa9cfe09 research/data/speed/search/earlystop | tar -x -C "$(git rev-parse --show-toplevel)"   # from git history
```
