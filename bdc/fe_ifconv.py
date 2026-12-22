#!/usr/bin/env python3
"""fe_ifconv.py IN.ll OUT.ll OPT KERNEL -- bdc/frontend.sh step 4f: if-conversion of the KERNEL function's two-armed
diamonds and triangles into selects (ifconv helper 2026-12-22; research/data/validation/trace/valslow M7).

WHY: in a counted loop whose body is an if/else on a loaded value, the CFG form steers every value the arms touch into
the arms and merges it back at the join (control_merge + mux per value), so the loop index rides
load -> test -> branch -> join -> increment and trips never overlap (countnegative: 38.7 ns per element, ~21 ns of
it merges / muxes / steers / links). As selects, the arms are plain data paths and the index ring no longer waits for
the branch. LLVM's simplifycfg (step 4) folds small diamonds itself, but refuses (measured, LLVM 18 of
dynamatic/build/llvm-project) (a) an arm that reloads an address (a load through a pointer argument is not
speculatable: no dereferenceable attribute, and step 4 runs no CSE that would reuse the first load) and (b) a join with
more than 3 phis (FoldTwoEntryPHINode's fixed limit, at any -two-entry-phi-node-folding-threshold).

THE CONDITION (checked on the IR, per pattern; nothing else is converted):
  B ends in `br i1 %c, label %X, label %Y`, X != Y, and either
    diamond:  X and Y each have the one predecessor B, no phi, and end in `br label %J`, J not in {B, X, Y}; or
    triangle: one of X, Y is J and the other (the arm) has the one predecessor B, no phi, and ends in `br label %J`;
  J has each of the two sides (diamond: X, Y; triangle: B, the arm) once among its predecessors; it may have others
  (a join simplifycfg shares between a nested if / else and its parent);
  every instruction of every arm is
    - a pure integer operation: add sub mul shl lshr ashr and or xor icmp select zext sext trunc getelementptr
      (no division or remainder: a divider can fault on a discarded path; flags such as nsw / inbounds only make
      poison, which the select never picks on the discarded side), or
    - a non-volatile load of an address that B itself has already loaded (same type, the same address expression up
      to pure operations on the same values, flags ignored) with no store, call or fence in B after that load: the
      reload is replaced by B's load, which has the same value (no write can come between them: the arms hold no
      store);
  anything else in an arm (a store, a call, a divider, a load of an address B has not loaded, a phi) leaves the pattern
  as it is.
THE FORM: B keeps its body, then the arms' bodies (reloads dropped, their uses renamed to B's load), then one
`select i1 %c` per J phi (true side: the value arriving from X's side; none where both sides carry the same value).
If the two sides are J's only predecessors, J's body follows in B, X, Y (the arm) and J are deleted and J's
successors' phis name B; otherwise B ends in `br label %J`, the arms are deleted, and each J phi takes one entry from B
(the select) in place of the two sides' entries. Repeated until nothing converts, so a nested diamond is converted
inside first and its parent may then qualify. Every copy executed on a discarded path is pure (no effect, no fault).
FE_IFCONV_NEG=1, the negative control (wrong on purpose): an arm's store is accepted and moved to B, executed always.

The kernel's numbered locals are renamed %bdci.N (the deletion of numbered blocks would break LLVM's numbering); the
result is checked by `opt -passes=verify`. Nothing to convert: KERNEL is written out exactly as it came in.
Prints one line: the patterns converted (or why not), instructions before / after."""
import os
import re
import subprocess
import sys
import tempfile

PURE = {"add", "sub", "mul", "shl", "lshr", "ashr", "and", "or", "xor", "icmp", "select", "zext", "sext", "trunc",
        "getelementptr"}
FLAGS = {"nuw", "nsw", "inbounds", "exact", "disjoint", "nneg"}
NAME = r'%(?:"[^"]+"|[-a-zA-Z$._0-9]+)'
NEG = os.environ.get("FE_IFCONV_NEG") == "1"


