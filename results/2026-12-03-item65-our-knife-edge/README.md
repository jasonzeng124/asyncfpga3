# Item 65: our collatz at its knife edge, 2026-12-03 20:26 - 21:49 UTC: ITEM65_FAIL (edge s3 and s4 FAIL 16/17), everything else as predicted

BOARD-QUEUE item 65 (claude/research 62c5c4a4fc): flow v16's four collatz routes (item 63's), trimmed by LUT INIT down a
ladder of six rungs (ship / ke / edge / fail / fail2 / all1), item 64's 33 calls on each (col18's 17, then col_wide's 16
on the same bit), a13 nextpnr. Commands as written there (`XRAY_DB` set, `TC=<a13>`, from the repo root); `stage65.sh`
is the exact sequence and `stage65.log` its output. Toolchain: `toolchain65.txt` (sha256 8f2034454667923f, "ok" on all
ten fingerprint lines, exit 0). The whole session took 1 h 23 m (24 rebuilds plus 48 bench runs), not the ~2.5 h written.

## Verdict: `ITEM65_FAIL reason="edge s3 FAIL 16/17 (must PASS); edge s4 FAIL 16/17 (must PASS)"` (reader exit 1)
`oe65_read.txt` is the reader's full output. The board's answers by rung (col18 / col_wide, calls right; `routes.tsv`
has every route's sdf, trimmed-fasm and bit md5 and the judge lines):

| rung | seed 1 | seed 2 | seed 3 | seed 4 |
|---|---|---|---|---|
| ship | PASS 17 / PASS 16 | PASS 17 / PASS 16 | PASS 17 / PASS 16 | PASS 17 / PASS 16 |
| ke | PASS / PASS | PASS / PASS | PASS / PASS | PASS / PASS |
| edge | d1: PASS / PASS | d3: PASS / PASS | d2: **FAIL 16/17** / PASS 16 | d3: **FAIL 16/17** / PASS 16 |
| fail | d2: FAIL 15/17 / FAIL 9/16 | d4: FAIL 4/17 / FAIL 2/16 | d3: FAIL 16/17 / PASS 16 | d4: FAIL 14/17 / FAIL 9/16 |
| fail2 | d3: FAIL 14 / FAIL 9 | d5: FAIL 4 / FAIL 2 | d4: FAIL 2 / FAIL 0 | d5: FAIL 14 / FAIL 9 |
| all1 (neg. control) | FAIL 1/17 | FAIL 1/17 | FAIL 1/17 | FAIL 2/17 |

- **ship and ke pass on all four seeds** (both vector files), so the sizing rule's own knife edge holds on silicon for
  every seed. **The negative control fails on every seed, as required**, so the bench can fail.
- **The edge rungs pass on seeds 1 and 2 and fail on seeds 3 and 4**, one call each on col18: s3 call 7, s4 call 2,
  both `1/2 runs completed, HANG` (one of the two runs of that call completed, the other hung). Their col_wide runs pass 16/16.
  Both rungs pass all 33 calls in the measured-band GLS at META seeds 0, 1 and 2 (that is how the item chose them).
  So the GLS at the board's measured band is one rung too optimistic for ours on s3 and s4, and right on s1 and s2
  (s1's fail rung also passes col18 in the GLS and fails on the board at 15/17).
- The fail / fail2 rows are the measurement, not part of the pass. Where the GLS also fails (fail s3, s4; fail2 all four
  seeds) the board fails too; the call counts match on fail s3 (16/17), fail s4 (14/17) and fail2 s4 (14/17).

## Speed (board ns per iteration from the reader; where a rung passes)
ship 13.771 / 13.850 / 13.476 / 13.555; ke 13.466 / 13.240 / 12.912 / 12.475 (0.978 / 0.956 / 0.958 / 0.920 of ship;
predicted 0.988 / 0.948 / 0.948 / 0.914); edge s1 12.717 (0.9235 of ship, predicted 0.9273), edge s2 11.610 (0.8383,
predicted 0.8289). Edge s3 and s4 have no board time: they failed. So the item's prediction "edge 0.861 x ship (mean)"
is not measured on four seeds; on the two seeds that pass the board is within 1 % of the GLS's prediction.
The "ours / Dynamatic at both knife edges" ratio is research's step from these files and item 64's.

## Ring ratio (August ring route, `RO_FORCE=1`): 0.9250 before (20:26), 0.9245 after (21:49)
Slightly above the 0.9241-0.9247 of the last two days. The two rings bracket the whole session; no ring ran between
the roles, so the die between them is not measured.

## Notes
- Every one of the 24 rebuilds printed `board_rebuild: collatz seed S OK -- sdf ..., trimmed fasm ...` at the spec's md5s
  (`routes.tsv`; each `ROLE/collatz_sS/rebuild.txt`), and `board_wide.sh`'s bit check passed before every col_wide run
  (`ROLE/collatz_sS_wide/bitcheck.txt`). Every `oracle.err` is empty.
- **Build logs:** the rebuild lanes (`~/runs/bq/bq_collatz_S`) are reused by every role, so only the last role's (all1's) build
  logs survive: `lane-logs-last-rung/`. The md5s in `rebuild.txt` identify every rung's route.
- I started the session script once detached by mistake, killed it during its first ring and started it again properly;
  nothing from that first start was used (its ring was killed before it finished, then re-run as s0_before).

## Files
- `ROLE/collatz_sS/` and `ROLE/collatz_sS_wide/`: board_suite's / board_wide's own output (`board.log`, `judge.txt`, `exp.txt`,
  `memexp.txt`, `rebuild.txt`, `oracle.err`); `ROLE.log` is the role's `board_wide.sh` output.
- `oe65_read.txt`, `routes.tsv`, `ring-s0_before/`, `ring-s4_after/`, `toolchain65.txt`, `stage65.sh`, `stage65.log`, `common.sh`.
