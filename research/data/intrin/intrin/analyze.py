#!/usr/bin/env python3
"""analyze.py BASE NEW [FIXROOT] -- the survey's two runs (survey.sh: BASE = HEAD's bdc, NEW = with step 4i) compared.
1. intrinsics.tsv-style lines: per kernel, the llvm.* calls of its step-4 output (comp/step4.ll), in the kernel's own
   function and in main, and the kernel's calls of functions without a body; the forms' frontend rc in BASE and NEW.
2. byte identity: for every (form, kernel), every file both runs wrote in comp/ (but step4.ll, which survey.sh adds, and
   intrin.txt, which only NEW writes) compared byte for byte; a kernel step 4i did not rewrite must be identical.  The
   one masked difference: step 4d's random tempfile directory name in clang.opt.ll's ModuleID line (differs between two
   runs of HEAD itself; clang.opt.dep.ll, which step 6 reads, has the fixed path).
3. with FIXROOT (a tree holding cloud/fixtures and research/data/validation/fixtures): every committed fixture file
   compared with NEW's file of the same form / kernel / name (fixtures may lag HEAD's frontend: those that differ are
   compared with BASE too, so a difference that is HEAD's own is told apart from one step 4i made)."""
import os
import re
import sys
from collections import Counter

BASE, NEW = sys.argv[1], sys.argv[2]
FIX = sys.argv[3] if len(sys.argv) > 3 else None
FORMS = ["x2", "u4", "p8", "u8"]


def fcalls(path):
    cur, out = None, {}
    if not os.path.exists(path):
        return out
    text = open(path).read()
    defined = set(re.findall(r"^define [^\n]*@([-a-zA-Z$._0-9]+)\(", text, re.M))
    for l in text.split("\n"):
        m = re.match(r'^define .*@("?[^"(]+"?)\(', l)
        if m:
            cur = m.group(1).strip('"')
            continue
        if l.startswith("}"):
            cur = None
            continue
        if cur:
            for n in re.findall(r"call [^@]*@(llvm\.[A-Za-z0-9_.]+)\(", l):
                out.setdefault(cur, Counter())[n[5:]] += 1
            for n in re.findall(r"call [^@]*@((?!llvm\.)[-a-zA-Z$._0-9]+)\(", l):
                if n not in defined:
                    out.setdefault(cur, Counter())["@" + n + "(no body)"] += 1
    return out


def res(root):
    r = {}
    p = os.path.join(root, "results.tsv")
    for l in open(p):
        f = l.rstrip("\n").split("\t")
        if len(f) >= 3:
            r[(f[0], f[1])] = (f[2], f[3] if len(f) > 3 else "")
    return r


rb, rn = res(BASE), res(NEW)
kernels = sorted({k for (_, k) in rb})
print("# 1. intrinsic / external calls at step 4 (comp/step4.ll of the x2 run), and the frontend's rc per form "
      "(BASE -> NEW)")
print("# kernel\tkernel-function calls\tmain's llvm.* calls\t" + "\t".join(FORMS) + "\tstep 4i (NEW x2)")
for k in kernels:
    c = fcalls(os.path.join(BASE, "x2", k, "comp", "step4.ll"))
    kc = c.get(k, Counter())
    mc = Counter({x: n for x, n in c.get("main", Counter()).items() if not x.startswith("@")})  # llvm.* only
    rcs = []
    for F in FORMS:
        b = rb.get((F, k), ("-", ""))[0]
        n = rn.get((F, k), ("-", ""))[0]
        rcs.append(b if b == n else "%s->%s" % (b, n))
    it = os.path.join(NEW, "x2", k, "comp", "intrin.txt")
    il = open(it).read().strip() if os.path.exists(it) else "-"
    il = il.replace("fe_intrin: %s " % k, "")
    if kc or mc or any(x != "0" for x in rcs) or "rewrote" in il:
        print("%s\t%s\t%s\t%s\t%s" % (k, " ".join("%s x%d" % kv for kv in sorted(kc.items())) or "-",
                                       " ".join("%s x%d" % kv for kv in sorted(mc.items())) or "-",
                                       "\t".join(rcs), il))
print("# (kernels not listed: no llvm.* call and no call of a function without a body in the kernel's function, no llvm.*"
      " call in main, rc 0 in every form on both sides; main's calls of functions without a body (rand, ...) not shown)")

