#!/usr/bin/env python3
"""fe_exitmerge.py IN.ll OUT.ll OPT KERNEL -- bdc/frontend.sh step 4h (ON, no knob; exitmerge
helper 2026-12-22; research/data/trace37 binary_search, M7 family, break form): ONE exit steer per trip for a loop whose
body has an early exit and whose latch block holds only total pure integer ops (v2, exitwide helper 2026-12-22: formal
A107's Q4 widening and Q5 refusals; v1 took only a latch of the induction update and its bound test).

WHY: in `for (i = C0; i < N; i += S) if (a[i] == x) break;` LLVM leaves two blocks per trip: the header H (load,
compare, the BREAK branch) and the latch T (i += S, i + S < N, the back-edge branch). In bdc's dataflow the index then
passes the break steer, then T's increment and bound test, then a second steer, then the header's control merge and
the index fork's select link before the next trip's address (binary_search: 23.80 / 25.92 ns per trip against
Dynamatic's 19.14, all on the rising edge; trace37). Here T's pure instructions move into H, where they run in
parallel with the load, and H ends in ONE branch on "the trip continues" (= H would have gone to T and T back to H):
the latch block, its link and its steer leave the loop's cycle. Which exit was taken is told apart after the loop.

THE CONDITION (checked on the IR, per loop; nothing else is rewritten):
  L1. Two blocks H != T form the loop: H ends `br i1 %f, label %A1, label %A2` with {A1, A2} = {T, E1}, E1 not in
      {H, T}; T ends `br i1 %c, label %B1, label %B2` with {B1, B2} = {H, E2}, E2 not in {H, T}; T's one predecessor
      is H (once); T appears once among H's predecessors. (So the loop is exactly {H, T}; E1 = E2 is allowed.)
  L2. THE EARLY EXIT: %f is defined in H (by an instruction, not a phi); H holds no store, call, invoke, fence,
      atomicrmw, cmpxchg, va_arg and no volatile access (loads are allowed: nothing in H moves or is added).
  L3. THE LATCH IS TOTAL AND PURE (formal A107 Q4: merge_sound needs only that T never faults, writes only its own
      registers, and that %f reads none of them -- L2 gives the last). Besides its branch T holds only
        one-entry phis  `%x = phi TY [ v, %H ]` (copies: every use of %x reads v, so they leave with T), and
        instructions whose opcode is one of  add sub mul shl lshr ashr and or xor icmp select zext sext trunc,
        with any flags (nuw / nsw / exact / disjoint can only make a result poison: on the trip that leaves by E1 that
        result is the select's other arm, and on the C's path T computed it too).
      NOT allowed (the loop is left as it is): udiv / sdiv / urem / srem (they fault: formal's ctl_T_faults), load,
      store, call, fence, atomics, getelementptr, freeze, phis of more than one entry, anything else. %c, T's branch
      condition, may be any i1 value T, H or the code before the loop computes; T's ops may read anything that
      dominates T. (v1's latch -- at most `%in = add %i, C`, %i a phi of H fed by %in, and `%c = icmp %in-or-%i,
      <constant or a value from outside the loop>` -- is the special case; such loops are taken as v1 took them,
      byte for byte, with v1's printed text. The update / bound-test detection is kept only where something needs it:
      FE_EXITMERGE_NEG=nexti's choice of the induction phi, and the printed line, which marks a loop v1 would not
      take `latch widened: OPS`.)
  L4. REFUSALS THAT KEEP THE TEXT PARSE EXACT (formal A107 Q5): (1) succs() reads a block's last line only, so the
      whole kernel is written out unchanged when its function holds a switch / indirectbr / callbr, or any block
      whose last line is not a one-line br / ret / unreachable; (2) phi_entries drops constant-expression entries, so
      a loop is left as it is when a phi of H, T, E1 or E2 parses to another number of entries than its block has
      predecessors.
THE FORM (exact: every instruction runs in the same order on the C's path; only T's total pure ops, which cannot fault,
run additionally on the trip that leaves by E1):
  H: its body, then T's instructions in T's order (T's one-entry phis replaced, everywhere, by their values), then
       %go = select i1 %f, i1 V1, i1 V2    ; Vk = %c if Ak = T, else the value of %c that leaves T's loop
       br i1 %go, label B1', label B2'     ; T's own polarity and loop metadata; H in place of T's H, X in place of E2
     i.e. the loop continues exactly when H would have gone to T and T back to H. The select is LLVM's poison-safe
     logical form: when %f leaves by E1, %c (computed off the C's path, possibly poison under nuw / nsw / exact) is
     not the chosen operand; when the trip continues or leaves by E2, %c is the value T computed in the C.
     H's phis take their T entries from H (T's values now sit in H, which the back edge now leaves).
  X (the exit, H its only predecessor; on the C's path %f still holds the value of the trip that left):
     E1 != E2:  X = `br i1 %f, label A1', label A2'` (T replaced by E2): E1 when the C left by H, E2 when by T;
                E1's phis take their H entry from X, E2's their T entry; the values are unchanged (H dominates X).
     E1 = E2 = E with exactly the predecessors {H, T}: no new block; each phi of E becomes
                `select i1 %f, <the value from A1's side>, <the value from A2's side>` (the side that is T gives
                the phi's T entry, the other its H entry), and E's one predecessor is H;
     E1 = E2 = E with other predecessors: X holds those selects and `br label %E`; E's phis take the select from X
                in place of their H and T entries.
     So at each exit every live-out has its C value: the phi's own entry for that exit (e.g. i itself when found,
     i + S or a constant at the bound), and values of H / T used past the loop are those of the last trip, as in the C
     (T's values are defined in H now, which dominates X and E2).
  Loops are rewritten one at a time until none qualifies. Nothing to rewrite: KERNEL is written out exactly as it came
  in. The kernel's numbered locals are renamed %bdcm.N (deleting T would break LLVM's numbering); the result must pass
  `opt -passes=verify`.
ORDER: frontend.sh runs this after 4d / 4e / 4g (and 4c): 4d / 4e see the loop as the C has it (a two-block counted
loop with an early exit; 4d's unroll and 4e's predication do not change because of this step), and after step 4g's
prefetch of the same loop (T then holds only its branch: L3 accepts it) the two compose.
FE_EXITMERGE_NEG (negative controls, WRONG ON PURPOSE): =exit, X (or the selects) take the OTHER exit's branch / value;
=nexti, at the E1 exit a live-out that is the induction phi %i reads the update %in (the next i) in its place (the phi
of v1's bound test when there is one, else every phi of H whose T entry is `add %i, C`; a loop with no such live-out at
E1 is rewritten correctly: the mutant cannot fail there); =pol, %go's exit constant inverted (the merged branch goes
on looping on a trip that should leave by E1; added in v2 for loops where nexti cannot fail).
Prints one line: the loops rewritten (or why not), instructions before / after."""
import os
import re
import subprocess
import sys
import tempfile

