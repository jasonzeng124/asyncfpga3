#!/usr/bin/env python3
"""For every mem_controller in the given handshake MLIR files (text-level parse, independent of bdc):
the accessor list in operand order (bdc's `ordered`: first appearance, constants skipped), each accessor's op,
handshake.bb, name and MC/no-deps mark. Reports
  ORDER-MISMATCH  when, within one block, the operand order disagrees with the numeric suffix of handshake.name
                  (Dynamatic numbers memory ops in IR order before lowering) -- i.e. 'ordered' is not IR order;
  M3-SHAPE        when the landed condition's structural part holds (n >= 3, every accessor in one block, ops
                  L..L S in operand order, every accessor MC with no deps); tree/xb/bank decided by bdc are not
                  modelled here (bank needs n == 4 and a bank plan).
usage: mc_order.py ROOT LIST"""
import re, sys
root, lst = sys.argv[1], sys.argv[2]
defre = re.compile(r'^\s*(%[\w#:, %]+?)\s*=\s*(load|store)\[')
for rel in open(lst):
    rel = rel.strip(); txt = open(f"{root}/{rel}").read().splitlines()
    acc = {}
    for ln in txt:
        m = defre.match(ln)
        if not m: continue
        names = [x.strip() for x in m.group(1).split(',')]
        bb = re.search(r'handshake\.bb = (\d+)', ln); nm = re.search(r'handshake\.name = "([^"]+)"', ln)
        mc = 'handshake.mem_interface = #handshake.mem_interface<MC>' in ln
        deps = re.search(r'handshake\.deps|\bdeps = ', ln) is not None
        info = (m.group(2), int(bb.group(1)) if bb else -1, nm.group(1) if nm else '?', mc and not deps)
        for x in names:
            acc[x.split(':')[0]] = info
    for ln in txt:
        if 'mem_controller[' not in ln: continue
        mcname = re.search(r'handshake\.name = "([^"]+)"', ln)
        ops = re.search(r'\]\s*%[\w#]+\s*\(([^)]*)\)', ln)
        if not ops: print(f"{rel}\t?\tPARSE"); continue
        ordered, seen = [], set()
        for v in [x.strip() for x in ops.group(1).split(',') if x.strip()]:
            base = v.split('#')[0] if v.split('#')[0] in acc else v
            a = acc.get(v) or acc.get(base)
            if a is None: continue                  # a per-block store-count constant
            if a[2] in seen: continue
            seen.add(a[2]); ordered.append(a)
        n = len(ordered)
        bbs = {}
        for a in ordered: bbs.setdefault(a[1], []).append(a)
        mism = []
        for b, l in bbs.items():
            nums = [int(re.sub(r'\D', '', a[2]) or -1) for a in l]
            if nums != sorted(nums): mism.append((b, [a[2] for a in l]))
        shape = (n >= 3 and len(bbs) == 1 and [a[0] for a in ordered] == ['load'] * (n - 1) + ['store']
                 and all(a[3] for a in ordered))
        tag = ('M3-SHAPE ' if shape else '') + ('ORDER-MISMATCH ' if mism else '')
        print(f"{rel}\t{mcname.group(1) if mcname else '?'}\tn={n}\t" + " ".join(f"{a[2]}@bb{a[1]}{'' if a[3] else '!mc'}" for a in ordered) + f"\t{tag}{mism if mism else ''}")
