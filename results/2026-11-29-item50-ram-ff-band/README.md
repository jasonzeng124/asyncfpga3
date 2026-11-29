# Item 50: the RAMB18 clock-to-out and slice flip-flop band, 2026-11-29 18:01-18:04 UTC: PASS on both routes

**Note added 2026-11-29 18:56 UTC: research withdrew this pair after it ran.** The bits measured here (63f90db4 /
1cd9e70e) were withdrawn at 18:21 UTC (claude/audit T211: a group's first edge raced its hold latches, +44 ps at
FAST_MIN). The third build's run is `../2026-11-29-item50-ram-ff-band-build3/`. Nothing below is changed.

BOARD-QUEUE item 50 (claude/research 58e6b377bd), the REBUILT pair: s1 bit md5 63f90db436e1514fb443e9b401f0cf39,
predicted.tsv 6755d7ba; s2 bit 1cd9e70e31bbc9a2e056994245a153a7, predicted.tsv 5a017f85 (the withdrawn first pair
was never run here). Both exits 0, both `=== PASS ===`.

| route | RAM_BAND y | FF_BAND y | LUT_BAND x | B4 measured | T8 measured |
|---|---|---|---|---|---|
| s1 | **0.30 +- 0.01** (slope fit 0.30 +- 0.01) | **0.36 +- 0.04** (slope 0.39 +- 0.04) | 0.229 +- 0.002 | 31.62 ns | 29.89 ns |
| s2 | **0.30 +- 0.01** (slope fit 0.30 +- 0.01) | **0.46 +- 0.04** (slope 0.43 +- 0.04) | 0.228 +- 0.002 | 32.36 ns | 29.72 ns |

The RAM agrees across routes exactly. The flop's two routes differ by 0.10 (about 1.8 sigma; 0.04 apart by the slope
fits). Against the prediction written before the run: both PASS, yes; x about 0.23, yes; RAM y between 0.25 and
0.50, yes (0.30); flop y between 0.2 and 0.6, yes. What a B ring times is the RAM's WRITE-FIRST clock-to-out (the
item says so); it does not measure the RAM's setup checks.

The die: these ran in pass 1 (fresh raw logs). The nearest real ring run is two minutes later at 18:06 UTC, 0.9238 of
August (`../2026-11-29-evening-session/`). The rings' own LUT x (0.229 / 0.228) matches item 36's last night
(0.233 / 0.228).

Files: `s1/`, `s2/`: `measured.tsv`, `raw/g*.log` (the xsdb readbacks), `measure_g*.tcl`, `measure.log` (the judge's
whole output).
