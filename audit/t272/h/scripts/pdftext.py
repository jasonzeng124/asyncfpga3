#!/usr/bin/env python3
"""pdftext.py PDF TERM [WINDOW] -- inflate every FlateDecode stream, join the literal strings of the text operators
(a ' | ' at every text-positioning operator, so table cells stay apart), print WINDOW chars around every occurrence of
TERM. My own extractor; no PDF library."""
import re, sys, zlib
data = open(sys.argv[1], "rb").read()
term = sys.argv[2]; win = int(sys.argv[3]) if len(sys.argv) > 3 else 1500
tok = re.compile(rb"\(((?:\\.|[^\\)])*)\)|\b(Td|TD|Tm|T\*|ET|BT)\b")
for m in re.finditer(rb"stream\r?\n", data):
    s = m.end(); e = data.find(b"endstream", s)
    try:
        d = zlib.decompressobj().decompress(data[s:e])
    except Exception:
        continue
    parts = []
    for t in tok.finditer(d):
        if t.group(1) is not None:
            parts.append(t.group(1))
        elif parts and parts[-1] != b" | ":
            parts.append(b" | ")
    txt = b"".join(parts).decode("latin-1")
    txt = re.sub(r"\\([()\\])", r"\1", txt)
    for i in [x.start() for x in re.finditer(re.escape(term), txt)]:
        print(txt[max(0, i - win // 3): i + win]); print("=====")
