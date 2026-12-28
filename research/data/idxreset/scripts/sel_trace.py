#!/usr/bin/env python3
"""sel_trace.py KERNEL.v [...]: for every mux instance (bd_mux / bdc_muxn*) in an emitted kernel, follow its select
net back through plain `assign` lines to the instance whose output drives it, and print one row per mux:
  <file> <mux> <select net> <driver kind> <driver instance>
driver kind: a link module name (bd_link, bd_pipe, bdc_link_rst, bdc_pipe_rst), another module (a fused cell, an
amerge's index ...), 'arg' (a function argument port), 'const', or 'UNRESOLVED'.  Independent of bdc's own analysis:
it reads only the Verilog text."""
import re, sys

def base(expr):
    expr = expr.strip()
    if re.fullmatch(r"\d+'[bdh][0-9a-fA-F_]+", expr):
        return None
    m = re.match(r"^([A-Za-z_][A-Za-z0-9_$]*)", expr)
    return m.group(1) if m else None

def analyse(text):
    # the kernel module only (the last 'module bdc_<name>' that is not a unit)
    mods = re.split(r"(?m)^(?=\(\* keep_hierarchy \*\)\s*\nmodule bdc_|module )", text)
    insts, assigns, outs = [], {}, {}
    # instance blocks: "<type> #(...) <inst> (" ... ");"
    for m in re.finditer(r"(?m)^    (\w+) (?:#\(.*?\) )?(\w+) \((.*?)\);", text, re.S):
        typ, inst, body = m.group(1), m.group(2), m.group(3)
        if typ in ("assign", "wire", "module", "input", "output"):
            continue
        ports = dict(re.findall(r"\.(\w+)\(([^()]*(?:\([^()]*\))?[^()]*)\)", body))
        insts.append((typ, inst, ports))
    for m in re.finditer(r"(?m)^    assign (\S+?)(\[[^\]]*\])? = (.+);", text):
        assigns.setdefault(m.group(1), []).append(m.group(3))
    drv = {}
    for typ, inst, ports in insts:
        for p, net in ports.items():
            if p in ("data_out", "z_data", "index", "q", "z") or p.endswith("_data") and p.startswith(("out", "z")):
                b = base(net) if net else None
                if b:
                    drv.setdefault(b, []).append((typ, inst))
    rows = []
    for typ, inst, ports in insts:
        if not (typ == "bd_mux" or typ.startswith("bdc_muxn")):
            continue
        s = ports.get("s", "")
        seen, todo, found = set(), [base(s)], []
        while todo:
            n = todo.pop()
            if n is None:
                found.append(("const", "-")); continue
            if n in seen:
                continue
            seen.add(n)
            if n in drv:
                found.extend(drv[n]); continue
            if n in assigns:
                for e in assigns[n]:
                    bs = [base(t) for t in re.split(r"[{},]", e) if t.strip()]
                    todo.extend(bs if bs else [None])
                continue
            found.append(("arg" if n.endswith("_data") and n.startswith(("n_arg", "arg")) else "UNRESOLVED", n))
        rows.append((inst, s, sorted(set(found))))
    return rows

if __name__ == "__main__":
    for f in sys.argv[1:]:
        for inst, s, found in analyse(open(f).read()):
            for k, d in found:
                print(f, inst, s, k, d)
