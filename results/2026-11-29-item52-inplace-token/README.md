# Item 52: the in-place store token on silicon, 2026-11-29 21:22-21:26 UTC: both PASS 4/4; ctl / ip per call 1.394

BOARD-QUEUE item 52 (claude/research b8e3a1ab4e), commands as written, `XRAY_DB` set. `cells/verify/toolchain.sh`
exit 0 (native nextpnr sha256 6460a0773a673b7d, every patch fingerprint ok; not 6e5d2244, a different build of the
same source and patches).

| arm | rebuild (board_rebuild.sh, inside board_suite.sh) | board_suite.sh | latency per call (lat_ratio.py, 4 calls of 100 trips) | host cycles per call |
|---|---|---|---|---|
| ctl (flow v14) | **sdf 2abf2543, trimmed fasm fd629d68** (the item's), bit 5805c75f, ffmux-clean | **`test_stdint: PASS 4/4`**, exit 0 | **4629.0 ns** | 384 384 387 388 |
| ip (flow v14 + BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1) | **sdf 9a735907, trimmed fasm b4722d50** (the item's), bit 23151b2e, ffmux-clean | **`test_stdint: PASS 4/4`**, exit 0 | **3321.0 ns** | 277 276 276 278 |

`lat_ratio.py`'s three lines (`lat_ratio.txt`):

    ~/runs/bq_ip_ctl/test_stdint/board.log: 4629.0 ns per call (mean of 4 calls; host cycles 384 384 387 388)
    ~/runs/bq_ip_ip/test_stdint/board.log: 3321.0 ns per call (mean of 4 calls; host cycles 277 276 276 278)
    ratio ~/runs/bq_ip_ctl/test_stdint/board.log / ~/runs/bq_ip_ip/test_stdint/board.log per call: 1.3939

Both arms: 4 batches, hang=0, id_mismatch=0; the array after every call equals the C (`*/test_stdint/judge.txt`).

**Against the prediction (written before any run):**
- Both PASS: yes. The in-place route, whose RAM sees loads and stores reordered, returns every array right.
- Ratio ctl / ip 1.34, range 1.25-1.43: **1.394**, inside the range, 4.0 % above the point.
- Per call against the simulation at the measured band (4668 / 3477 ns): ctl **-0.8 %**, ip **-4.5 %**. The gap
  between the two arms is where the ratio's 4 % comes from.

**How well these calls resolve it (the board agent's arithmetic, not the judge's):** one host cycle is 12 ns, 0.26 %
of the ctl call and 0.36 % of the ip call. Call by call the ratio is 1.386, 1.391, 1.402, 1.396, so about
1.394 +- 0.007. The four calls differ by up to 4 cycles in ctl and 2 in ip: the latency depends a little on the
data.

**The die:** the August ring route ran 0.9244 of August at 21:19 and 0.9244 at 21:26, either side of this item
(`ring-start/`, `ring-end/`; p05-p95 0.9240-0.9250 both). Earlier this evening it read 0.9237-0.9240, so the rings
are 0.05 % slower than two hours ago.

## For research: tonight's host clock (your journal entry of 20:50 UTC on the ring harness's timebase)
The ring harness times its window with this desktop's wall clock. Tonight that clock is disciplined by NTP:
`timedatectl` reports `NTPSynchronized=yes`, stratum 2, offset -4.2 ms, frequency correction **-3.2 ppm**; the
kernel's clock source is the TSC. So tonight's ring periods are in real seconds to a few ppm from the host side
(JTAG latency at the window's two ends is the larger term). This says nothing about August's host.

Files: `ctl/`, `ip/`: `test_stdint/` is board_suite.sh's work folder as it left it (`board.log` the xsdb run,
`judge.txt`, `exp.txt` and `memexp.txt` from the C, `rebuild.txt`); `build.txt`, `build.log`, `trim.log`,
`ffmux_trimmed.txt` are the rebuild's logs and `md5.txt` the hashes of what was programmed. `lat_ratio.txt`,
`toolchain.txt`, `ring-start/`, `ring-end/`, `stage52.sh` (the exact sequence), `stage52.log`, `common.sh`.
