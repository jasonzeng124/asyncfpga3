#!/usr/bin/env python3
"""norm_log.py LOG -- one GLS run.log (vvp, OSS CVC or the generated simulator) in a simulator-neutral form, on stdout.
Only what the simulators print about themselves is dropped or rewritten; every line the bench prints stays, in order:
  CVC: its banner (up to 'Today is ...'), the 'Highest level modules:' block (to the blank line after it), and the
       final '  There were N error(s), N warning(s), and N inform(s).' line (checked: errors and warnings must be 0,
       else the line is kept, so the comparison fails);
  vvp / generator: 'WARNING: FILE:LINE: $readmemh(FILE): Not enough words ...' (CVC is silent there; the bench reads
       the same words either way);
  the $finish line, both forms -> 'FINISH <time>':  vvp 'FILE:LINE: $finish called at T (1ps)',
       CVC 'Halted at location **FILE(LINE) time T from call to $finish.';
  an ALL-x value printed with a zero-padded width (%08h): vvp pads ('odata=xxxxxxxx'), CVC 7.00b prints one 'x'
       ('odata=x'; partly-x values print alike, e.g. fsm=000005X4): every '=<only x>' token -> '=x*' in all logs
       (found 02:38 on bs1's TSU_ADDR negative: the only difference in 229 lines)."""
import re, sys
L = open(sys.argv[1], errors="replace").read().split("\n")
out = []; i = 0
if L and L[0].startswith("OSS_CVC_"):
    while i < len(L) and not L[i].startswith("Today is "): i += 1
    i += 1
while i < len(L):
    s = L[i]; i += 1
    if s == "Highest level modules:":
        while i < len(L) and L[i] != "": i += 1
        i += 1; continue
    m = re.match(r"\s+There were (\d+) error\(s\), (\d+) warning\(s\), and \d+ inform\(s\)\.$", s)
    if m and m.group(1) == "0" and m.group(2) == "0": continue
    if re.match(r"WARNING: \S+:\d+: \$readmemh\(.*\): Not enough words in the file for the requested range", s): continue
    m = re.match(r"\S+:\d+: \$finish called at (\d+) \(1ps\)$", s) or \
        re.match(r"Halted at location \*\*\S+\(\d+\) time (\d+) from call to \$finish\.$", s)
    if m: out.append("FINISH " + m.group(1)); continue
    out.append(re.sub(r"=x+(?=\s|$)", "=x*", s))
while out and out[-1] == "": out.pop()
print("\n".join(out))