def func_range(lines, name):
    start = None
    for i, l in enumerate(lines):
        if start is None and l.startswith("define") and re.search(r"@%s\(" % re.escape(name), l):
            start = i
        elif start is not None and l.startswith("}"):
            return start, i
    raise SystemExit("fe_ifconv: no function @%s" % name)


def rename_numbered(fl):
    """fl: the function's lines (define .. }). Numbered locals -> %bdci.N, numbered labels -> bdci.N:, and the
    unnamed entry block gets its implicit number as a label."""
    out = [re.sub(r"%(\d+)\b", r"%bdci.\1", fl[0])]
    nargs = len(re.findall(r"%bdci\.\d+", out[0]))
    body = fl[1:]
    first = next(i for i, l in enumerate(body) if l.strip() and not l.strip().startswith(";"))
    if not re.match(r'^("[^"]+"|[-a-zA-Z$._0-9]+):', body[first]):
        body = body[:first] + ["%d:" % nargs] + body[first:]
    for l in body:
        l = re.sub(r"%(\d+)\b", r"%bdci.\1", l)
        l = re.sub(r"^(\d+):", r"bdci.\1:", l)
        out.append(l)
    return out


def parse_blocks(fl):
    """[(label, [instruction lines])] of the function body fl[1:-1] (comments and blank lines dropped)."""
    blocks = []
    for l in fl[1:-1]:
        s = l.split(";")[0].rstrip() if not l.lstrip().startswith(";") else ""
        if not s.strip():
            continue
        m = re.match(r'^("[^"]+"|[-a-zA-Z$._0-9]+):', s)
        if m:
            blocks.append([m.group(1).strip('"'), []])
        else:
            blocks[-1][1].append(s)
    return blocks


def lab(x):
    return x.lstrip("%").strip('"')


def term_of(ins):
    return ins[-1].strip()


def succs(ins):
    t = term_of(ins)
    return [lab(x) for x in re.findall(r"label (%s)" % NAME, t)]


def opcode(l):
    m = re.match(r"^\s*(?:%s = )?(\w+)" % NAME, l)
    return m.group(1) if m else None


def defname(l):
    m = re.match(r"^\s*(%s) = " % NAME, l)
    return m.group(1) if m else None


def keyer(blocks):
    """key(name): the value's pure-expression key (operands replaced by their keys, flags dropped)."""
    defs = {}
    for _, ins in blocks:
        for l in ins:
            d = defname(l)
            if d:
                defs[d] = l
    memo = {}

    def key(v):
        if v in memo:
            return memo[v]
        memo[v] = v
        l = defs.get(v)
        if l is None or opcode(l) not in PURE:
            return v
        rhs = l.split(" = ", 1)[1].split(", !")[0]
        toks = [t for t in re.split(r"(\s+|,)", rhs) if t not in FLAGS]
        k = "(" + "".join(key(t) if re.fullmatch(NAME, t) else t for t in toks) + ")"
        memo[v] = k
        return k
    return key


def load_parts(l):
    m = re.match(r"^\s*(%s) = load (?!volatile)(.+?), ptr (%s)(?:,|$)" % (NAME, NAME), l)
    return (m.group(1), m.group(2), m.group(3)) if m else None


