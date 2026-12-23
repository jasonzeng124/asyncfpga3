# store3 round 3 APPLIED by the main session, 12-23 19:13Z

- Ran archive_list3.txt's TIER B lines (10 folders), then TIER C (13 unroll8 folders, store2's amendment: no u8b_t13 /
  u8b_t18, -k u8b_t8; unroll8/local took its tier C line, not C2alt) at 58b4e40459, one at a time with
  /tmp/bot/tmp/arch3/run.sh: each command printed VERIFIED; its printed `git rm` / `git add` were run; the staged
  deletion count equalled the script's "expect N" every time (tierB.log, tierC.log).
- Removed: tier B 711 (= store3's count), tier C 2,215 (= store3's count): 2,926 tracked files out of git; 23 stubs
  (ARCHIVED.md), 23 .tar.xz + .md5 lists in research/data/archive/, 23 ARCHIVE.tsv rows.
- Restore check here: unroll8/farm/t12's tar extracted vs `git archive HEAD` of the folder: diff -r rc 0; one byte
  appended: rc 1. store3 restored 5 more (rc 0, NEG rc 1).
- NOT applied: HELD (divack3/evidence: divack4 reads it tonight; static/holdcensus2: FOR-NPNR.md:785 and npnr's
  ref_hold.sh), TIER C2 (after the v34 wave has the lfsrfind u8 routes: 226 more files), OTHER (sosize/sofast 919,
  signoff/icap 204, speed/gen/stage5 441: a later round).
- PROGRAM 5 item 1: rounds 1 + 2 + 3 = 4,525 + 2,926 = 7,451 files out of git.
