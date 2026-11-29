# Item 45: the guard pair, 2026-11-29 ~07:12 UTC: guarded 3 of 3 PASS; unguarded partners PASS (item 44)

BOARD-QUEUE item 45 (claude/research at 8333509189), the guarded run as written (`run_45_46_47.sh` has the sequence):
`board_suite.sh research/data/suite/board/guard_g10`: exit 0, **3 of 3 kernels PASS**. Native toolchain, nextpnr
sha256 6460a0773a673b7d; every rebuild reproduced its route: collatz64 sdf 68789cdc / fasm 6460090e, lfsrfind sdf
d5c91be0 / fasm 802cdb87, sqrtsub sdf 2366dc05 / fasm 707d844a.

| kernel | guarded (10 % steer guard), tonight | unguarded partner (item 44's route), tonight |
|---|---|---|
| collatz64 | PASS 18/18 | PASS 18/18 |
| lfsrfind | PASS 10/10 | PASS 10/10 |
| sqrtsub | PASS 13/13 | PASS 13/13 |

The partner run in the item's second command rebuilds item 44's own routes (suite_v10); item 44 ran those same routes
an hour earlier the same night (`../2026-11-29-item44-suite-v10/`), so it was not repeated.

Reading, per the item: **both pass, so the 3 % guard sufficed on this die and the adversary's corner was not reached:
no evidence for the wider guard from this board** -- tonight, with the die 7.7 % faster than in August.
