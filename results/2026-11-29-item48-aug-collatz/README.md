# Item 48: the August collatz bitstream, re-measured, 2026-11-29 18:09-18:12 UTC: PASS; the kernel did NOT move with the rings

BOARD-QUEUE item 48 (claude/research 58e6b377bd), commands as written. Bitstream decompressed from
research/board/aug/builds/: md5 6f62bf4a50fa8c5aeb28d6b35d0108e1 (the item's). Ring ratio from the same session's
fresh ring run, 18:06 UTC: **RING = 0.9238** (`../2026-11-29-evening-session/`).

`aug_rerun_judge.py ... 0.9238`, exit 0:

    August : base 8.499 + 9.320 * even + 9.322 * odd host cycles per call (10 ns at FCLK0 100 MHz)
    tonight: base 8.538 + 9.322 * even + 9.333 * odd
    loop time over all points, tonight / August: 1.0005 (fit); per point median 1.0004 (range 0.9993-1.0009)
    the August ring route in the same session, tonight / August: 0.9238
    === PASS: all 19 points right both nights; kernel loop tonight / August 1.0005 ===

**R = 1.0005, RING = 0.9238.** Against the item's two written predictions:
- "R = RING = 0.92 +- 0.01 if a kernel moves with the die": **no.**
- "R = 1.01, within 0.97-1.02, if August's rings and kernels sat at different operating points": **yes.**
  This bitstream at that night's measured band was simulated at 93.61 ns per step; tonight's board gives 93.2
  (9.322 cycles at 100 MHz).

The same bitstream was also run 14 minutes earlier, in pass 1 (`first-pass/`): every point right, R = 1.0007. That
run's ring argument was a stale repeat of last night's 0.9229 (see the session README), so only its R is used.

Files: `cbranch48.log` (collatz_branch.sh's output and fit), `collatz_branch_collatz.tsv` (tonight's points),
`judge.txt` (the judge's whole output), `raw/` (the 19 per-point xsdb logs), `first-pass/`.
