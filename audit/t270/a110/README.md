# Audit T270, helper a110: ONCALL item 1 (formal A110; samecond gate (a); fallback (d)) -- FINAL

Checkouts read, never edited: research 4e068edbed (bdc/samecond_check.py md5 5c174bad, bdc/frontend.sh), formal 62246e3c9d.

Dynamatic is PRESENT on this node: /home/afpga/dynamatic has dynamatic-opt, source-rewriter, translate-llvm-to-std,
clang-18, opt, both plugins and the clang headers. Every path frontend.sh uses resolves (tools_found.txt). Dynamatic's
SOURCES are not here (only include/dynamatic/Conversion/CfToHandshake.h). So I tested the lowering as a black box:
dynamatic-opt run on hand-made MLIR, plus full frontend runs.

## Trees (copies under this dir; `dynamatic` is a symlink to /home/afpga/dynamatic)
- tree_landed: research HEAD's bdc/ and kernels/, plus gy7 / gv1 / gx129 from formal's out/.
- tree_a110: tree_landed + fe_exitmerge_v2_a110.patch (md5 606e0855). It applies clean with `patch -p1`.
- tree_v2: tree_a110 with v2_to_a110.patch reversed. This is v2 + the landed gate (a).
- tree_neg: tree_v2 with the samecond_check.py call deleted (the NEG).
- tree_a110u1: a copy of tree_a110, used for the FE_UNROLL_N=1 census.

## What the miscompile really needs (lower/)
- The trigger is a cf.cond_br whose two successors are the SAME block AND at least one argument position DIFFERS.
- gy7 (lower/gy7_handshake.mlir): each differing argument is wired from a cond_br TRUE output on both mux inputs. The
  argument that is equal on both edges (%4) is wired right. lower/muxside.py flags a mux input whose true/false side
  differs from the control_merge input at the same position: gy7 has 2 hits.
- Same target with ALL-EQUAL arguments: wired right (v_equal_args.hs.mlir, 0 hits). Same target with NO arguments:
  wired right (v_noargs.hs.mlir). --canonicalize folds both into a cf.br (v_*.canon.mlir). It keeps the
  differing-argument form only when the target has another predecessor (gy7_marked.canon.mlir).
- cf.switch: lower-cf-to-handshake REJECTS every cf.switch, with or without duplicate destinations (rc 1,
  v_switch*.err). It is a loud failure, not a miscompile.
- The two-hop form (cond_br -> passthrough block -> same target, i.e. formal's edge split) lowers right (v_split.hs.mlir,
  0 hits). The check passes it (rc 0).

