#!/usr/bin/env python3
"""inject_copies.py IN.ll OUT.ll -- formal A110 (step 4h v2's one-entry phis). Untrusted.

A semantics-preserving rewrite of step 4h's INPUT, so that the differential exercises v2's copy elimination. gen_w.py's
kernels never put a one-entry phi in a latch; expint has five.

For every block T with exactly one predecessor H (from LLVM's `; preds =` comment) whose terminator is
`br i1 %c, label %A, label %B` with H in {A, B} (a latch of H), and for every value %x defined in H that T reads
(T's non-phi instructions, its branch, or a phi entry `[ %x, %T ]` anywhere in the function):
  - insert `%bcp.x = phi TY [ %x, %H ]` after T's phis;
  - make T's non-phi instructions, T's branch and every phi entry `[ %x, %T ]` read %bcp.x.
This is LLVM's own LCSSA-like copy: on every path through T, %bcp.x = %x. Values whose type cannot be read off the
definition line are left alone. Prints how many copies were made in how many latches.
"""
import re
import sys

NAME = r"%[-a-zA-Z$._0-9]+"
END = r"(?![-a-zA-Z$._0-9])"


def deftype(line):
    m = re.match(r"^\s*%s = (\w+)\b(.*)$" % NAME, line)
    if not m:
        return None
    op, rest = m.group(1), m.group(2)
    if op in ("icmp", "fcmp"):
        return "i1" if "<" not in rest else None
    if op in ("zext", "sext", "trunc", "bitcast", "ptrtoint", "inttoptr"):
        t = re.search(r" to (i\d+|ptr)\b", rest)
        return t.group(1) if t else None
    if op == "getelementptr":
        return "ptr"
    tys = re.findall(r"(?<![-a-zA-Z$._0-9%@])(i\d+|ptr)\b", rest)
    if op == "select":
        return tys[1] if len(tys) > 1 else None
    if op in ("phi", "add", "sub", "mul", "shl", "lshr", "ashr", "and", "or", "xor", "udiv", "sdiv", "urem", "srem",
              "load", "freeze"):
        return tys[0] if tys else None
    return None


def main():
    src = open(sys.argv[1]).read().split("\n")
    out, i, nl, nc = [], 0, 0, 0
    while i < len(src):
        if not src[i].startswith("define "):
            out.append(src[i])
            i += 1
            continue
        j = i
        while src[j] != "}":
            j += 1
        body = src[i + 1:j]
        # blocks: (label, preds, lines)
        blocks, cur = [], [None, [], []]
        for l in body:
            m = re.match(r"^([-a-zA-Z$._0-9]+):\s*(?:; preds = (.*))?$", l)
            if m:
                blocks.append(cur)
                cur = [m.group(1), [p.strip() for p in (m.group(2) or "").split(",") if p.strip()], []]
            else:
                cur[2].append(l)
        blocks.append(cur)
        for T in blocks:
            if T[0] is None or len(T[1]) != 1:
                continue
            H = T[1][0]
            ins = [l for l in T[2] if l.strip()]
            if not ins:
                continue
            br = re.match(r"^\s*br i1 (\S+), label (%s), label (%s)" % (NAME, NAME), ins[-1])
            if not br or H not in (br.group(2), br.group(3)):
                continue
            hb = [b for b in blocks if b[0] is not None and "%" + b[0] == H]
            if len(hb) != 1:
                continue
            hdefs = {}
            for l in hb[0][2]:
                m = re.match(r"^\s*(%s) = " % NAME, l)
                if m:
                    hdefs[m.group(1)] = deftype(l)
            tl = "%" + T[0]
            phis = [l for l in T[2] if re.match(r"^\s*%s = phi " % NAME, l)]
            rest = [l for l in T[2] if l not in phis]
            used = set()
            for l in rest:
                used |= set(re.findall(NAME + END, l.split(";")[0]))
            for b in blocks:
                for l in b[2]:
                    if re.match(r"^\s*%s = phi " % NAME, l):
                        used |= set(re.findall(r"\[ (%s), %s \]" % (NAME, re.escape(tl)), l))
            xs = sorted(x for x in used if x in hdefs and hdefs[x])
            if not xs:
                continue
            cp = {x: "%bcp." + x[1:] for x in xs}
            pat = re.compile("(%s)%s" % ("|".join(re.escape(x) for x in sorted(xs, key=len, reverse=True)), END))
            new = phis + ["  %s = phi %s [ %s, %s ]" % (cp[x], hdefs[x], x, H) for x in xs] \
                + [pat.sub(lambda q: cp[q.group(1)], l) for l in rest]
            T[2] = new
            pe = re.compile(r"\[ (%s), %s \]" % ("|".join(re.escape(x) for x in sorted(xs, key=len, reverse=True)),
                                                  re.escape(tl)))
            for b in blocks:
                b[2] = [pe.sub(lambda q: "[ %s, %s ]" % (cp[q.group(1)], tl), l)
                        if re.match(r"^\s*%s = phi " % NAME, l) and not (b is T and l in phis) else l for l in b[2]]
            nl, nc = nl + 1, nc + len(xs)
        out.append(src[i])
        for b in blocks:
            if b[0] is not None:
                out.append("%s:%s" % (b[0], ("                                           ; preds = " + ", ".join(b[1])) if b[1] else ""))
            out.extend(b[2])
        out.append("}")
        i = j + 1
    open(sys.argv[2], "w").write("\n".join(out))
    print("inject_copies: %d copies in %d latches" % (nc, nl))


if __name__ == "__main__":
    main()
