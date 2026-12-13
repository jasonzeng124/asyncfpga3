#!/usr/bin/env python3
"""T263: request / ack nets of an emitted kernel that appear exactly once outside declarations (a port connection with
no driver and no other reader: T262's undriven-channel signature).  usage: undriven.py DUT.V... -> 'file n names'"""
import re, sys, collections
for f in sys.argv[1:]:
    c, ports = collections.Counter(), set()
    for l in open(f):
        s = l.split("//")[0].strip()
        if re.match(r"(input|output)\b", s):
            ports.update(re.findall(r"\b(\w+_(?:req|ack))\b", s)); continue
        if re.match(r"(wire|reg)\b", s): continue
        c.update(re.findall(r"\b(\w+_(?:req|ack))\b", s))
    once = sorted(k for k, v in c.items() if v == 1 and k not in ports)
    print(f, len(once), " ".join(once[:6]))
