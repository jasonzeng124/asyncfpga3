# 4h's own A110 refusal, by fallback: compile again without 4h when the lowered file has the shape (21:01 UTC; PREPARED, not landed)

Gate (a) is landed at 261599b51f: frontend.sh fails on a cond_br to one block twice in cf_mem_interface_marked.mlir.
Under (a) alone, a 4h kernel that meets formal A110's shape fails to compile. This patch makes it fall back instead.
- When the check trips, FE_EXITMERGE=1 is set and 4h rewrote something ("given one exit" in exitmerge.txt), frontend.sh
  runs itself again with FE_EXITMERGE=0 and FE_EXITMERGE_A110 set.
- The second run writes exitmerge.txt as "fe_exitmerge: K refused after lowering: ...; compiled without step 4h
  (formal A110)". So the scans and logs see the refusal.
- The guard `-z FE_EXITMERGE_A110` means the second run cannot loop. If the shape is there without 4h, it fails as (a)
  does.
- The refusal is decided on the file that is lowered. Nothing predicts canonicalize's folds, so there is no LLVM-level
  condition to get wrong. The cost is that the whole kernel loses 4h, not just the one loop.

Files:
- fe_exitmerge_v2_a110.patch (md5 606e0855): the combined patch at HEAD 0492fbf81c, i.e. v2 (fe_exitmerge.py
  cb0e9f8f) + this fallback.
- v2_to_a110.patch (md5 e5e94957): the increment on top of v2/fe_exitmerge_v2.patch.

Measured in a worktree at 0492fbf81c + the combined patch, with Dynamatic's binaries. Logs were in
/tmp/bot/tmp/samecond/fb/ and are not kept.
| kernel | env | rc | handshake_transformed md5 | |
|---|---|---|---|---|
| gy7 (formal's source) | FE_UNROLL_N=1 FE_EXITMERGE=1 | 0 | c21041fd | = its no-4h control (c21041fd) = formal's ctl_handshake_transformed.mlir; fallback ran |
| gv1 | same | 0 | dbd7e657 | = its no-4h control; fallback ran |
| gx129 | same | 0 | 4be0406a | = its no-4h control; fallback ran |
| binary_search | FE_EXITMERGE=1 (x2) | 0 | 8bd857b7 | = exitmerge/fixtures_x2 (the loopexit_ab arm); no fallback |
| ns_search | same | 0 | 61e2ac30 | = v2/fixtures_x2 (the loopexit2_ab arm); no fallback |
| prime | same | 0 | c35d32d4 | = v2/fixtures_x2; no fallback |
| expint | same | 0 | ee0d9663 | = v2/fixtures_x2; no fallback |

So with this patch the A/B arms' circuits are unchanged, and the three counterexamples compile to exactly their
controls, which formal's RTL found to PASS.
- NEG, measured at 261599b51f with v2 and without this patch: gy7 and gv1 FAIL at the check (exitmerge README, gate a).
- NEG, measured with the check deleted: gy7 lowers into the miscompile.

Not shown:
- Forms other than x2 / FE_UNROLL_N=1 (formal's u4 / p8 scans: 0 hits).
- A farm run of the patch.
- Formal's view. A110's gate and the ONCALL questions are pending, and formal may prefer (b) or (c).
