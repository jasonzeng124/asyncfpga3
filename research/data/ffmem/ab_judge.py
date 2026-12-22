#!/usr/bin/env python3
"""ab_judge.py [REQ] [DIR] -- judge an A/B (default research/data/ffmem's, DIR = its data dir with tasks.txt) from the farm's results (origin/claude/cluster, fetched first).

Per task of tasks.txt that has a result: the arm's shipped line (status, draws, bits, rule, form, sdf,
lat_call_sum_ns) against v30's BUILD result of the same (kernel, seed): the result.txt of the farm task that the
shipped spec's header names ("farm results REQ/TASK"; README.md "The control's figure, pinned"). The shipped spec is
ours_v30.tsv's spec column (set h) or ours_val.tsv's (set v). ctl tasks: does today's checkout rebuild that record
(same sdf)? Prints one row per task, then per kernel the geomean ratio over the seeds back and the decision rule's
two tests (README "Decision rule"). Reads git only; writes nothing.
"""
import math, re, subprocess, sys
from collections import defaultdict

REQ = sys.argv[1] if len(sys.argv) > 1 else "ffm_ab2"
D = sys.argv[2] if len(sys.argv) > 2 else "research/data/ffmem"


def show(path):
    r = subprocess.run(["git", "show", f"origin/claude/cluster:{path}"], capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else None


def fields(line):
    return dict(re.findall(r"(\w+)=(\S+)", line or ""))


def specs():
    out = {}
    for tsv, st in (("research/data/headline38/ours_v30.tsv", "h"), ("research/data/validation/table/ours_val.tsv", "v")):
        rows = open(tsv).read().splitlines()
        hdr = rows[0].split("\t")
        for r in rows[1:]:
            c = dict(zip(hdr, r.split("\t")))
            if c.get("status") == "EDGE" or c.get("spec"):
                out[(st, c["kernel"], c["seed"])] = c["spec"]
    return out


def control(spec, k, s):
    try:
        head = open(spec).readline()
    except OSError:
        return None, "no spec file"
    m = re.search(r"farm results (\S+?)\)", head) or re.search(r"farm results (\S+)", head)
    if not m:
        return None, "no farm task in the spec header"
    ref = m.group(1).rstrip(":;,)")
    cands = [ref]
    m2 = re.match(r"part_\w+/(.+)_(\d+)$", ref)       # validation headers: part_x2/val_build_s1_14
    if m2:
        cands.append(f"{m2.group(1)}/{m2.group(2)}")
    for c in cands:
        txt = show(f"results/{c}/result.txt")
        if txt:
            for line in txt.splitlines():
                if line.startswith(f"{k} {s} "):
                    return fields(line), c
    return None, f"no result line for {k} {s} in {cands}"


def main():
    tasks = [l.split() for l in open(f"{D}/tasks.txt").read().splitlines() if l.strip() and not l.startswith("#")]
    sp = specs()
    st = show(f"results/{REQ}/status.txt") or ""
    print(f"# {REQ}: {re.search(r'state\s+(.*)', st).group(1) if 'state' in st else '?'}")
    print("task\tkernel\tseed\tset\tarm\tstatus\tbits\trule\tform\tsdf\tlat\tctl_task\tctl_lat\tctl_sdf\tratio\tnote")
    per = defaultdict(list)
    lost = []
    for i, (k, s, sset, arm) in enumerate(tasks, 1):
        res = show(f"results/{REQ}/{i}/result.txt")
        if res is None:
            continue
        a = fields(res.splitlines()[0] if res.strip() else "")
        spec = sp.get((sset, k, s))
        c, cref = control(spec, k, s) if spec else (None, "no shipped spec")
        note = ""
        ratio = ""
        if c and a.get("lat_call_sum_ns", "NA") not in ("NA", "") and c.get("lat_call_sum_ns", "NA") not in ("NA", ""):
            r = float(a["lat_call_sum_ns"]) / float(c["lat_call_sum_ns"])
            ratio = f"{r:.3f}"
            if arm != "ctl":
                per[k].append(r)
        if arm == "ctl" and c:
            note = "REPRODUCES" if a.get("sdf") == c.get("sdf") else f"sdf differs from the record ({c.get('sdf')})"
        if c and arm != "ctl":
            for key, good in (("status", "PASS"), ("bits", "EQUIVALENT"), ("rule", "clean")):
                if c.get(key) == good and a.get(key) != good:
                    lost.append((i, k, s, key, a.get(key)))
        if not c:
            note = cref
        print("\t".join(str(x) for x in (i, k, s, sset, arm, a.get("status", "?"), a.get("bits", "?"), a.get("rule", "?"),
                                          a.get("form", "?"), a.get("sdf", "?"), a.get("lat_call_sum_ns", "?"),
                                          cref if c else "-", c.get("lat_call_sum_ns", "?") if c else "-",
                                          c.get("sdf", "?") if c else "-", ratio, note)))
    print("\n# per kernel, the arm: geomean ratio over the seeds back (decision test 2: none above 1.03)")
    for k, rs in sorted(per.items()):
        g = math.exp(sum(math.log(r) for r in rs) / len(rs))
        print(f"{k}\t{len(rs)} seeds\tgeomean {g:.3f}\trange {min(rs):.3f}-{max(rs):.3f}{'\tABOVE 1.03' if g > 1.03 else ''}")
    print(f"\n# decision test 1 (no PASS / EQUIVALENT / clean rule lost against the control): "
          f"{'none lost so far' if not lost else lost}")


if __name__ == "__main__":
    main()
