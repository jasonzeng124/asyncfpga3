#!/usr/bin/env python3
"""rulec_cmp.py REF CAND [--cand-root DIR] [--cand-tree DIR] [--exact] [-v] -- compare one sizing round's proposals with
the frozen corpus (research/data/speed/rulec/corpus/NAME.tar.xz, made by gen_round.sh from corner_audit.py at HEAD
e1a3615e58).

REF   a corpus round: NAME.tar.xz, or the directory it unpacks to (NAME/ with knobs.txt).
CAND  the candidate's round directory, laid out like the corpus round:
        CAND/rule_0.20/{sizes.vh,negative_sized.tsv,lines.tsv[,report.txt,verify.txt,tighten.log,skew.log,arb_fork.log]}
        CAND/rule_0.31/...   CAND/rule/{sizes.vh,negative_sized.tsv} (merge_rules.py of the two)   [CAND/stdout_B.txt]

OUTCOME (the bar, owner 22:23 / 22:25 UTC: judge by outcomes, compute at full precision, trace every difference):
  sizes   every line of rule_B/sizes.vh (B = each band) and of the merged rule/sizes.vh:
          SAME   same element count;
          NEAR   one element LONGER where the reference's own text shows the requirement within 1 ps of the boundary:
                 its lines.tsv "why" is exactly "bound by K (X ps left)" with X <= 1 (merged file: in every band whose
                 proposal sets the merged value);
          TRACE  any other one-element difference (shorter, or longer on a line bound elsewhere, "floor 1", PAD /
                 verify / trim histories): it must be traced (port bug, or the Python's rounding: then the port stands);
          DIFF   two or more elements, or a line only one side has.
  negatives  rows of rule_B/negative_sized.tsv and rule/negative_sized.tsv keyed (rule, key, the merged file's corner
          column, n-th repeat):
          SAME equal row; NEAR margin within 1 ps (incl. a row one side lacks whose margin is within 1 ps of 0) with the
          same fix; DIFF otherwise.
  OUTCOME = the worst of all items. Exit 0 if SAME or NEAR, 1 if TRACE, 2 if DIFF.
EXACT / ROWS / LOGS (byte comparison after normalization, information; --exact makes EXACT the exit criterion: 0 iff
SAME): the reference's run root (knobs.txt "run_root") and the candidate's (--cand-root, default CAND) become "@RUN";
the reference tree (knobs.txt "reference_tree") and --cand-tree become "@TREE"; stdout drops "WALL " lines and skew's
"walk() compiled / in Python" line. Nothing else.
  EXACT  rule_B/sizes.vh, rule_B/negative_sized.tsv, rule_B/lines.tsv, rule/sizes.vh, rule/negative_sized.tsv
  ROWS   rule_B/report.txt, rule_B/verify.txt
  LOGS   rule_B/tighten.log, rule_B/skew.log, rule_B/arb_fork.log, stdout_B.txt
Prints one line: NAME OUTCOME=... EXACT=... ROWS=... LOGS=...; -v also prints every non-SAME outcome item and the first
differing line of each non-SAME file."""
import os, re, shutil, subprocess, sys, tempfile

RANK = {"SAME": 0, "NEAR": 1, "TRACE": 2, "DIFF": 3}
BOUND = re.compile(r"^bound by .* \((-?\d+) ps left\)$")

def load_knobs(d):
    k = {}
    for ln in open(os.path.join(d, "knobs.txt")):
        a, _, b = ln.rstrip("\n").partition(" ")
        k[a] = b
    return k

def norm(text, subs, stdout):
    for a, b in subs:
        if a:
            text = text.replace(a, b)
    if stdout:
        text = "".join(l for l in text.splitlines(True)
                       if not l.startswith("WALL ") and not re.match(r"^skew: walk\(\) (compiled|in Python)", l))
    return text

