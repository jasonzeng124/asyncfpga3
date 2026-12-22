#!/usr/bin/env python3
"""if_check.py RESEARCH_DIR RESULTS_DIR REGEN_TXT -- audit T268: every landed if_ab task, from the raw files.

RESEARCH_DIR: a checkout at the if_ab farm commit (4205b40357); RESULTS_DIR: a cluster checkout's results/;
REGEN_TXT: my own regeneration (regen_fx.sh output: "K FORM arm|base rc=0 md5=... selects=N").
Per task: which fixture each form compiled (task.txt fixture md5 and arm forms, built_from.txt's lane md5 and
compile / netlist select counts, the memo tag in every form's result line, which names the memo row = the compile
input's md5), against the md5s I regenerated. Then arm / ctl pairs (N, N+20), ratio of lat_call_sum_ns.
"""
import math, os, re, sys
from collections import defaultdict

RD, RES, RG = sys.argv[1], sys.argv[2], sys.argv[3]
REQ = "if_ab"


def rd(p):
    try:
        with open(p, errors="replace") as f:
            return f.read()
    except OSError:
        return None


def kv(line):
    return dict(re.findall(r"(\w+)=(\S+)", line or ""))


regen = {}
for l in open(RG):
    m = re.match(r"(\S+) (\S+) (arm|base) rc=0 md5=(\w+) selects=(\d+)", l)
    if m:
        regen[(m.group(1), m.group(2), m.group(3))] = (m.group(4), int(m.group(5)))
tasks = [l.split() for l in rd(f"{RD}/research/data/ifconv/tasks.txt").splitlines() if l.strip() and not l.startswith("#")]
assert len(tasks) == 40
memo = {}
for f in ("research/data/ifconv/cache_if.tsv", "research/data/validation/autorw/cache_val.tsv", "research/data/autorw/cache_v11.tsv"):
    for l in rd(f"{RD}/{f}").splitlines():
        p = l.split("\t")
        if len(p) >= 6 and not l.startswith("#"):
            memo.setdefault(f, {})[p[0]] = (p[1], p[2], p[5])
st = {}
for l in (rd(f"{RES}/{REQ}/status.txt") or "").splitlines():
    p = l.split()
    if p and p[0].isdigit():
        st[int(p[0])] = p[1:]


def expected(k, v):
    """the forms suite_x4.sh will find, with my regenerated md5 / selects: x2 always; u4 / p8 where they differ from x2"""
    x2 = regen[(k, "x2", v)]
    out = {"x2": x2}
    for f in ("u4", "p8"):
        r = regen[(k, f, v)]
        if r[0] != x2[0]:
            out[f] = r
    return out


