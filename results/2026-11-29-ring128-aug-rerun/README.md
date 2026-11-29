# The August 128-ring route, re-measured, 2026-11-29 ~04:12 UTC

Same bitstream as `research/board/ro_many_aug/` (ro_many_top.bit md5 8ca7e9c6918a0becd77dede69513e2a0,
measured in August 2026 on this board), same harness (`cells/hw/ro_many_measure.py` from claude/research at
4111042b81, 16 groups, 2 windows), run tonight. Exit 0. `measured.tsv` is tonight's; `raw/` the readbacks.

**Every ring is 7.7 % faster than in August, by the same factor.**

| ring length (links) | rings | tonight / August period, median |
|---|---|---|
| 7 | 32 | 0.9231 |
| 15 | 32 | 0.9228 |
| 31 | 32 | 0.9228 |
| 63 | 32 | 0.9228 |
| all | 128 | 0.9229 (p05 0.9223, p95 0.9235, min 0.9215, max 0.9238) |

One scale factor for all 128 rings, independent of length, placement and route: this is the die's
operating point (temperature, most likely; supply possibly), not anything about routing. Per-ring
reproducibility within tonight's run: widest spread across the two windows 0.105 %.

What it means for the numbers that depend on the band:
- August's fitted band x = 0.288 describes August's conditions. Tonight the same route sits at a lower x
  (item 36's LUT-only rings, on other routes, give 0.228-0.233 tonight).
- A margin judged at one operating point does not carry to another: the same die moved 7.7 % between
  August and late November. Every board PASS should carry its conditions, and the band a design must
  survive is at least this wide.
- Die temperature was not recorded tonight (the XADC reads 0 on this board through both JTAG and the PS
  interface; being looked at). Until it is, "August" vs "tonight" is the only label.
