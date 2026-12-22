#!/usr/bin/env python3
"""cvc_gate_prims.py PRIMS_IN PRIMS_OUT -- prims.v for CVC's SDF-annotated (acceptance-gate) build.

CVC rejects a specify path delay given by a module PARAMETER (error 777: "specparam or path element ... not
defined"), and a specparam declared at module level (error 991); iverilog accepts both forms.  In the annotated
build no instance overrides a timing parameter (netlist.v leaves them at the default for $sdf_annotate to fill), so
every parameter statement whose names all appear as path delays in the module's specify block moves into that
block as a specparam with the same default.  A name also read OUTSIDE the specify block (a procedural #delay, e.g.
SLICE_FFX's ASYNC reset) keeps a parameter copy NAME__P with the same default for those reads -- what iverilog does
too, whose annotator changes only the path delay.  Prints what it changed."""
import re, sys

src = open(sys.argv[1]).read()
out, pos, nchg, nren = [], 0, 0, 0
for m in re.finditer(r"^module (\w+).*?^endmodule", src, re.S | re.M):
    body = m.group(0)
    sps = list(re.finditer(r"specify(.*?)endspecify", body, re.S))
    if len(sps) != 1:
        out.append(src[pos:m.end()]); pos = m.end(); continue
    sp = sps[0]
    used = set()
    for rhs in re.findall(r"\)\s*=\s*\(?([^;]*?)\)?\s*;", sp.group(1)):
        used |= set(re.findall(r"[A-Za-z_]\w*", rhs))
    moved, keep = [], []
    def fix(pm):
        global nchg
        decl = pm.group(2)
        names = re.findall(r"(\w+)\s*=", decl)
        if names and all(n in used for n in names):
            nchg += 1; moved.append(decl)
            return pm.group(1) + "// (cvc_gate_prims.py: specparam in the specify block) " + decl
        return pm.group(0)
    head = re.sub(r"^(\s*)parameter (?!\[|integer)([^;]*);", fix, body[:sp.start()], flags=re.M)
    tail = body[sp.end():]
    names = [n for d in moved for n in re.findall(r"(\w+)\s*=", d)]
    # reads outside the specify block (not the commented declaration itself) -> NAME__P
    def ren(txt):
        global nren
        for n in names:
            new = re.sub(r"(?<!// \(cvc_gate_prims.py: specparam in the specify block\) )\b%s\b(?!\s*=[^=])" % n, n + "__P", txt)
            if new != txt:
                nren += 1; txt = new
                keep.append(n)
        return txt
    lines = []
    for ln in head.split("\n"):
        lines.append(ln if "cvc_gate_prims.py" in ln else ren(ln))
    head = "\n".join(lines); tail = ren(tail)
    pdecl = "".join("    parameter %s__P = %s;\n" % (n, re.search(r"\b%s\s*=\s*([^,;]+)" % n, " ".join(moved)).group(1).strip())
                    for n in sorted(set(keep)))
    spec = "specify\n        specparam " + ";\n        specparam ".join(moved) + ";" if moved else "specify"
    nb = head + (pdecl if pdecl else "") + spec + sp.group(1) + "endspecify" + tail
    out.append(src[pos:m.start()]); out.append(nb); pos = m.end()
out.append(src[pos:])
open(sys.argv[2], "w").write("".join(out))
print("parameter statements moved into specify as specparams: %d; modules with outside reads renamed: %d" % (nchg, nren))
