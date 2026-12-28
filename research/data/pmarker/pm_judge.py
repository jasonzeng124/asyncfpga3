#!/usr/bin/env python3
"""pm_judge.py REQ DIR -- the P-marker A/B's own check, beside research/tools/ab_pair_ctl.py REQ DIR (tests 1 and 2).
Reads origin/claude/cluster:results/REQ/N/{result.txt, auto/*/log.txt} (fetch first); writes nothing.
Per (kernel, seed): every comparison the arm's auto_size.sh logged ("... P markers: new P=a on ... vs base P=b on ...:
<how>: lower | not lower"); a comparison CHANGED when the arm's verdict differs from what the old test (a < b) gives
(possible only on a "NOT one loop" line). Test 3 (README "The A/B"): a pair with no changed comparison must be the same
task twice -- the same sdf= / x4_sdf= / form= and lat_call_sum_ns as its ctl; a difference there means the patch changed
something besides the comparison. Also listed: "marker unknown" and "pmark.py failed" lines (expected: none).
Re-cut 2026-12-23 (helper heldab; README "Re-cut for flow v32"): tests 1 and 2 are computed HERE, on the KERNEL WINDOW at
ship (kwin=, ps; owner 2026-12-22 22:34, PROGRAM 4.1), not by research/tools/ab_pair_ctl.py (which falls back to the bench
figure): ratio arm / ctl of kwin; a pair where either side has no usable kwin is NA (never 0, never the bench figure in its
place); the bench lat_call_sum_ns ratio is a labelled column only. Test 1: no PASS / EQUIVALENT / clean lost against the
ctl. Test 2: no kernel's kwin geomean above 1.03; a kernel with fewer than 4 kwin pairs is UNDECIDED, not passed.
PM_LOCAL=ROOT reads ROOT/tN/... (or ROOT/N/...) instead of the farm's results (self-tests).
DROPPED 2026-12-23 before any result (README "Under gates ..."): edn_fir, countnegative, image_resize -- memory kernels, never
clean under signoff's gates, so auto_size's search never ships on them and their pairs test nothing; not filed, not read."""
import math, os, re, subprocess, sys
from collections import defaultdict
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../tools/kwin"))
from kwfield import kwin_ns, lat_ns, fmt   # noqa: E402

REQ, D = sys.argv[1], sys.argv[2]
LOCAL = os.environ.get("PM_LOCAL")


def _loc(p):   # results/REQ/N/rest -> ROOT/tN/rest or ROOT/N/rest
    m = re.match(r"results/[^/]+/(\d+)/?(.*)$", p)
    return [os.path.join(LOCAL, d, m.group(2)) for d in ("t" + m.group(1), m.group(1))] if m else []