def try_convert(blocks, why, done):
    preds = {}
    for lb, ins in blocks:
        for s in succs(ins):
            preds.setdefault(s, []).append(lb)
    idx = {lb: i for i, (lb, _) in enumerate(blocks)}
    key = keyer(blocks)
    for lb, ins in blocks:
        m = re.match(r"^br i1 (%s), label (%s), label (%s)" % (NAME, NAME, NAME), term_of(ins))
        if not m:
            continue
        c, X, Y = m.group(1), lab(m.group(2)), lab(m.group(3))
        if X == Y or lb in (X, Y):
            continue
        arms, J = None, None

        def is_arm(a):
            ai = blocks[idx[a]][1]
            return preds.get(a) == [lb] and re.match(r"^br label (%s)$" % NAME, term_of(ai)) is not None

        def arm_target(a):
            return lab(re.match(r"^br label (%s)$" % NAME, term_of(blocks[idx[a]][1])).group(1))
        if is_arm(X) and is_arm(Y) and arm_target(X) == arm_target(Y):
            J, arms, sides = arm_target(X), [X, Y], [X, Y]
            if J in (lb, X, Y):
                continue
        elif is_arm(X) and arm_target(X) == Y:
            J, arms, sides = Y, [X], [X, lb]
        elif is_arm(Y) and arm_target(Y) == X:
            J, arms, sides = X, [Y], [lb, Y]
        else:
            continue
        pj = list(preds.get(J, []))
        if any(pj.count(x) != 1 for x in sides):
            continue
        # merge: J's predecessors are exactly the two sides, so J joins B; else (a join shared with other paths, as
        # simplifycfg leaves a nested if / else) J stays and its phis take one entry from B in place of the two
        merge = len(pj) == 2
        tag = "%s->%s%s" % (lb, J, "" if merge else " (shared join)")
        # B's loads usable for a reload: those with no store / call / fence after them in B
        bl, ok_loads = ins[:-1], {}
        for i, l in enumerate(bl):
            p = load_parts(l)
            if p and not any(opcode(x) in ("store", "call", "fence", "invoke", "atomicrmw", "cmpxchg")
                             for x in bl[i + 1:]):
                ok_loads[(p[1], key(p[2]))] = p[0]
        moved, ren, bad = [], {}, None
        for a in arms:
            for l in blocks[idx[a]][1][:-1]:
                op = opcode(l)
                if op == "phi":
                    bad = "%s: a phi in arm %s" % (tag, a)
                elif op in PURE:
                    moved.append(l)
                elif op == "load" and load_parts(l):
                    p = load_parts(l)
                    k = (p[1], key(p[2]))
                    if k in ok_loads:
                        ren[p[0]] = ok_loads[k]
                    else:
                        bad = "%s: arm %s loads an address B has not loaded (%s)" % (tag, a, l.strip()[:60])
                elif op == "store" and NEG:
                    moved.append(l)
                else:
                    bad = "%s: arm %s holds %s" % (tag, a, op)
                if bad:
                    break
            if bad:
                break
        if bad:
            if bad not in why:
                why.append(bad)
            continue
        # selects for J's phis
        jl = blocks[idx[J]][1]
        sel, rest, jphis = [], [], []
        for l in jl:
            if opcode(l) != "phi":
                rest.append(l)
                continue
            mm = re.match(r"^(\s*)(%s) = phi (.+?) (\[.*\])\s*$" % NAME, l)
            if mm is None:   # a join phi the regex cannot parse: refuse the pattern (formal A106), do not crash
                bad = "%s: join phi %s" % (tag, l.strip()[:50])
                break
            ent = [(v.strip(), lab(b)) for v, b in re.findall(r"\[\s*([^,\[\]]+),\s*(%s)\s*\]" % NAME, mm.group(4))]
            inc = dict((b, v) for v, b in ent)
            if len(inc) != len(pj) or any(x not in inc for x in sides):
                bad = "%s: join phi %s" % (tag, l.strip()[:50])
                break
            tv, fv = inc[sides[0]], inc[sides[1]]
            if tv == fv:   # the same value on both sides: no select
                if merge:
                    ren[mm.group(2)] = tv
                else:
                    keep = ["[ %s, %%%s ]" % (v, b) for v, b in ent if b not in sides] + ["[ %s, %%%s ]" % (tv, lb)]
                    jphis.append("%s%s = phi %s %s" % (mm.group(1), mm.group(2), mm.group(3), ", ".join(keep)))
                continue
            if merge:
                sel.append("%s%s = select i1 %s, %s %s, %s %s" % (mm.group(1), mm.group(2), c, mm.group(3), tv,
                                                                   mm.group(3), fv))
            else:
                sn = "%%bdcis%d.%s" % (len(done), mm.group(2)[1:].strip('"'))
                sel.append("%s%s = select i1 %s, %s %s, %s %s" % (mm.group(1), sn, c, mm.group(3), tv, mm.group(3), fv))
                keep = ["[ %s, %%%s ]" % (v, b) for v, b in ent if b not in sides] + ["[ %s, %%%s ]" % (sn, lb)]
                jphis.append("%s%s = phi %s %s" % (mm.group(1), mm.group(2), mm.group(3), ", ".join(keep)))
        if bad:
            if bad not in why:
                why.append(bad)
            continue
        if merge:
            new, drop = bl + moved + sel + rest, set(arms) | {J}
        else:
            new, drop = bl + moved + sel + ["  br label %%%s" % J], set(arms)
        nb = []
        for b2, i2 in blocks:
            if b2 == lb:
                nb.append([lb, new])
            elif b2 == J and not merge:
                nb.append([J, jphis + rest])
            elif b2 not in drop:
                nb.append([b2, i2])
        out = []
        for b2, i2 in nb:
            i3 = []
            for l in i2:
                for r, t in ren.items():
                    l = re.sub(re.escape(r) + r"(?![-a-zA-Z$._0-9])", t, l)
                if opcode(l) == "phi" and merge:
                    l = re.sub(r"(\[[^\[\]]*,\s*)%" + re.escape(J) + r"(\s*\])", lambda q: q.group(1) + "%" + lb + q.group(2), l)
                i3.append(l)
            out.append([b2, i3])
        blocks[:] = out
        done.append("%s %s (%d phi -> select, %d reload(s) reused)" % ("diamond" if len(arms) == 2 else "triangle",
                                                                       tag, len(sel), len(ren)))
        return True
    return False


