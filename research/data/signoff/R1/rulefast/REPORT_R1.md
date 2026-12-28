combined_at_a3cb.patch is exact on R1's stacked tree: R1 and R1 + my patch give the same output on all 5 routes, in every mode run. The ack cut fired on both divider routes, and both controls failed as they should. It did not apply cleanly, so the re-cut is `combined_at_R1.patch`.

- **Conflict:** one hunk failed, my `_OUTS`/`_outs_under` insertion in `corner_audit.py`. On R1 the ack-cut block now sits between `gap_triage` and `rule_a_from_link`, and `rule_a_from_link` gained `hrows=None`. I put the same 16 lines just before the new `def rule_a_from_link`. Its added and removed lines are byte-identical to combined_at_a3cb's; only context moved. It passes `git apply --check` on R1.
- **Exactness:** every output file plus stdout was compared, normalised as in EXACTNESS.txt.
  - binary_search, mul_example, memsum s1: SAME in modes S, J and K.
  - if_loop_3 s1: SAME in S, J and K.
  - prime s1: SAME in S and J; I did not run K.
  - The only exception is the `CA_DEBUG_FOREIGN` file. Two bands and their forked workers append to it at once, so its line order varies run to run. It is the same once sorted.
- **Divider routes:** no cached route has the new uhold, so I rebuilt if_loop_3 s1 and prime s1 with R1's code (the LUT5/LUT6 halves share one site). They are not the shipped routes (if_loop_3 sdf 76ae595b, not 04844af4; prime cce83a25, not 8a83762f) and I used them untrimmed.
- **The cut fired:**
  - On if_loop_3 it cut 184 times, at umux3 via ulink_n30, into `udivsi0.uhold$LUT5`. That cut decides a reported line: umux3 "155 ps left".
  - On prime all three cut paths ran: 142 site cuts, 30 in the `skew.walk` wrapper (which bypasses the memo) and 142 in the `walk_floor` wrapper.
  - Prime's cuts don't affect any reported row, so I added an md5 of each cut walk's full result to both arms. All 172 digests (122 distinct) match.
- **Negative controls, all DIFFERENT:**
  - +1 ps on one RAM clock arc (binary_search, mode S): rule B, rule C and the Ch bound each move by 1 ps.
  - +1 ps on the launch arcs of every cut graph (if_loop_3): umux3 goes from 155 to 154 ps left.
  - The same defect on prime differs only in the debug file, and with the digests all 172 differ.
- **CPU** (new/old, user+sys, on CPUs 16-18 shared with kwin_hr and my own builds):

  | Mode | Routes | Mean | Range | if_loop_3 | prime |
  |---|---|---|---|---|---|
  | S | 5 | 0.60 | 0.44–0.73 | 0.44 | 0.51 |
  | J | 5 | 0.78 | 0.46–1.00 | 0.46 | 0.48 |
  | K | 4 | 0.68 | 0.38–0.84 | 0.38 | — |

  J on the three small routes stays about 1.0. Peak memory is within 4% of the old code (max 3.2 GB).

The toolchain check passed first, and every route used npnr_a18 (8eb763d9512916cd). Not covered: one seed per kernel, no signoff tests, and no rebuild inside nextpnr from the patched tree. All worktrees are removed and pruned. I wrote nothing to the shared rcache.

Everything is in `$SHARED/helpers/rulefast/keep/R1/`, and its md5s are appended to `keep/MANIFEST.txt`. I kept the two rebuilt divider routes in `$SHARED/helpers/rulefast/routes_R1/` so the ixrow v2 pass can skip the rebuilds.

Files are in `$SHARED/helpers/rulefast/keep/R1/`:
- `PREDICTION_R1.txt`
- `EXACTNESS_R1.txt`
- `combined_at_R1.patch`
- `cpu_r1.txt`
- `trees_md5.txt`
- `exact/`, `neg/`, `digest/`, `routes/`, `scripts/`
