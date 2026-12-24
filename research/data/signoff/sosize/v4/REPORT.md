# sosize v4 (helper sosize, 2026-12-23): saved by the main session from the helper's final message

The walk's 7074 ps is right and the re-derivation's 7007 ps is wrong. It is a bug, in the code that calls walk_derive, and a 2-line fix removes the false fail-closed. Everything is in `$SHARED/helpers/sosize/keep/v4/` (manifest md5s checked there), delivered at 16:02Z.

**Diagnosis**
- **Cause.** In `research/tools/corner_audit.py`, `rule_a_joined`, HEAD lines 1432 and 1434, the "own" and "cred" `derive()` calls pass `ro=False`. Their walks were made with `ro=True`, the default of `wk`.
  - With `ro=True`, walk_floor fills a link C node from its request pin only.
  - With `ro=False`, walk_derive re-reads the node over all its inputs, including c_next (the acknowledge).
- **History.** Those two calls came with a113v2 (0647ce6577). The request-only rule dates from c0fa65c298 (11-17). walk_derive's own docstring says the derivation must use the walk's arguments.
- **The edge and its numbers** (SLOW, launch `ulink_n33.ctl.u.u/O6`, node `ulink_n52__0_folink.ctl.u.u/O6`, level 3):
  - request pin A5: 6974 ps at level 2 + 100 ps arc = 7074 ps. This is what the walk used.
  - c_next pin A4: 6907 ps + 100 ps = 7007 ps. This is what the re-derivation took as the minimum. It arrives early because of a lap through `ulink_n54_folink`'s latch.
  - The 67 ps is the gap between those two arrivals. It is not one arc, not a MIN read against a MAX, and no floor or credit is involved.
  - At FAST the request arrives first (2999 vs 3082 ps), so FAST never failed.
- **Fail-closed was wrong here**, because the record was consistent. With the patch, a real inconsistency still fails closed.

**Patch: `derive_ro.patch`** (6+/2-, corner_audit.py only, patch file only)
- The two calls now pass `ro=True`.
- It applies at HEAD 9e9ff1bd6a. It also applies after R1's stack in order (divack_recut_noknob, racemc_sd0, a115_raw, combined_at_R1), both on HEAD and on R1's base 94f45315d6.
- It does not conflict with a115.patch. a115 is already in HEAD, and its credit derivations already pass their walk's own `ro`.

**Tests** (each fails on HEAD, passes patched, NEG fails)

| Test | HEAD | Patched | NEG |
|---|---|---|---|
| `test_derive_ro.py` (built example + source check of the calls) | FAIL | PASS 5/5 | FAIL |
| `test_derive_ro_route.sh` on the round-2 route | FAIL (1 failed closed) | PASS (0) | FAIL |

- The constructed walk reproduces the same 67 ps mechanism (1067 vs 1000 ps).
- The route test's NEG adds +67 ps at every request-only link C node in the derivations: 5 of 6 A'j rows fail closed, ucmpi2 among them.

**Before / after** (signoff_audit at both corners + signoff_joindip)

| Route | HEAD | Patched |
|---|---|---|
| lfsr_s1 round 2 | 1 failed closed | 0 failed closed; ucmpi2 dip 0, b_dip 293 ps, pass |
| lfsr_s1 shipped | dips 0 | dips 0, joindip table byte-identical |
| mul_s1 shipped | dips 0 | dips 0, joindip table byte-identical |

- The corner tables are unchanged everywhere; the patch never moves a margin.
- At HEAD every own/cred derivation had the mismatch (11 per corner on lfsr, 4 on mul). It raised only once. Where HEAD does not raise, c_next is never the minimum, so on these routes the bug showed up only as false fail-closed, never as a wrong dip.

**What the fix changes in the flow** (not asked for, cheap): I re-ran lfsr_s1's in-place build with the patched sizer. It ships in 3 rounds instead of 4, with the same sizes. The route is v1's after-route byte for byte (sdf 8d6b5610, fasm 646c0a1e, routed 6449cdd0). So both v3's extra round and its different shipped route came from this false fail-closed.

**Prediction vs outcome:**
- **Right:** it is a bug, the fix clears round 2, the shipped dips stay 0, and the rebuild gave the same routes.
- **Wrong:** I expected the derivation to be missing an input; it had one extra. I expected the fix in the record or in walk_derive; it is in the caller.

**Rebuilds.** v3's cleanup had deleted the routes, and the route cache does not keep in-place rounds, so I rebuilt both runs (toolchain.sh rc 0, npnr_a18, sha256 8eb763d9512916cd). They came out identical to v3: same round-2 message, same shipped md5s. Rebuild cost was 738 s CPU (lfsr) and 3688 s CPU (mul); walls are contended. The round-2 route is kept as `routes/lfsr_s1_r2.tar.zst` (1.8 MB) so the route test can be re-run.

**Not shown**
- One route was diagnosed, and the fix was checked only on lfsr_s1 and mul_s1.
- The source check in `test_derive_ro.py` will need updating if those variables are renamed.
- No board run and no GLS.
- The scripts in `tools/` assume my old /tmp layout.

I wrote nothing in the main tree and ran no git fetch. All my worktrees and scratch are removed and pruned.