def show(p):
    if LOCAL:
        for q in _loc(p):
            if os.path.isfile(q):
                return open(q).read()
        return None
    r = subprocess.run(["git", "show", "origin/claude/cluster:" + p], capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else None


def ls(p):
    if LOCAL:
        out = []
        for q in _loc(p):
            for dp, _, fs in os.walk(q):
                out += [os.path.join(p, os.path.relpath(os.path.join(dp, f), q)) for f in fs]
            if out:
                break
        return out
    r = subprocess.run(["git", "ls-tree", "-r", "--name-only", "origin/claude/cluster", p], capture_output=True, text=True)
    return r.stdout.split()


def res(i):
    t = show(f"results/{REQ}/{i}/result.txt")
    return dict(re.findall(r"(\w+)=(\S+)", t.splitlines()[0])) if t and t.strip() else None


tasks = [l.split() for l in open(f"{D}/tasks.txt").read().splitlines() if l.strip() and not l.startswith("#")]
DROPPED = {"edn_fir", "countnegative", "image_resize"}
side = defaultdict(dict)
for i, (k, s, st, arm) in enumerate(tasks, 1):
    if k in DROPPED:
        continue
    side[(k, s)]["ctl" if arm == "ctl" else "arm"] = i
bad3, unk, lost, per = [], [], [], defaultdict(list)
print("kernel\tseed\tarm\tctl\tcomparisons\tnot_one_loop\tchanged\tidentical(sdf,x4_sdf,form,lat,kwin,kwtail)\ttest3\t"
      "kwin_ns arm/ctl\tKWIN RATIO\tbench ratio (label only)")
for (k, s), d in sorted(side.items()):
    ai, ci = d.get("arm"), d.get("ctl")
    a, c = res(ai), res(ci)
    n = nol = ch = 0
    for f in ls(f"results/{REQ}/{ai}/auto"):
        if not f.endswith("/log.txt"):
            continue
        for l in (show(f) or "").splitlines():
            if "pmark.py failed" in l:
                unk.append(f"{k} s{s}: {l[:160]}")
            m = re.search(r"P markers: new P=(\d+) on .* vs base P=(\d+) on .*: (lower|not lower)$", l)
            if not m:
                continue
            n += 1
            if "marker unknown" in l:
                unk.append(f"{k} s{s}: {l[:160]}")
            old = "lower" if int(m.group(1)) < int(m.group(2)) else "not lower"
            if "NOT one loop" in l:
                nol += 1
                ch += m.group(3) != old
    same = None
    if a and c:
        keys = ("sdf", "x4_sdf", "form", "lat_call_sum_ns", "kwin", "kwtail")   # kwin / kwtail: research/data/kwin (absent = equal)
        same = all(a.get(x) == c.get(x) for x in keys)
    t3 = "-" if same is None else ("n/a (changed)" if ch else ("PASS" if same else "FAIL"))
    if t3 == "FAIL":
        bad3.append(f"{k} s{s} (arm task {ai}, ctl task {ci})")
    r = rb = None
    if a and c:
        ka, kc = kwin_ns(a), kwin_ns(c)
        r = ka / kc if ka is not None and kc else None
        la, lc = lat_ns(a), lat_ns(c)
        rb = la / lc if la is not None and lc else None
        per[k].append(r)
        for key, good in (("status", "PASS"), ("bits", "EQUIVALENT"), ("rule", "clean")):
            if c.get(key) == good and a.get(key) != good:
                lost.append(f"{k} s{s} {key}={a.get(key)} (arm task {ai}; ctl task {ci} {good})")
    kw = f"{fmt(kwin_ns(a), 3)}/{fmt(kwin_ns(c), 3)}" if a and c else "-"
    print(f"{k}\t{s}\t{ai}\t{ci}\t{n}\t{nol}\t{ch}\t{same}\t{t3}\t{kw}\t{'%.3f' % r if r else 'NA'}\t{'%.3f' % rb if rb else '-'}")
print("\n# per kernel: kwin geomean arm / ctl over the pairs with both windows")
worst, und = [], []
miss = [f"{k} s{s} {n} task {d.get(n)}" for (k, s), d in sorted(side.items()) for n in ("arm", "ctl") if d.get(n) and res(d[n]) is None]
for (k, s) in side:   # a kernel with no pair back is UNDECIDED (0 kwin pairs), not absent
    per.setdefault(k, [])
for k, rs in sorted(per.items()):
    ok = [x for x in rs if x]
    g = math.exp(sum(map(math.log, ok)) / len(ok)) if ok else None
    print(f"{k}\t{len(rs)} pairs\t{len(ok)} kwin pairs\tgeomean {'%.3f' % g if g else 'NA'}")
    if len(ok) < 4:
        und.append((k, len(ok)))
    if g and g > 1.03:
        worst.append((k, round(g, 3)))
print(f"\n# test 1 (nothing lost against the ctl): {'none lost' if not lost else '; '.join(lost)}")
print(f"# test 2 (kwin geomean > 1.03): {worst or 'none'}; UNDECIDED (fewer than 4 kwin pairs): {und or 'none'}")
print(f"# test 3 (no changed comparison -> the same task twice): {'PASS' if not bad3 else 'FAIL: ' + '; '.join(bad3)}")
print(f"# marker unknown / tool failures: {'none' if not unk else '; '.join(unk)}")
print(f"# missing results: {', '.join(miss) if miss else 'none'}")
