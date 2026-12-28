# store2: research/data campaign archive list, round 2 (PROGRAM.md section 5 item 1)

Written 2026-12-23T15:00:44Z by helper store2. Nothing committed. The main tree was not touched; all work was done in
/tmp/bot/tmp/wt_store2, a sparse worktree detached at 8e9feae83f, which is now removed.

## Result
- archive_list.txt: 54 folders in 3 tiers, each with the exact archive_campaign.sh command line. All 54 dry runs
  returned rc=0 and printed the script's own VERIFIED line.

| tier | folders | tracked files | removed | net (tars in git) |
|---|---|---|---|---|
| A: finished, nothing reads them | 27 | 2,912 | 2,856 | 2,775 |
| B: finished outputs of an active or held campaign | 12 | 791 | 776 | 740 |
| C: conditional (unroll8 task dirs; readers' files kept) | 15 | 2,578 | 2,442 | 2,397 |
| A+B | 39 | 3,703 | 3,632 | 3,515 |
| A+B+C | 54 | 6,281 | 6,074 | 5,912 |

- "Net" is removed - 3 per folder: the stub, the tar and the .md5 stay in git with the default -o. With -o set to a
  pool dir it is removed - 1. The 54 xz files total 2,212,560 bytes (largest: am_scan, 376,644 B).
- Whether the 5,000 target is met depends on how it is counted:
  - This round alone reaches 5,000 only with tier C (6,074 removed).
  - Adding round 1's 1,669 files, A+B gives 5,301.
- left_out.txt: every folder I checked and rejected, with what reads it.

## Method
1. Reader set.
   - Literal `data/...` paths: git grep -o over HEAD outside research/data, and inside research/data (scripts,
     READMEs, drafts).
   - Peers, fetched in my worktree: origin/claude/{audit,formal,npnr}, the whole branch. For cluster, only its
     README and results/*/status.txt.
   - CLAUDE.md, PROGRAM.md, every README, BOARD-QUEUE.md, SIM-VS-BOARD and FOR-*.md.
   - audit's fixture list (origin/claude/audit:audit/t268/m3/em_fixtures.txt).
2. In-flight requests. 19 had a status other than done on origin/claude/cluster at about 14:20Z (dynbuf_alta/altb/
   f20a-d/f22a-d/milp_edn/ompb, fofall_a2/a8/a8l, kwin_ship_cpl, kwin_ship_x8r, sm_u8s1_hr, val_dyn_pr3).
   - I walked their static calls (readscan.py's method), together with every requests_NOT_FILED draft in the tree:
     199 scripts reached.
   - Every research/data path those scripts use counts as in use.
3. Per candidate folder, all of the following:
   - full-path greps;
   - folder-name greps;
   - greps for basenames that are unique in the repo (length 8 or more) across code, docs, drafts, in-flight scripts
     and peers;
   - patch bodies (held or unlanded patches that cite a folder as evidence);
   - code comments (files they cite are kept with -k).
   The per-folder evidence is in archive_list.txt and keep/evidence.tsv.
4. Tiers.
   - A: the campaign is finished and nothing reads it.
   - B: nothing reads the folder, but its parent campaign is still open. These are outputs only; your call.
   - C: live tools read files in it. Those files are kept with -k, and the tools' output was checked identical before
     and after (see below).

## Checks run
- Dry runs. All 54 commands were run in the worktree exactly as listed: rc=0 each, 162 s in total on one CPU
  share, 6 s at most.
  - The script's VERIFIED line covers: members = git ls-files, md5 = working tree, blob ids = HEAD tree, exec bits.
- Restore round-trips on 5 folders: the tar extracted and `diff -r` against `git archive HEAD <folder>` gave rc=0 for:
  - unroll_collatz (457 files)
  - kwin/evidence (253)
  - unroll8/local (1,396)
  - suite/farm (41)
  - storeonly/pilot (183)
  - Negative control: appending 1 byte to one extracted file gives diff rc=1; restoring it gives rc=0.
- Tier C reader test.
  - Readers run before and after deleting every non-kept file of unroll8/local, the 12 farm task dirs, dyn_local
    and dyn_farm:
    - suite/pin_spec.py on 35 specs (unroll8/specs, kwin/cpl/specs, suite/board/u8s1);
    - static/mk_dyn_routes.py;
    - static/dyn_sta_check.py;
    - headline38/assemble_u8m.sh (through collect38.sh).
  - Result: output identical in every case. The only difference was the timestamp line of the two u8m tables.
  - Negative controls: deleting local/t1/task.txt, local/t1/result.txt and one dyn_local edge.txt made pin_spec,
    assemble_u8m and mk_dyn_routes differ.
- Re-check at claude/research 8cce4be25e (4 commits after my base):
  - No listed folder changed. dynbuf_altr, newly filed, reads a subset of dynbuf_alta's paths.
  - Peers re-fetched: audit 26e6af1935, npnr eda52d83d4, formal unchanged. Their new lines cite no listed folder.
  - Two changes came from that commit:
    - speed/speed2 now keeps restamp_fix.txt and restamp_list.txt, because ONCALL/audit.md check A2 cites
      speed/speed2/restamp_*.txt. Its dry run was redone: VERIFIED, kept 4.
    - v31/specs was DROPPED from tier C: signoff/R1/rulefast scripts (chainR1a/c, rescue_il3) now read
      v31/specs/x2/if_loop_3_s1*.

## Applying it (main session)
- Run the commands from archive_list.txt in order, at the repo top on claude/research.
  - Each command re-verifies against the HEAD of the moment and prints its own `git rm` / `git add` lines and an
    "expect N" count.
  - A folder that changed after 8cce4be25e is still verified correctly, but re-read its evidence before archiving it.
- Tier C condition. Apply it only if you accept two consequences:
  - mk_board_specs.py can no longer rebuild a board spec from unroll8/local or farm task dirs without extracting the
    tar first.
  - lfsrfind s2-s4 x8 (local/u8b_t8, farm/u8b_t13, farm/u8b_t18) PASS but have no board spec yet.
  If you want those specs, make them first, or protect the three dirs: drop the farm/u8b_t13 and farm/u8b_t18
  commands, and add `-k u8b_t8` to the unroll8/local command. -k with a dir keeps the whole dir; dry run at 15:01Z:
  VERIFIED, kept 121. Tier C then removes 2,216 files, and A+B+C removes 5,848.
- Tier C, if applied, could go to the pool with -o, which saves 2 git files per folder.

## Not checked
- origin/claude/cluster beyond its README and status files: a full git grep of 1.33M files was not done. A farm task
  script that reaches into research/data by a path built at run time would not be seen.
- Paths built at run time beyond the static call walk and the literal, folder-name and unique-basename greps.
  Short or generic basenames (for example table.tsv, result.txt) were not grepped individually.
- research/JOURNAL.md and PROGRAM-HISTORY.md (excluded on purpose: they cite history, not readers), and peers' stale
  copies of research/.
- No rebuild or GLS. mk_board_specs.py was not run after archiving.
- Requests filed after about 15:00Z.

## Files
- archive_list.txt, left_out.txt, MANIFEST.txt
- keep/: the -k argument lists for unroll8, and the tables behind the list (rows, evidence, xz sizes, request states,
  call-walk reach)
- keep/scratch.tar.xz: dry-run logs, per-folder reference reports, reader before/after outputs
