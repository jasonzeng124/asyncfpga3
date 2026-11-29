# Item 36: the CARRY4 / MUXF7 band, 2026-11-29 ~04:05 UTC

BOARD-QUEUE item 36, run exactly as written there (claude/research at 4111042b81), from `cells/`:

    hw/board.sh python3 hw/carry_ring/carry_measure.py ../research/board/carry/$s/carry_ro_top.bit \
      ../research/board/carry/$s/predicted.tsv build/hw/carry_ro_top_$s

Bitstreams: s1 md5 40a8547393641d3dec64d584cb3c9acc, s2 md5 19ae3639d163b6d229ab7f88ac7b7cfd (the ones
the item names). Both exits 0, both `=== PASS ===`.

| route | CARRY_BAND y | F7_BAND y | LUT_BAND x | C32 measured | F16 measured |
|---|---|---|---|---|---|
| s1 | 0.37 +- 0.01 (slope fit 0.38 +- 0.02) | 0.32 +- 0.01 (slope 0.30 +- 0.04) | 0.233 +- 0.003 | 11.43 ns | 16.21 ns |
| s2 | 0.36 +- 0.01 (slope fit 0.37 +- 0.01) | 0.32 +- 0.01 (slope 0.31 +- 0.03) | 0.228 +- 0.003 | 11.55 ns | 16.11 ns |

Split fits (s1 / s2): y from C16 only 0.365 / 0.364, from C32 only 0.364 / 0.364; F7 y from F8 only
0.322 / 0.324, from F16 only 0.313 / 0.318. The two routes agree within their sigmas.

Read with the companion run, `../2026-11-29-ring128-aug-rerun/`: tonight the whole die is 7.7 % faster
than in August on the same route. So x = 0.23 tonight is not the same condition as August's x = 0.288,
and the carry / F7 y values above are tonight's too. Die temperature was not recorded (the XADC reads 0
through both the JTAG DRP and the PS interface on this board; being looked at).

Files: `s1/`, `s2/`: `measured.tsv`, `raw/g*.log` (the xsdb readbacks), `measure_g*.tcl` (what xsdb ran),
`measure.log` (the judge's whole output).
