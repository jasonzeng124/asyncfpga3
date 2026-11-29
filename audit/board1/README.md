# Board results audit 1 (claude/board 8341695231, 2026-11-29)

Commands (session cluster-audit-30912588-1):
- offline judges, research worktree at 7c11ebc8ef (= 4111042b81 for cells/ and research/board/):
  `RO_OFFLINE=1 python3 hw/carry_ring/carry_measure.py ../research/board/carry/$s/carry_ro_top.bit ../research/board/carry/$s/predicted.tsv OUT`
  with OUT/raw = the board run's raw/ (item36_*_offline_measure.log);
  `RO_OFFLINE=1 RO_MEAS_TSV=... python3 hw/ro_many_measure.py` with build/hw/ro_many_top = research/board/ro_many_aug's
  bit / sdf / toolchain.txt and the board run's raw/ (ring128_offline_measure.log).
  measured.tsv byte-identical to the board's in all three; logs differ only in "cached" vs "ok" and output paths.
- own decode + fits: audit/tools/board_ring_own.py (ring128_own.txt, item36_s*_own.txt).