## Answers
| # | question | verdict | evidence | note |
|---|---|---|---|---|
| a1 | Is the check complete for the miscompile's real condition? | CONFIRMED | lower/, checker/run_cases.out | The check flags every same-target cond_br. That is a superset of the real condition (same target plus a differing argument). It caught every printable form: gy7's line, ^bb10, the generic form, weights, tabs, CRLF, nested regions. ^bb1 vs ^bb10 is read right. Successors on another line give exit 2, so the frontend fails closed. cf.switch is ignored, but the lowering rejects every switch anyway. No form of the real condition is missed. |
| a2 | Can it false-fire? | CONFIRMED, harmless | checker/run_cases.out, checker/fixtures_scan.out | It over-fires on equal-argument and no-argument same-target branches. Those lower correctly, but canonicalize removes them before the check, so they never reach it. It gives exit 1 or 2 on text dynamatic-opt never prints: a comment on the line, a ^bb inside a string, custom labels like ^bb1.a, invalid UTF-8 (a Python crash, which also exits 1). The 111 committed fixtures all give rc 0 (300 cond_br, 600 labels). |
| a3 | Is cf_mem_interface_marked.mlir the exact input to lowering? | CONFIRMED | frontend.sh 386-401; lower/fixtures_muxside.out; flow/census_summary.txt | --mark-memory-interfaces (or force-mc) writes that file, and --lower-cf-to-handshake reads the same file. No pass runs in between. The lowered outputs agree: the wrong-side mux signature is in 0 of the 111 fixtures' handshake.mlir (820 muxes) and in 0 of 369 census builds. It is in all 3 counterexamples. |
| a4 | Can the NEG (check deleted -> gy7 lowers with rc 0) fail? | CONFIRMED that it holds, with one condition | flow/matrix.out | With the check deleted, gy7, gv1 and gx129 all lower with rc 0 into the miscompile (2 wrong-side mux inputs each). gy7's output is byte-identical to formal's failing file (49c7575e). The condition: it needs FE_UNROLL_N=1. At the default x2, step 4h rewrites nothing in these 3 kernels, so there is no shape and the NEG would show nothing. rc 0 alone proves nothing. The wrong wiring (formal's RTL, my mux signature) is what proves the miscompile. |
| d1 | Is the re-exec safe? | CONFIRMED, 2 minor caveats | reexec/harness.out, reexec/harness2.out | Tested from another cwd with a relative path (T1), through a symlinked tree (T3), and in a path with spaces (T2b). All gave rc 0 and c21041fd. Plain spaces already break Dynamatic's pass-option parser at step 7, in landed code too, so T2b needed a stub. Env reaches the child: the child sees FE_UNROLL_N=1, FE_EXITMERGE=0 and FE_EXITMERGE_A110 (T10). Second trip (T5, stub injects in every run): exactly 2 starts, the child fails with gate (a)'s message, the parent exits 1, no loop. Trip with 4h on but nothing rewritten (T6), or with 4h off (T7): fails at once, no re-exec. set -e passes the child's rc up. Caveat 1 (T4b): if bdc/frontend.sh is itself a symlink into ANOTHER tree, readlink -f sends the child to that tree's build/. Then rc is 0, but the caller's comp/ has no handshake_transformed.mlir. No research script does this. Caveat 2 (T11): a 4h negative control (FE_EXITMERGE_NEG) on a kernel that trips quietly becomes the control (rc 0, c21041fd). Nits: a stale exported FE_EXITMERGE_A110 blocks the fallback (T8) or writes a false "refused" line (T9). The message says "refused after lowering", but the check runs BEFORE lowering. |
| d2 | Is "byte-identical to the no-4h control" on gy7 / gv1 / gx129 the right acceptance test? | CONFIRMED as necessary; OVERSTATED as complete | flow/matrix.out, flow/census_summary.txt | I reproduced research's table exactly: gy7 c21041fd, gv1 dbd7e657, gx129 4be0406a, each equal to its no-4h control. Formal's ctl file is also c21041fd. The whole comp/ dir is equal except exitmerge.txt and a temp-path ModuleID line. The 4 A/B kernels are unchanged (8bd857b7, 61e2ac30, c35d32d4, ee0d9663). This is the right test for "the fallback is the control, which formal's RTL passed". But it covers only FE_UNROLL_N=1 and only the success path. It does not exercise a second trip, or the other re-execs combined with this one. My census adds that the patch changes nothing where nothing trips: 125 kernels with FE_EXITMERGE=1 at x2, a110 = v2 byte for byte on 125 / 125. At x2 and at u1: 0 trips, 0 fallbacks (2 kernels fail at translate-llvm-to-std in every tree, as in research's own scan). |
| d3 | Is whole-kernel fallback the right refusal? | CONFIRMED as a safe choice; finer options exist | flow/census_summary.txt; formal out/split_check.txt | The fallback gives exactly the pre-4h circuit, which is known-good. It is decided on the lowered file, so it predicts nothing. Its cost is zero today: 0 trips in 125 kernels at x2 and at u1, and formal found 0 at u4 / p8. Only generated kernels trip (about 1 in 120). Finer options would keep 4h. Formal's edge split after mark-memory-interfaces made gy7 / gv1 / gx129 PASS with 4h kept. A per-loop refusal would need a map from MLIR back to the LLVM loop. Either one needs its own checking. Not worth it at this frequency. |

Also confirmed: the ONCALL claim "our fixtures: 0 such branches" (111 / 111 committed fixtures; plus 125 kernels with 4h).
Not tested (outside (d)): the older re-execs (FE_UNROLL_MEMOK / FE_PRED_STORE) run `bash "$0"` after the `cd`. Read
statically, a relative $0 can then point to the wrong place. The A110 child gets an absolute $SELF, so any re-exec
nested inside it is fine.

## Files
- tools_found.txt: the Dynamatic tool listing.
- checker/: make_cases.py (35 adversarial inputs in cases/, truth in expect.tsv), run_cases.sh -> run_cases.out;
  fixtures_scan.out (111 fixtures); samecond_check.landed.py (copy, md5 5c174bad).
- lower/: hand-made MLIR variants, their lowered (.hs.mlir), canonicalized (.canon.mlir) and error (.err) outputs;
  muxside.py (the wrong-side mux signature); fixtures_muxside.out.
- flow/: run_one.sh, matrix.sh -> matrix.out (neg / v2 / a110 / ctl / ctlL for 3 kernels at u1 and x2, plus 4 A/B
  kernels); out/<label>_<kernel>/ = comp dirs and logs. census_one.sh -> census_all.tsv, census_summary.txt (125 kernels
  x {a110 x2, v2 x2, a110 u1}); census/<config>/<kernel>/ = logs, exitmerge.txt, marked file.
- reexec/: frontend.landed.sh (copy), stubdyn/ (dynamatic-opt wrapper that injects a same-target line with
  A110_INJECT=1 and logs each call's env), stubdyn_sp/ (passes a space-free source path), harness.sh -> harness.out
  (T1-T11), harness2.sh -> harness2.out (T2b, T4b), logs/.
