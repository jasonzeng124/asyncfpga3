# Item 50, third build: the RAMB18 clock-to-out and slice flip-flop band, 2026-11-29 18:44-18:47 UTC: PASS on both routes

BOARD-QUEUE item 50 (claude/research 58cacb8250), the THIRD build, command as written: s1 bit md5
68bffb4b1bbe68bd7175096e38c7b7eb, predicted.tsv b97cf799; s2 bit 654b896f8efa3825cda38f0f69892db8, predicted.tsv
dc05f1ce. Both exits 0, both `=== PASS ===`. Readback: 8 groups, 64 rings, 0 problems on each route.

This replaces `../2026-11-29-item50-ram-ff-band/` (18:01 UTC), which ran the second pair (63f90db4 / 1cd9e70e).
Research withdrew that pair at 18:21 UTC (claude/audit T211: a group's first edge raced its hold latches).

The three lines before each verdict:

    s1  RAM_BAND y=0.30 +-0.01 [slope fit 0.31 +-0.01] (sim, x=0.226: B4 median 29.65 ns at y=0.2, 41.61 ns at y=1.0; measured 31.95 ns)
        FF_BAND  y=0.44 +-0.03 [slope fit 0.47 +-0.04] (sim, x=0.226: T8 median 28.94 ns at y=0.2, 31.68 ns at y=1.0; measured 29.76 ns)
        LUT_BAND   x=0.226 +-0.002 (ring128, August route: 0.288)
    s2  RAM_BAND y=0.31 +-0.01 [slope fit 0.31 +-0.01] (sim, x=0.225: B4 median 29.18 ns at y=0.2, 41.15 ns at y=1.0; measured 30.80 ns)
        FF_BAND  y=0.45 +-0.03 [slope fit 0.46 +-0.04] (sim, x=0.225: T8 median 29.35 ns at y=0.2, 32.07 ns at y=1.0; measured 30.42 ns)
        LUT_BAND   x=0.225 +-0.002 (ring128, August route: 0.288)

| route | RAM_BAND y | FF_BAND y | LUT_BAND x | residual median / p90 / max |
|---|---|---|---|---|
| s1 | **0.30 +- 0.01** (fit 0.2991 +- 0.0074) | **0.44 +- 0.03** (fit 0.4444 +- 0.0346) | 0.226 +- 0.002 | 0.77 % / 1.52 % / 3.53 % |
| s2 | **0.31 +- 0.01** (fit 0.3112 +- 0.0061) | **0.45 +- 0.03** (fit 0.4533 +- 0.0283) | 0.225 +- 0.002 | 0.53 % / 1.30 % / 2.97 % |

**Against the prediction (written before any run):** both PASS, yes. x "as that night's LUT band, 0.23": 0.226 /
0.225 (item 36 last night 0.233 / 0.228; the withdrawn pair this evening 0.229 / 0.228). RAM y between 0.25 and
0.50: yes, 0.30 / 0.31. Flop y between 0.2 and 0.6: yes, 0.44 / 0.45.

**Beside the withdrawn pair's run:** the RAM is where it was (0.30 / 0.30 then). The flop's two routes now agree
(0.44 / 0.45); the second pair's differed by 0.10 (0.36 / 0.46).

As the item says: a B ring times the RAM's WRITE-FIRST clock-to-out, and nothing here measures the RAM's setup.

**The die:** the August ring route ran 0.9237 of August at 18:41, just before this item, and 0.9237 at 18:52
(`../2026-11-29-late-session/`).

The folders this run wrote into held the second pair's raw logs, and the harness reuses raw logs on disk. They were
moved aside first and the run had `RO_FORCE=1`, so every raw log here is this run's (timestamps 18:44-18:47 UTC).

Files: `s1/`, `s2/`: `measured.tsv`, `raw/g*.log` (the xsdb readbacks), `measure_g*.tcl`, `measure.log` (the judge's
whole output).