def sizes(p):
    if not os.path.exists(p):
        return None
    out = {}
    for ln in open(p):
        m = re.match(r"`define\s+(\S+)\s+(\d+)", ln)
        if m:
            out[m.group(1)] = int(m.group(2))
    return out

def lines(p):
    out = {}
    if os.path.exists(p):
        for ln in list(open(p))[1:]:
            f = ln.rstrip("\n").split("\t")
            if len(f) >= 8:
                out[f[0]] = (int(f[2]), f[7])          # proposed, why
    return out

def negs(p):
    if not os.path.exists(p):
        return None
    out, seen = {}, {}
    for ln in list(open(p))[1:]:
        f = ln.rstrip("\n").split("\t")
        if len(f) >= 4:
            k = (f[0], f[2] + (" @" + f[4] if len(f) >= 5 and f[4] else "")); seen[k] = seen.get(k, 0) + 1
            out[k + (seen[k],)] = (int(f[1]), f[3])
    return out

def near_longer(why):
    m = BOUND.match(why or "")
    return m is not None and int(m.group(1)) <= 1

def cmp_sizes(name, r, c, ok_longer, items):
    if r is None or c is None:
        items.append(("DIFF", name, "missing file")); return
    for mac in sorted(set(r) | set(c)):
        if mac not in r or mac not in c:
            items.append(("DIFF", name, "%s only in %s" % (mac, "ref" if mac in r else "cand"))); continue
        d = c[mac] - r[mac]
        if d == 0:
            continue
        if abs(d) >= 2:
            items.append(("DIFF", name, "%s ref %d cand %d" % (mac, r[mac], c[mac])))
        elif d == 1 and ok_longer(mac):
            items.append(("NEAR", name, "%s ref %d cand %d (ref requirement within 1 ps)" % (mac, r[mac], c[mac])))
        else:
            items.append(("TRACE", name, "%s ref %d cand %d" % (mac, r[mac], c[mac])))

def cmp_negs(name, r, c, items):
    if r is None or c is None:
        items.append(("DIFF", name, "missing file")); return
    for k in sorted(set(r) | set(c)):
        a, b = r.get(k), c.get(k)
        if a == b:
            continue
        if a and b and a[1] == b[1] and abs(a[0] - b[0]) <= 1:
            items.append(("NEAR", name, "%s %s: ref %+d cand %+d" % (k[0], k[1], a[0], b[0])))
        elif (a is None and abs(b[0]) <= 1) or (b is None and abs(a[0]) <= 1):
            items.append(("NEAR", name, "%s %s: only %s, margin %+d" % (k[0], k[1], "ref" if b is None else "cand", (a or b)[0])))
        else:
            items.append(("DIFF", name, "%s %s: ref %s cand %s" % (k[0], k[1], a, b)))

