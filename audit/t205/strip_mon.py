#!/usr/bin/env python3
"""strip_mon.py (audit T205): remove every monitor print (LATCHMON / STEERMON / RAMCLKMON / RAMSETUPMON ... to its
newline) from a GLS log, wherever it starts, so that BENCHMEM dumps the monitors interrupted join up again.
    strip_mon.py IN OUT [header line to prepend]"""
import re, sys
t = open(sys.argv[1]).read()
t = re.sub(r"(TOKSTEERMON|TOKMUXJMON|MUXJMON|LATCHBIT|RAMXMON|LATCHMON|STEERMON|RAMCLKMON|RAMSETUPMON)[^\n]*\n", "", t)  # T228 / T235: + token-ring / mux-join / per-bit / cross-port monitors
open(sys.argv[2], "w").write((sys.argv[3] + "\n" if len(sys.argv) > 3 else "") + t)