rows = {}
print("task\tkernel\tseed\tarm\tslurm\tstatus\tdraws\tbits\trule\tffmux\tform\tsdf\tlat\tluts\tff\tchecks")
for i, (k, s, sset, arm) in enumerate(tasks, 1):
    d = f"{RES}/{REQ}/{i}"
    res = rd(f"{d}/result.txt")
    srow = st.get(i, ["?"])
    if res is None:
        print(f"{i}\t{k}\t{s}\t{arm}\t{srow[0]}\tPENDING")
        continue
    a = kv(res.splitlines()[0])
    tt = rd(f"{d}/task.txt") or ""
    bf = rd(f"{d}/built_from.txt") or ""
    v = "arm" if arm == "if" else "base"
    exp = expected(k, v)
    chk = []
    # task.txt
    fx = re.search(r"fixture md5 (\w+)", tt).group(1)
    chk.append(("task fixture md5", fx == exp["x2"][0][:8], fx))
    if arm == "if":
        forms = dict(re.findall(r" (x2|u4|p8) (\w{8})", tt.split("arm forms:")[1])) if "arm forms:" in tt else {}
        chk.append(("task arm forms = regen forms", forms == {f: m[0][:8] for f, m in exp.items()}, forms))
        chk.append(("task says ifconv.patch committed", "HEAD^ + ifconv.patch" in tt, ""))
        chk.append(("memo cache_if", "memo research/data/ifconv/cache_if.tsv" in tt, ""))
    else:
        chk.append(("task flow at 4205b4035, no patch", "flow at 4205b4035;" in tt, ""))
    ff = re.search(r"bdc fast fall (\w+)", tt)
    ff = ff.group(1) if ff else "?"
    # built_from.txt
    lane = re.search(r"head (\w+) (.*?) fe_ifconv\.py: (\w+); its build/frontend/\S+ md5 (\w+)", bf)
    if lane:
        chk.append(("lane fe_ifconv.py", lane.group(3) == ("present" if arm == "if" else "absent"), lane.group(3)))
        chk.append(("lane head", ("arm fixtures (if_ab, local only)" in lane.group(2)) == (arm == "if"), lane.group(1)))
        chk.append(("lane build/frontend md5 (end of task) is a form of this arm", lane.group(4) in [m[0][:8] for m in exp.values()], lane.group(4)))
    else:
        chk.append(("lane line", False, "missing"))
    comp = dict((f.lstrip("_"), int(n)) for f, n in re.findall(r"form (_\w+): compile read selects (\d+)", bf))
    for f, n in comp.items():
        f2 = {"x2": "x2", "u4": "u4", "p8": "p8"}[f]
        chk.append((f"compile selects {f2} = regen fixture's", f2 in exp and n == exp[f2][1], f"{n} vs {exp.get(f2, ('-', '-'))[1]}"))
    for f in exp:
        chk.append((f"form {f} compiled", f in comp, ""))
    nl = re.findall(r"^(\S+) netlist fused-region selects: (\d+)", bf, re.M)
    for name, n in nl:
        f = {"su": "x2", "u4": "u4", "p8": "p8"}[name.split("_")[0]]
        chk.append((f"netlist {name} selects = compile's", int(n) == comp.get(f, -1), n))
    # memo tag of every form's result line = the memo row of this arm's fixture md5
    lines = {"x2": rd(f"{d}/result_x2.txt") or res}
    for f in ("u4", "p8"):
        r = rd(f"{d}/{f}/result.txt")
        if r:
            lines[f] = r
    for f, l in lines.items():
        rw = re.search(r"rw=(\S+)", l)
        want = exp.get(f)
        mrow = None
        if want:
            for tbl in memo.values():
                if want[0] in tbl:
                    mrow = tbl[want[0]]
        tag = f"none(memo@{mrow[2]})" if mrow else "?"
        chk.append((f"rw of form {f} = memo row of regen md5", rw and rw.group(1) == tag, rw.group(1) if rw else "-"))
    for key, good in (("status", "PASS"), ("bits", "EQUIVALENT"), ("rule", "clean")):
        chk.append((key, a.get(key) == good, a.get(key)))
    chk.append(("ffmux-clean", "ffmux-clean" in res, ""))
    chk.append(("slurm COMPLETED 0", srow[0] == "COMPLETED" and len(srow) > 2 and srow[2] == "0", "/".join(srow[:3])))
    bad = [f"{n}: {x}" for n, ok, x in chk if not ok]
    rows[i] = (k, s, arm, a, ff)
    print("\t".join(str(x) for x in (i, k, s, arm, "/".join(srow[:1] + srow[2:3]), a.get("status"), a.get("draws"), a.get("bits"), a.get("rule"),
                                      "clean" if "ffmux-clean" in res else "NOT", a.get("form"), a.get("sdf"), a.get("lat_call_sum_ns"),
                                      a.get("luts"), ff, f"{len(chk) - len(bad)}/{len(chk)} ok" + (" FAILED: " + "; ".join(bad) if bad else ""))))

print("\n# pairs: arm task N vs ctl task N+20 (same kernel, seed, checkout)")
per = defaultdict(list)
for i in range(1, 21):
    k, s = tasks[i - 1][:2]
    a, c = rows.get(i), rows.get(i + 20)
    if not a or not c:
        print(f"{k} s{s}: arm {'back' if a else 'PENDING'} (task {i}), ctl {'back' if c else 'PENDING'} (task {i + 20})")
        continue
    la, lc = a[3].get("lat_call_sum_ns"), c[3].get("lat_call_sum_ns")
    r = float(la) / float(lc)
    per[k].append(r)
    print(f"{k} s{s}: arm {la} ({a[3].get('form')}, ff {a[4]}) / ctl {lc} ({c[3].get('form')}, ff {c[4]}) = {r:.4f}")
print("\n# per kernel")
for k in dict.fromkeys(t[0] for t in tasks):
    rs = per.get(k, [])
    if rs:
        g = math.exp(sum(map(math.log, rs)) / len(rs))
        print(f"{k}: {len(rs)} of 4 pairs, geomean {g:.4f}, range {min(rs):.4f}-{max(rs):.4f}")
    else:
        print(f"{k}: 0 of 4 pairs back")