LATCH_OPS = {"add", "sub", "mul", "shl", "lshr", "ashr", "and", "or", "xor", "icmp", "select", "zext", "sext", "trunc"}
EFFECT = {"store", "call", "invoke", "fence", "atomicrmw", "cmpxchg", "va_arg", "callbr"}
MULTILINE = {"switch", "indirectbr", "callbr"}
ONELINE_TERM = {"br", "ret", "unreachable"}
NAME = r'%(?:"[^"]+"|[-a-zA-Z$._0-9]+)'
NEG = os.environ.get("FE_EXITMERGE_NEG", "")


def func_range(lines, name):
    start = None
    for i, l in enumerate(lines):
        if start is None and l.startswith("define") and re.search(r"@%s\(" % re.escape(name), l):
            start = i
        elif start is not None and l.startswith("}"):
            return start, i
    raise SystemExit("fe_exitmerge: no function @%s" % name)


def rename_numbered(fl):
    """fl: the function's lines (define .. }). Numbered locals -> %bdcm.N, numbered labels -> bdcm.N:, and the unnamed
    entry block gets its implicit number as a label (as fe_ifconv.py)."""
    out = [re.sub(r"%(\d+)\b", r"%bdcm.\1", fl[0])]
    nargs = len(re.findall(r"%bdcm\.\d+", out[0]))
    body = fl[1:]
    first = next(i for i, l in enumerate(body) if l.strip() and not l.strip().startswith(";"))
    if not re.match(r'^("[^"]+"|[-a-zA-Z$._0-9]+):', body[first]):
        body = body[:first] + ["%d:" % nargs] + body[first:]
    for l in body:
        l = re.sub(r"%(\d+)\b", r"%bdcm.\1", l)
        l = re.sub(r"^(\d+):", r"bdcm.\1:", l)
        out.append(l)
    return out


