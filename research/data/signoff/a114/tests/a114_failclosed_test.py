#!/usr/bin/env python3
"""a114_failclosed_test.py TREE SO_DIR OUT [--neg] -- signoff_joindip.py (formal A114 F2) must FAIL CLOSED: a row whose
two corners' records do not line up is "FAIL" with a reason, never a pass and never a number.

Copies SO_DIR's {slow,fast}.tsv and {slow,fast}/twin/result.json (a patched sign-off of a route with A'j rows) to OUT,
and breaks the SLOW record of up to three A'j rows, one defect each, picking rows that PASS unbroken where it can:
  (1) one node dropped from a launch's own-request derivation (the walks differ between the corners),
  (2) every pair's margin raised by 1 ps (the row's minimum pair margin is no longer the TSV's margin; the tool can
      check only the minimum against the TSV, so a non-binding pair alone is not a defect it claims to see),
  (3) the row's record removed (no record at one corner).
Runs TREE's signoff_joindip.py on OUT. PASS iff each broken row is FAIL with an empty dip and a non-empty note, and every
other row is byte-identical to the tool's output on the unbroken copy (the defects do not leak). --neg: nothing broken
(the same rows checked): the broken-row checks must then FAIL."""
import csv, json, os, shutil, subprocess, sys
tree, so, out = sys.argv[1], sys.argv[2], sys.argv[3]
neg = "--neg" in sys.argv
tool = os.path.join(tree, "research", "tools", "signoff_joindip.py")


def copy(dst):
    for c in ("slow", "fast"):
        os.makedirs(os.path.join(dst, c, "twin"), exist_ok=True)
        shutil.copy(os.path.join(so, c + ".tsv"), os.path.join(dst, c + ".tsv"))
        shutil.copy(os.path.join(so, c, "twin", "result.json"), os.path.join(dst, c, "twin", "result.json"))


def run(d):
    r = subprocess.run([sys.executable, tool, d], stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
    if r.returncode:
        sys.exit("a114_failclosed_test: tool exit %d: %s" % (r.returncode, r.stderr[-400:]))
    return {x["key"]: x for x in csv.DictReader(open(os.path.join(d, "joindip.tsv")), delimiter="\t")}


ref_d, bad_d = os.path.join(out, "ref"), os.path.join(out, "broken")
shutil.rmtree(out, ignore_errors=True)
copy(ref_d)
copy(bad_d)
ref = run(ref_d)
order = sorted(ref, key=lambda k: (ref[k]["verdict_b"] != "pass", k))     # passing rows first
p = os.path.join(bad_d, "slow", "twin", "result.json")
js = json.load(open(p))
dip = js["r"]["aj_dip"]
broken = {}
for k in order:
    par = k.split(" ", 1)[1]
    rec = dip.get(par)
    if rec is None or ref[k]["dip"] == "":
        continue
    n = len(broken)
    if n == 0:
        S = next((s for s, v in sorted(rec["S"].items()) if v.get("own") and len(v["own"]["n"]) > 1), None)
        if S is None:
            continue
        if not neg:
            for w in ("own", "cred"):                # its last node dropped, in both walks (with / without credit)
                d_ = rec["S"][S].get(w)
                if d_:
                    d_["n"] = d_["n"][:-1]
                    d_["t"] = {t: i for t, i in d_["t"].items() if i < len(d_["n"])}
        broken[k] = "a node dropped from %s's own walk" % S.split(".udut.")[-1]
    elif n == 1:
        if not neg:
            for x in rec["pairs"]:
                x[2] += 1
                x[3] += 1
        broken[k] = "every pair margin +1 ps"
    elif n == 2:
        if not neg:
            del dip[par]
        broken[k] = "the SLOW record removed"
    else:
        break
json.dump(js, open(p, "w"))
got = run(bad_d)
bad = []
for k in sorted(ref):
    g = got.get(k, {})
    if k in broken:
        ok = g.get("verdict_b") == "FAIL" and g.get("dip") == "" and g.get("note", "") != ""
        print("%s broken (%s): ref %s dip %s -> %s dip %r note %r" % (
            "ok " if ok else "BAD", broken[k], ref[k]["verdict_b"], ref[k]["dip"], g.get("verdict_b"), g.get("dip"),
            g.get("note", "")[:90]))
    else:
        ok = g == ref[k]
        print("%s untouched %s: %s" % ("ok " if ok else "BAD", k.replace("bridge_i.udut.", ""),
                                       "identical" if ok else "CHANGED"))
    if not ok:
        bad.append(k)
ok = len(broken) >= 2 and not bad
print("%s A114 fail-closed: %d row(s), %d broken, %d wrong" % ("PASS" if ok else "FAIL", len(ref), len(broken), len(bad)))
sys.exit(0 if ok else 1)