def count(fl):
    return sum(1 for l in fl if re.match(r"^\s+(%s = |store |br |ret |call )" % NAME, l))


def main():
    src, dst, opt, kern = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4]
    text = open(src).read()
    lines = text.split("\n")
    a, b = func_range(lines, kern)
    n0 = count(lines[a:b + 1])
    fl = rename_numbered(lines[a:b + 1])
    blocks = parse_blocks(fl)
    done, why = [], []
    while try_convert(blocks, why, done):
        pass
    if not done:
        open(dst, "w").write(text)
        print("fe_ifconv: %s nothing converted%s; unchanged" % (kern, (" (" + "; ".join(why) + ")") if why else ""))
        return
    # the arms' address arithmetic for a reload is dead now: drop pure instructions nothing uses (step 4 ended in
    # dce, so these are the only dead ones)
    while True:
        used = set()
        for _, ins in blocks:
            for l in ins:
                rhs = l.split(" = ", 1)[1] if defname(l) else l
                used.update(re.findall(NAME, rhs))
        dead = [l for _, ins in blocks for l in ins if defname(l) and opcode(l) in PURE and defname(l) not in used]
        if not dead:
            break
        for bb in blocks:
            bb[1] = [l for l in bb[1] if l not in dead]
    body = [fl[0]]
    for lb, ins in blocks:
        body.append("%s:" % (lb if re.fullmatch(r"[-a-zA-Z$._0-9]+", lb) else '"%s"' % lb))
        body.extend(ins)
        body.append("")
    body.append("}")
    res_lines = lines[:a] + body + lines[b + 1:]
    with tempfile.TemporaryDirectory(prefix="fe_ifconv_") as tmp:
        out = os.path.join(tmp, "out.ll")
        open(out, "w").write("\n".join(res_lines))
        r = subprocess.run([opt, "-S", "-passes=verify", out], capture_output=True, text=True)
        if r.returncode:
            raise SystemExit("fe_ifconv: %s: the converted IR does not verify: %s" % (kern, r.stderr[-600:]))
    rl = r.stdout.split("\n")
    a2, b2 = func_range(rl, kern)
    open(dst, "w").write(r.stdout)
    print("fe_ifconv: %s %d pattern(s) converted: %s%s; %d -> %d instructions%s" % (
        kern, len(done), "; ".join(done), ("; not: " + "; ".join(why)) if why else "", n0, count(rl[a2:b2 + 1]),
        " [FE_IFCONV_NEG=1: stores accepted, WRONG ON PURPOSE]" if NEG else ""))


if __name__ == "__main__":
    main()