print("\n# 2. byte identity, BASE vs NEW, every comp/ file both wrote (step4.ll and intrin.txt excluded; ModuleID temp name masked)")
tot_same = tot_diff = 0
changed = []
ntmp = [0]
TMPDIR = re.compile(rb"; ModuleID = '[^'\n]*fe_(?:unroll|predicate|ifconv)_[A-Za-z0-9_]+/")
for F in FORMS:
    for k in kernels:
        bd, nd = os.path.join(BASE, F, k, "comp"), os.path.join(NEW, F, k, "comp")
        if not (os.path.isdir(bd) and os.path.isdir(nd)):
            continue
        fb = set(os.listdir(bd)) - {"step4.ll"}
        fn = set(os.listdir(nd)) - {"step4.ll", "intrin.txt"}
        diff, tmpn = [], []
        for x in sorted(fb & fn):
            vb, vn = open(os.path.join(bd, x), "rb").read(), open(os.path.join(nd, x), "rb").read()
            if vb != vn:
                if TMPDIR.sub(b"fe_TMP/", vb) == TMPDIR.sub(b"fe_TMP/", vn):
                    tmpn.append(x)   # only the random temp-dir name in the ModuleID line (HEAD differs run to run)
                else:
                    diff.append(x)
        ntmp[0] += bool(tmpn)
        only = sorted(fb ^ fn)
        rew = os.path.exists(os.path.join(nd, "intrin.txt")) and "rewrote" in open(os.path.join(nd, "intrin.txt")).read()
        if diff or only:
            tot_diff += 1
            changed.append((F, k, rew, diff, only))
        else:
            tot_same += 1
print("identical runs (form, kernel): %d; differing: %d.  Of the identical ones, %d differ only in clang.opt.ll's first"
      " line, `; ModuleID = '<TMPDIR>/fe_unroll_<random>/marked.ll'` (step 4d's tempfile name: HEAD's own run-to-run"
      " difference), masked here" % (tot_same, tot_diff, ntmp[0]))
for F, k, rew, diff, only in changed:
    print("  %s %s: step 4i %s; files differing: %s%s" % (F, k, "rewrote" if rew else "rewrote NOTHING (!)",
                                                         " ".join(diff), ("; only one side: " + " ".join(only)) if only else ""))
bad = [c for c in changed if not c[2]]
print("BYTE-IDENTITY %s: %d run(s) differ where step 4i rewrote nothing" % ("FAIL" if bad else "PASS", len(bad)))

if FIX:
    print("\n# 3. committed fixtures vs NEW (and vs BASE where NEW differs)")
    roots = [("cloud/fixtures/frontend", "x2"), ("cloud/fixtures/frontend_u4", "u4"), ("cloud/fixtures/frontend_p8", "p8"),
             ("research/data/validation/fixtures/frontend", "x2"), ("research/data/validation/fixtures/frontend_u4", "u4"),
             ("research/data/validation/fixtures/frontend_p8", "p8"), ("research/data/validation/fixtures/frontend_u8", "u8")]
    for rel, F in roots:
        d = os.path.join(FIX, rel)
        if not os.path.isdir(d):
            continue
        n = same = 0
        notes = []
        for k in sorted(os.listdir(d)):
            cd = os.path.join(d, k, "comp")
            if not os.path.isdir(cd):
                continue
            for x in sorted(os.listdir(cd)):
                n += 1
                fx = open(os.path.join(cd, x), "rb").read()
                pn = os.path.join(NEW, F, k, "comp", x)
                pb = os.path.join(BASE, F, k, "comp", x)
                vn = open(pn, "rb").read() if os.path.exists(pn) else None
                vb = open(pb, "rb").read() if os.path.exists(pb) else None
                if vn is not None and TMPDIR.sub(b"fe_TMP/", vn) == TMPDIR.sub(b"fe_TMP/", fx):
                    same += 1   # (ModuleID's temp-dir name masked, as in 2.)
                else:
                    notes.append("%s/%s: NEW %s, BASE %s" % (k, x, "missing" if vn is None else "differs",
                                                             "equal (step 4i's change)" if vb is not None and
                                                             TMPDIR.sub(b"fe_TMP/", vb) == TMPDIR.sub(b"fe_TMP/", fx) else
                                                             ("missing" if vb is None else "differs too (HEAD vs fixture)")))
        print("%s (%s): %d / %d files equal to NEW" % (rel, F, same, n))
        for x in notes:
            print("   " + x)
