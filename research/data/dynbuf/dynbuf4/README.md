# dynbuf4: edn_fir's fpl22 rows (dynbuf_edn22), the fasm2net lost arc, and every failed f20 / f22 row classified (helper dynbuf4, 2026-12-23)

The main session saved this report from the helper's final message (there is no REPORT.md). MANIFEST.txt lists the
helper's keep/. data/front_milp_manifest.sha256 (8.8 MB) is not copied; its md5 is in data/.
All routed numbers come from npnr_a21 e5015ac1c00ecc25, and each is a single route.

## Task A: dynbuf_edn22 (FILED 12-23 by main; 20 rows, time=15)
- dynbuf4_edn22_data.patch and dynbuf4_mkreq_supp.patch landed with the request: routes_edn22.tsv, header_supp.txt,
  fronts_manifest gains 936 lines and loses none.
- routes_{f20,f22,alt,ompb}.tsv are cmp-identical (constraint_check.txt).
- dynbuf4's own collect_cols rebase (dynbuf4_dynsta_collect_cols_rebase.patch, md5 dd0144ed81ae once landed) was NOT
  used. Main's re-cut at 3b2977bb53 (set md5 79eab0fba0d5) is in.
- Main's start-test at 5b6a08845e (starttest_main/): row 15 OK, row 4 OK with GLS PASS at P / FAIL at P/2, both ctl
  ok / ok. Both are the same routes (fasm md5) as dynbuf4's runs.

## Task B: the "lost cell arcs" GLS gate is a fasm2net decoder bug
- dynbuf4_fasm2net_constlut.patch (cells/gls/fid/fasm2net.py, plus test research/tools/dynsil/test_fasm2net_constlut.sh)
  fixes it:
  - The test FAILS at HEAD and PASSES patched, on 4 rebuilt rows (one per form). All three NEGs still refuse.
  - On those 4 rows the patched GLS PASSes at P and FAILs at P/2 and P/4. At P/4, f22b 137 gave a plumbing ERROR.
- Signature (0 nocell / N lost, EQUIVALENT) on 42 of 1935 routed rows. Per row this is inferred from logs; it is
  verified only on the 4 rebuilds.
- NOT LANDED yet: cells/gls is a memo key and our own GLS uses fasm2net. Main's call is to land it only after showing
  what it does on our routes.

## Classification of every failed row (classify/classify_rows.txt)
Neither judge causes these: HEAD's judge38 already gives FAIL on all of them, and ctlfix's gives the same verdict.

| group | rows | verdict | what happens |
|---|---|---|---|
| A | f22c 342, 347, 462, 531; f20b 204, 205, 220; f20c 489 | real fail at P | RAMB18 address setup is violated at the STA's own critical pin: the GLS needs 4-29 ps more than sta_meas (122 ps on f20c 489), and P has 0.4-7 ps of room. 8 of the 119 rows whose STA endpoint is a RAMB18 address pin fail this way. The period rule is short, not the GLS. Cause of the gap not found. |
| B | f22d 652, 663, 667, 672; f20d 572, 573 (video_filter x2 front_v22) | real fail at any period | Hold on port B's data pin (DIB): data changes 647-652 ps after the write edge, against prjxray's WRITE_FIRST hold of 667 ps. Every wrong element is a word the RAMB18 model poisoned. f22d 672 rebuilt: same route; it fails identically at P, 1.5P, 2P and 4P. |
| ? | f22c 321 | unknown | A valid wrong value, with no x and no timing message. Needs a rebuild. |
| lost arc | f22c 405, 492, 501, 511; f22d 552, 666, 681, 693, 711, 712; f20b 123, 186, 249, 263, 270; f20c 436; f20d 576, 580, 582, 607 | harness | Task B's decoder bug (by signature). |

## video_filter
- The failure is the port-B store-data hold in OUR wrapper's BRAM mode, not the lost arc and not Dynamatic at its STA
  clock.
- WRITE_FIRST (both wrappers use it) has prjxray hold 667 ps. The hold check fails on a RAMB18 data pin on all 27
  video_filter rows: 22 MILP / ompb on port B, 5 on-merges on port A.
- 15 rows still pass the GLS at P and both controls.
- Untested option: put the write-only port B in READ_FIRST (prjxray hold 405 ps). That touches the frozen bd_mem2p.v
  unless the wrapper can set the mode without it.
- Under the A4-5 policy (12-23): check the BRAM write mode and the datasheet value before calling a hold FAIL real, and
  charge ours the same values.

## Mistakes the helper reported
- A dry run of stage2 wrote 936 files into $SHARED/dyn38/front_milp. They have the same content as the real staging, and
  the old manifest still checks rc 0.
- One `git apply --check` ran inside /tmp/bot/repo. It failed on paths and changed nothing.