def main():
    args = sys.argv[1:]
    verbose, exact = "-v" in args, "--exact" in args
    args = [a for a in args if a not in ("-v", "--exact")]
    opt = {}
    for o in ("--cand-root", "--cand-tree"):
        if o in args:
            i = args.index(o); opt[o] = args[i + 1]; del args[i:i + 2]
    ref, cand = args[0], os.path.abspath(args[1])
    tmp = None
    if ref.endswith(".tar.xz"):
        tmp = tempfile.mkdtemp(prefix="rulec_cmp_")
        subprocess.run(["tar", "-C", tmp, "-xJf", ref], check=True)
        ref = os.path.join(tmp, os.listdir(tmp)[0])
    k = load_knobs(ref)
    rroot = k["run_root"]; rtree = k["reference_tree"].split("(")[-1].rstrip(")").strip()
    croot = os.path.abspath(opt.get("--cand-root", cand)); ctree = opt.get("--cand-tree")
    bands = k.get("bands", "0.20 0.31").split()
    # OUTCOME
    items = []
    rl = {b: lines(os.path.join(ref, "rule_%s/lines.tsv" % b)) for b in bands}
    rs = {b: sizes(os.path.join(ref, "rule_%s/sizes.vh" % b)) or {} for b in bands}
    for b in bands:
        f = "rule_%s/sizes.vh" % b
        cmp_sizes(f, rs[b], sizes(os.path.join(cand, f)), lambda mac, b=b: near_longer(rl[b].get(mac, (0, ""))[1]), items)
        f = "rule_%s/negative_sized.tsv" % b
        cmp_negs(f, negs(os.path.join(ref, f)), negs(os.path.join(cand, f)), items)
    rm = sizes(os.path.join(ref, "rule/sizes.vh"))
    def merged_ok(mac):
        setters = [b for b in bands if rs[b].get(mac) == rm.get(mac)]
        return bool(setters) and all(near_longer(rl[b].get(mac, (0, ""))[1]) for b in setters)
    cmp_sizes("rule/sizes.vh", rm, sizes(os.path.join(cand, "rule/sizes.vh")), merged_ok, items)
    cmp_negs("rule/negative_sized.tsv", negs(os.path.join(ref, "rule/negative_sized.tsv")),
             negs(os.path.join(cand, "rule/negative_sized.tsv")), items)
    worst = max([i[0] for i in items], key=RANK.get, default="SAME")
    cnt = {t: sum(1 for i in items if i[0] == t) for t in ("NEAR", "TRACE", "DIFF")}
    out = [k["name"], "OUTCOME=%s%s" % (worst, "" if worst == "SAME" else "(" + ",".join("%s %d" % (t, n) for t, n in cnt.items() if n) + ")")]
    if verbose:
        for i in items:
            print("  %-5s %s: %s" % i)
    # EXACT / ROWS / LOGS
    tiers = {"EXACT": [], "ROWS": [], "LOGS": []}
    for b in bands:
        tiers["EXACT"] += ["rule_%s/%s" % (b, f) for f in ("sizes.vh", "negative_sized.tsv", "lines.tsv")]
        tiers["ROWS"] += ["rule_%s/%s" % (b, f) for f in ("report.txt", "verify.txt")]
        tiers["LOGS"] += ["rule_%s/%s" % (b, f) for f in ("tighten.log", "skew.log", "arb_fork.log")] + ["stdout_%s.txt" % b]
    tiers["EXACT"] += ["rule/sizes.vh", "rule/negative_sized.tsv"]
    exact_ok = True
    for t, files in tiers.items():
        bad = []
        for f in files:
            rp, cp = os.path.join(ref, f), os.path.join(cand, f)
            if not os.path.exists(cp):
                bad.append("MISSING:" + f); continue
            so = f.startswith("stdout_")
            ra = norm(open(rp, errors="surrogateescape").read(), [(rroot, "@RUN"), (rtree, "@TREE")], so)
            ca = norm(open(cp, errors="surrogateescape").read(), [(croot, "@RUN"), (ctree, "@TREE")], so)
            if ra != ca:
                bad.append(f)
                if verbose:
                    rl_, cl_ = ra.splitlines(), ca.splitlines()
                    i = next((i for i in range(max(len(rl_), len(cl_))) if i >= len(rl_) or i >= len(cl_) or rl_[i] != cl_[i]), None)
                    print("  %s line %s:\n    ref : %s\n    cand: %s" % (f, i + 1 if i is not None else "-",
                          rl_[i] if i is not None and i < len(rl_) else "<eof>", cl_[i] if i is not None and i < len(cl_) else "<eof>"))
        out.append("%s=%s" % (t, "SAME(%d)" % len(files) if not bad else "DIFF:" + ",".join(bad)))
        if t == "EXACT" and bad:
            exact_ok = False
    print(" ".join(out))
    if tmp:
        shutil.rmtree(tmp)
    if exact:
        sys.exit(0 if exact_ok else 1)
    sys.exit({"SAME": 0, "NEAR": 0, "TRACE": 1, "DIFF": 2}[worst])

main()
