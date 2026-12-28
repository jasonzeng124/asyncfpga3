# divack3 helper REPORT

- FINDING 5 (15:36): CA_SCALE_EXACT SET case end to end: stand-in (il3 s1 route, udivsi0 line x0.9508, A -51 at 0.31),
  rule()'s corner_audit with CA_PAD_STALL_PS=10: unset -> "STALL: 409->410 bought +2 ps, undone", A -51 unfixable
  (task 23's signature); CA_SCALE_EXACT=1 -> PAD 409->410, verify +72, every other line identical. Fork vs fresh
  (CA_FAST=0) at f=1.001156: 171/171 constraints equal. keep/evidence/e2e_scale_exact.txt.

- FINDING 6 (15:48): local v3 test_divui s1 route: gate line unset = farm v2 task 17's (loop 392, return 1080 via
  uhold$LUT6); CERET_PRUNE_DEAD=1: no internal return within cap; with cap 200000 the join's real return is 7061 ps
  (fast-fall gate -> consumer (ENV) -> z_ack -> uhold$LUT6 I1 -> sender), margin 6669 vs 688. ceret_dead.patch now also
  makes ceret_gate.py print `ok ... worst_raw=-` (not ERROR) under the knob in that case; body commits ceret_gate.py.

## STATE (16:10 UTC, date -u)
- done: Q1-Q4 answered (keep/README.md sections 1-5, Not shown); patches checked (they reproduce $WD/wt byte for byte from
  4c3a1e07df; git apply --check ok at HEAD 07b3c32572, whose only flow change since 42f9e2f848 is ifconv, none of the 7 kernels).
- local v3 task 17 (test_divui s1 dv3) finished: PASS 4/4, rule clean it 0, EQUIVALENT, lat_call_sum_ns 1944 = v2's (ctl 1800),
  UDIVUI0 404 (v2 405); evidence/local_task17_dv3/. Delivered ceret_gate.py on that route: SET `ok worst_raw=-` exit 0,
  unset = farm task 17's line (688 / return 1080).
- A/B draft reworked after that result: seeds 5-8 (1-4 near-repeat divack_ab's placements), test_divui s9-12, task 97 =
  if_loop_3 s3 dv3 (task 23 replay); 97 tasks; PREDICTION unchanged (15:22).
- farm divack_ab at 16:07: 53/56; 25, 54, 56 (prime) running; task 11 FAILED = external kill in rule phase (no exit line).
- running: nothing (test worktrees tt, tt_runs removed and pruned). $WD/wt kept (private, patches applied, uncommitted).
- next: final message.
