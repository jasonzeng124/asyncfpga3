# Item 79b, first session: stopped by a hung JTAG cable. 1 PASS, 12 NOT RUN (2026-12-23 14:42 - 18:08 UTC)

BOARD-QUEUE item 79b, tree 926dc7528f, `PART2B.txt`, the item's command (`stage79b.sh`, under `nice -n 10`); toolchain `toolchain.txt`.

## Outcome, as board_suite reports it
    nested_loop_s2: PASS 87/87
    (12 routes): NOTHING TO JUDGE ... summary missing (the run stopped early)
    board_suite: rebuild sample: REPRODUCED iir_s3
    board_suite: 1 of 13 kernels PASS
    exit 1
**The 12 are NOT RUN: an infrastructure failure, and no evidence about those routes either way.** `nested_loop_s3` had returned 86 of 87 result lines when the link died; they are not judged.

## What failed
- The last write to `nested_loop_s3/board.log` was 17:55:44 UTC (its Tcl error is a failed memory read); `nested_loop_s4` then found no JTAG targets. The closing August ring and FCLK0 ring got none either.
- The cable then answered `LIBUSB_ERROR_TIMEOUT: cable may be hung`. Restarting hw_server did not help, nor did de-authorizing the USB device (that itself timed out). Switching its root-hub port off for 15 s and on again did (`usb_port9.txt`); hw_server restarted around it.
- Cause unknown. The desktop's network dropped at about the same time (12:56 local), and its Wi-Fi adapter, on another port, was reset at 13:05; nothing here shows a connection.

## Rings
August ring before: **0.9251**. FCLK0 ring p2b1: host / FCLK0 median 1.000026 (range 0.999134-1.000225). No closing rings (cable hung).

The 12 routes are being run again with the same command (`nested_loop_s2` left out), in a session of its own.
Redacted: the cable's serial in kernels/nested_loop_s3/board.log reads $CABLE.
