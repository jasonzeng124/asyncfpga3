# The evening session, 2026-11-29 17:55-18:19 UTC: items 48, 49, 50 and the August ring route twice

BOARD-QUEUE at claude/research 58e6b377bd, run as written there, on the board agent's native toolchain (nextpnr sha256
6460a0773a673b7d, every patch fingerprint ok). The desktop had restarted at ~17:08 UTC; the board had been idle since
07:30 UTC.

**The August ring route (same bitstream as `../2026-11-29-ring128-aug-rerun/`, bit md5 8ca7e9c6), measured fresh:**

| when | tonight / August period, median of 128 | p05 - p95 | min - max |
|---|---|---|---|
| 18:06 (ring-start/) | **0.9238** | 0.9233 - 0.9245 | 0.9228 - 0.9250 |
| 18:16 (ring-end/) | **0.9237** | 0.9233 - 0.9243 | 0.9226 - 0.9247 |
| last night, 04:12 (for reference) | 0.9229 | 0.9223 - 0.9235 | 0.9215 - 0.9238 |

Every ring length (7 / 15 / 31 / 63 links) sits at the same factor, as last night. The die is 0.1 % slower than last
night and steady across the session.

Two passes (`pass1.sh` / `pass1.log`, `pass2.sh` / `pass2.log`; `ring_ratio.py` makes the ratio lines):
- **Pass 1 (17:55-18:04) had two faults, neither in a result kept here as a measurement:**
  - Its ring runs measured nothing: `hw/ro_many_measure.py` reuses raw logs already on disk unless `RO_FORCE=1`, so
    both "rings" repeated last night's numbers exactly (0.9229) in 0 s.
  - Both of item 49's rebuilds failed (`XRAY_DB` was unset after the restart; `cells/gls/fid/xray_delay.py` then
    falls back to a `/root/...` path and `lane2.sh` stops with an empty log). The vector runs that followed
    measured the bitstream left in build/hw, which was item 48's August build: both read 93.2 ns per iteration.
    They are not item 49.
  - Pass 1's item 48 and item 50 are real measurements (fresh raw logs, timestamps in their folders). Item 50 is
    kept from pass 1. Item 48 was run again in pass 2 so that it shares the session with a real ring run.
- **Pass 2 (18:06-18:19)** set `XRAY_DB` and `RO_FORCE=1`: ring, item 48, item 49 (both rebuilds byte for byte),
  ring.

Suggestions for the queue's scripts: a failed `board_rebuild.sh` should stop the item rather than leave a stale
bit for the next command; and the ring re-measure in the queue should say `RO_FORCE=1`.
