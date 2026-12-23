# Item 77: the ring thermometer on FCLK0, 2026-12-23 02:01 - 02:14 UTC: PASS

BOARD-QUEUE item 77, tree 29b26134bc. `ro_many_fclk_top.bit` md5 906aa521e9472e3d27617fe4aa657561 (checked). Order as written: August ring, F a, August ring, F b (`stage77.sh`, output `stage77.out`).
Other board work (items 70b and 70, desktop load about 8-10) ran at the same time; board access is serialised by the lock.

## Verdict: PASS (both F runs exit 0, both logs have the timebase line)
    timebase    fclk: periods from the FCLK0 count (the crystal); host / FCLK0 median 1.000035 (range 0.999731-1.000663) over 32 windows
    timebase    fclk: periods from the FCLK0 count (the crystal); host / FCLK0 median 1.000048 (range 0.999588-1.001427) over 32 windows
    PSCLK io_pll_ctrl=0x0001e008 fpga0_clk_ctrl=0x00100a00 pll_status=0x0000003f lvl_shftr_en=0x0000000f   (both runs, raw g00.log)
August ring ratios: **0.9251** (before), **0.9253** (between F a and F b). FCLK-timed periods of the two F runs: median b/a 1.00024 over 128 rings.

## Against the prediction: every number as predicted
PSCLK registers match (FCLK0 = 100 MHz); host / FCLK0 within 1.000 +- 0.001 with ranges within +- 0.002; the two F runs agree.
By the item's reading, the desktop's clock is right today, so today's August-route ratio (about 0.925) is crystal-true. That the earlier sessions since 11-29 are too assumes the host clock behaved the same on those days; this session does not measure them. August's own timing window stays open.

Files: `ring_a.log`, `ring_b.log`, `measured_{a,b}.tsv`, `fclk_raw_{a,b}/`; the August ring's logs, raw folders and ratios.

One redaction: the farm toolchain path on line 2 of ring_a.log and ring_b.log (copied from research/board/ro_many_fclk/toolchain.txt) reads $FARM_TC.
For research: research/board/ro_many_fclk/toolchain.txt on claude/research carries the full farm path with a username; shorten it there (public repo). The first commit of this folder (b3ea9aabe6) still has it in history.
Numbering: research renumbered this item to 78 (queue blob 463adad4) after the run; the folder keeps its name. 77 is now the x8 routes draft.