def parse_blocks(fl):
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


def succs(ins):
    return [lab(x) for x in re.findall(r"label (%s)" % NAME, ins[-1])]


def opcode(l):
    m = re.match(r"^\s*(?:%s = )?(\w+)" % NAME, l)
    return m.group(1) if m else None


def defname(l):
    m = re.match(r"^\s*(%s) = " % NAME, l)
    return m.group(1) if m else None


def phi_entries(l):
    """[(value, block)] of a phi line."""
    m = re.match(r"^\s*%s = phi (?:\w+ )*?(\S+) (\[.*\])\s*$" % NAME, l)
    return [(v.strip(), lab(b)) for v, b in re.findall(r"\[\s*([^,\[\]]+),\s*(%s)\s*\]" % NAME, m.group(2))] if m else None


def phi_type(l):
    return re.match(r"^\s*%s = phi (.+?) \[" % NAME, l).group(1)


def is_const(v):
    return re.fullmatch(r"-?\d+|true|false", v) is not None


def try_merge(blocks, why, done):
    preds = {}
    for lb, ins in blocks:
        for s in succs(ins):
            preds.setdefault(s, []).append(lb)
    idx = {lb: i for i, (lb, _) in enumerate(blocks)}
    where = {}
    for lb, ins in blocks:
        for l in ins:
            d = defname(l)
            if d:
                where[d] = lb
    for T, tins in blocks:
        mt = re.match(r"^\s*br i1 (%s), label (%s), label (%s)(.*)$" % (NAME, NAME, NAME), tins[-1])
        if not mt or preds.get(T, []) == [] or len(preds[T]) != 1:
            continue
        H = preds[T][0]
        c, B1, B2, meta = mt.group(1), lab(mt.group(2)), lab(mt.group(3)), mt.group(4)
        if H == T or H not in (B1, B2) or B1 == B2:
            continue
        E2 = B2 if B1 == H else B1
        if E2 in (H, T):
            continue
        hins = blocks[idx[H]][1]
        mh = re.match(r"^\s*br i1 (%s), label (%s), label (%s)\s*$" % (NAME, NAME, NAME), hins[-1])
        if not mh:
            continue
        f, A1, A2 = mh.group(1), lab(mh.group(2)), lab(mh.group(3))
        if T not in (A1, A2) or A1 == A2:
            continue
        E1 = A2 if A1 == T else A1
        tag = "%s/%s" % (H, T)
        if E1 in (H, T):
            continue
        if preds.get(H, []).count(T) != 1:
            why.append("%s: T is not once among H's predecessors" % tag)
            continue
        # L2: the early exit's condition is H's own; H has no effect
        if where.get(f) != H or any(opcode(l) == "phi" and defname(l) == f for l in hins):
            why.append("%s: the exit condition %s is not computed in H" % (tag, f))
            continue
        bad = [opcode(l) for l in hins[:-1] if opcode(l) in EFFECT or " volatile " in l]
        if bad:
            why.append("%s: H holds %s" % (tag, bad[0]))
            continue
        # L4 (2), formal A107 Q5: every phi of H, T, E1, E2 parsed to one entry per predecessor (phi_entries drops a
        # constant-expression entry: the rewrite below would then lose it)
        short = None
        for B in dict.fromkeys((H, T, E1, E2)):
            for l in blocks[idx[B]][1]:
                if opcode(l) == "phi":
                    ent = phi_entries(l)
                    if ent is None or len(ent) != len(preds.get(B, [])):
                        short = "%s: a phi of %s parses to %s entries for %d predecessors (%s)" % (
                            tag, B, "no" if ent is None else len(ent), len(preds.get(B, [])), l.strip()[:50])
                        break
            if short:
                break
        if short:
            why.append(short)
            continue
        # L3 (v2): the latch is total and pure -- one-entry phis (copies) and LATCH_OPS only
        hphis = {defname(l): l for l in hins if opcode(l) == "phi"}
        allins = {defname(l): l for _, ins in blocks for l in ins if defname(l)}
        tbody = tins[:-1]
        tphis = [l for l in tbody if opcode(l) == "phi"]
        tops = [l for l in tbody if opcode(l) != "phi"]
        copies = {defname(l): phi_entries(l)[0][0] for l in tphis}   # one entry each, from H (L1, L4)
        bad = [l for l in tops if opcode(l) not in LATCH_OPS or not defname(l)]
        if bad:
            why.append("%s: the latch holds %s (not a total pure op)" % (tag, bad[0].strip()[:50]))
            continue

        def res(v):
            """v with T's one-entry phis (copies) followed to their values."""
            k = 0
            while v in copies and k < len(copies):
                v, k = copies[v], k + 1
            return v

        def induction(v):
            """(%i, C) if v is `add iW %i, C` with %i a phi of H whose T entry is v (through T's copies)."""
            l = allins.get(v)
            if l is None or opcode(l) != "add" or where.get(v) not in (H, T):
                return None
            m = re.match(r"^\s*%s = add (?:(?:nuw|nsw) )*(i\d+) (\S+), (\S+)$" % NAME, l)
            if not m:
                return None
            x, y = m.group(2), m.group(3)
            for i, k in ((x, y), (y, x)):
                if i in hphis and is_const(k):
                    ent = phi_entries(hphis[i])
                    if ent and [res(vv) for vv, bb in ent if bb == T] == [v] and phi_type(hphis[i]) == m.group(1):
                        return i, k
            return None
        # v1's shape (the update and the bound test, nothing else): kept to choose nexti's phi and to mark the
        # loops v1 would not take; it no longer decides anything for the arm
        cr = res(c)
        lc = allins.get(cr)
        mc = re.match(r"^\s*%s = icmp (\w+) (i\d+) (\S+), (\S+)$" % NAME, lc) if lc and opcode(lc) == "icmp" \
            and where.get(cr) in (H, T) else None
        upd = None
        for a, bnd in (((mc.group(3), mc.group(4)), (mc.group(4), mc.group(3))) if mc else ()):
            if a in hphis:                       # the test reads the phi %i: its update is the phi's T entry
                tv = [res(vv) for vv, bb in (phi_entries(hphis[a]) or []) if bb == T]
                ind = induction(tv[0]) if len(tv) == 1 else None
                cand = (tv[0], a) if ind and ind[0] == a else None
            else:                                # the test reads the update %in
                ind = induction(a)
                cand = (a, ind[0]) if ind else None
            if cand and (is_const(bnd) or (re.fullmatch(NAME, bnd) and where.get(bnd) not in (H, T))):
                upd = cand                       # (%in, %i)
                break
        v1shape = (not tphis and upd is not None and all(defname(l) in (upd[0], c) for l in tbody)
                   and len(tbody) == len({defname(l) for l in tbody}))
        widened = "" if v1shape else "; latch widened: %s" % ", ".join(
            ([("%d one-entry phi(s)" % len(tphis))] if tphis else []) + [opcode(l) for l in tops] or ["empty"])
        # ---- the rewrite ----
        if copies:                               # T's copies leave with T: every use reads the copied value
            rc = {k: res(k) for k in copies}
            pat = re.compile(r"(%s)(?![-a-zA-Z$._0-9])" % "|".join(re.escape(k) for k in sorted(rc, key=len, reverse=True)))
            for bb in blocks:
                bb[1] = [pat.sub(lambda q: rc[q.group(1)], l) for l in bb[1] if not (bb[0] == T and opcode(l) == "phi")]
            hins, tins = blocks[idx[H]][1], blocks[idx[T]][1]
            tbody, c = tins[:-1], cr
        n = len(done)
        cont_on_true = B1 == H                    # T continues when %c is true
        exitc = "false" if cont_on_true else "true"
        if NEG == "pol":
            exitc = "true" if exitc == "false" else "false"
        V = [c if a == T else exitc for a in (A1, A2)]
        go = "%%bdcm.go%d" % n
        E, merge_in_E = E1, False
        if E1 == E2:
            merge_in_E = sorted(preds.get(E, [])) == sorted([H, T])
        X = "bdcm.x%d" % n
        tgt = X if (E1 != E2 or not merge_in_E) else E
        nh = hins[:-1] + tbody + ["  %s = select i1 %s, i1 %s, i1 %s" % (go, f, V[0], V[1]),
                                  "  br i1 %s, label %%%s, label %%%s%s" % (go, H if B1 == H else tgt,
                                                                          H if B2 == H else tgt, meta)]

        nexti = {}
        if NEG == "nexti":                       # the phi %i -> its update %in, at the E1 exit
            if upd is not None:
                nexti = {upd[1]: upd[0]}
            else:
                for i, l in hphis.items():
                    tv = [res(vv) for vv, bb in (phi_entries(l) or []) if bb == T]
                    if len(tv) == 1 and (induction(tv[0]) or (None,))[0] == i:
                        nexti[i] = tv[0]

        def e1val(v):
            return nexti.get(v, v)
        newblocks, extra_blocks = [], []
        for lb, ins in blocks:
            if lb == T:
                continue
            if lb == H:
                nins = []
                for l in nh:
                    if opcode(l) == "phi":
                        l = re.sub(r"(\[[^\[\]]*,\s*)%" + re.escape(T) + r"(\s*\])", lambda q: q.group(1) + "%" + H + q.group(2), l)
                    nins.append(l)
                newblocks.append([lb, nins])
                if tgt == X:
                    if E1 != E2:
                        a1, a2 = (E2 if A1 == T else E1), (E2 if A2 == T else E1)
                        if NEG == "exit":
                            a1, a2 = a2, a1
                        xb = ["  br i1 %s, label %%%s, label %%%s" % (f, a1, a2)]
                    else:
                        xb = ["__SEL__", "  br label %%%s" % E]
                    newblocks.append([X, xb])
                continue
            newblocks.append([lb, list(ins)])
        # phis of E1 / E2 / E
        sels, same = [], {}
        for bb in newblocks:
            lb, ins = bb
            if lb not in (E1, E2):
                continue
            out = []
            for l in ins:
                if opcode(l) != "phi":
                    out.append(l)
                    continue
                ent = phi_entries(l)
                d, ty = defname(l), phi_type(l)
                emap = dict((b, v) for v, b in ent)
                if E1 != E2:
                    if lb == E1:
                        l = re.sub(r"\[\s*([^,\[\]]+),\s*%" + re.escape(H) + r"\s*\]",
                                   lambda q: "[ %s, %%%s ]" % (e1val(q.group(1).strip()), X), l)
                    else:
                        l = re.sub(r"(\[[^\[\]]*,\s*)%" + re.escape(T) + r"(\s*\])", lambda q: q.group(1) + "%" + X + q.group(2), l)
                    out.append(l)
                    continue
                vh, vt = e1val(emap[H]), emap[T]
                s1 = vh if A1 != T else vt
                s2 = vh if A2 != T else vt
                if NEG == "exit":
                    s1, s2 = s2, s1
                if merge_in_E and s1 == s2:     # the same value at both exits: no select, the phi's uses read it
                    same[d] = s1
                elif merge_in_E:
                    out.append("  %s = select i1 %s, %s %s, %s %s" % (d, f, ty, s1, ty, s2))
                else:
                    sn = "%%bdcm.sel%d.%s" % (n, d[1:].strip('"'))
                    if s1 == s2:
                        sn = s1
                    else:
                        sels.append("  %s = select i1 %s, %s %s, %s %s" % (sn, f, ty, s1, ty, s2))
                    keep = ["[ %s, %%%s ]" % (v, b) for v, b in ent if b not in (H, T)] + ["[ %s, %%%s ]" % (sn, X)]
                    out.append("  %s = phi %s %s" % (d, ty, ", ".join(keep)))
            bb[1] = out
        for bb in newblocks:
            if bb[0] == X and bb[1][0] == "__SEL__":
                bb[1] = sels + bb[1][1:]
        if same:
            for bb in newblocks:
                bb[1] = [re.sub(r"(%s)(?![-a-zA-Z$._0-9])" % "|".join(re.escape(k) for k in same),
                                lambda q: same[q.group(1)], l) for l in bb[1]]
        blocks[:] = newblocks
        done.append("%s exits %s%s (%s)" % (tag, E1, "" if E1 == E2 else " / " + E2,
                                           "one exit, phis -> selects" if E1 == E2 and merge_in_E else
                                           ("exit block X: selects" if E1 == E2 else "exit block X: dispatch on the break test")) + widened)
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
    # L4 (1), formal A107 Q5: succs() reads a block's last line only -- refuse the kernel on any terminator it could
    # misread (a switch / indirectbr / callbr, or any block not ending in a one-line br / ret / unreachable)
    odd = ["%s holds %s" % (lb, opcode(l)) for lb, ins in blocks for l in ins if opcode(l) in MULTILINE]
    odd += ["%s ends in `%s`" % (lb, ins[-1].strip()[:40] if ins else "") for lb, ins in blocks
            if not ins or opcode(ins[-1]) not in ONELINE_TERM]
    if odd:
        open(dst, "w").write(text)
        print("fe_exitmerge: %s nothing rewritten (a terminator succs() cannot read: %s); unchanged" % (
            kern, "; ".join(list(dict.fromkeys(odd))[:3])))
        return
    while try_merge(blocks, why, done):
        pass
    why = list(dict.fromkeys(why))
    if not done:
        open(dst, "w").write(text)
        print("fe_exitmerge: %s nothing rewritten%s; unchanged" % (kern, (" (" + "; ".join(why) + ")") if why else ""))
        return
    body = [fl[0]]
    for lb, ins in blocks:
        body.append("%s:" % (lb if re.fullmatch(r"[-a-zA-Z$._0-9]+", lb) else '"%s"' % lb))
        body.extend(ins)
        body.append("")
    body.append("}")
    res_lines = lines[:a] + body + lines[b + 1:]
    with tempfile.TemporaryDirectory(prefix="fe_exitmerge_") as tmp:
        out = os.path.join(tmp, "out.ll")
        open(out, "w").write("\n".join(res_lines))
        r = subprocess.run([opt, "-S", "-passes=verify", out], capture_output=True, text=True)
        if r.returncode:
            raise SystemExit("fe_exitmerge: %s: the rewritten IR does not verify: %s" % (kern, r.stderr[-600:]))
    rl = r.stdout.split("\n")
    if rl and rl[0].startswith("; ModuleID") and lines and lines[0].startswith("; ModuleID"):
        rl[0] = lines[0]   # opt names the temporary file there: keep the input's, so the output is deterministic (as 4g)
    a2, b2 = func_range(rl, kern)
    open(dst, "w").write("\n".join(rl))
    print("fe_exitmerge: %s %d loop(s) given one exit: %s%s; %d -> %d instructions%s" % (
        kern, len(done), "; ".join(done), ("; not: " + "; ".join(why)) if why else "", n0, count(rl[a2:b2 + 1]),
        " [FE_EXITMERGE_NEG=%s: WRONG ON PURPOSE]" % NEG if NEG else ""))


if __name__ == "__main__":
    main()
