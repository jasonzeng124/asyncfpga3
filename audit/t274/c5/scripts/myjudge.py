#!/usr/bin/env python3
"""myjudge.py RESULTS_ROOT REQ[,REQ] -- auditor's own re-judge of the selab A/B from the raw farm files.
Independent of research's sel_judge.py / tasks.txt adjacency: tasks are paired by (kernel, seed, form) read from each
task's own task.txt line 1; kwin is recomputed from kwinlog_*.txt (per batch: run 1's window = the first KWIN line of
the batch; per vector the median over draws; summed) and compared with result.txt's kwin=; per-vector windows and the
BENCHRES vectors (op0/op1) and outputs (sig/odata) are compared between the two arms of a pair.  Writes nothing."""
import glob, math, os, re, statistics as st, sys
from collections import defaultdict

ROOT, REQS = sys.argv[1], sys.argv[2].split(",")
CENSUS = sys.argv[3] if len(sys.argv) > 3 else None
TASKS = sys.argv[4] if len(sys.argv) > 4 else None


def kv(line):
    return dict(re.findall(r"(\w+)=(\S+)", line))


def rd(p):
    try:
        return open(p, errors="replace").read()
    except OSError:
        return None


def kwin_recompute(d):
    """-> (kwin_ps or None, why, {batch: median run-1 window}, {batch: (op0, op1, sig, odata) per draw set})"""
    files = sorted(glob.glob(f"{d}/kwinlog_*.txt"))
    if not files:
        return None, "no kwinlog", {}, {}
    per, vec, bad = defaultdict(list), defaultdict(set), []
    for f in files:
        pend = []
        nk = 0
        for l in open(f):
            if l.startswith("KWIN "):
                x = kv(l); nk += 1
                pend.append(int(x["win"]) if "win" in x and x.get("req") != "none" else None)
            elif l.startswith("BENCHRES "):
                x = kv(l); b = int(x["batch"]); n = int(x.get("n", -1))
                if None in pend or len(pend) != n or x.get("completed") != x.get("n"):
                    bad.append(f"{os.path.basename(f)}:b{b}")
                elif pend:
                    per[b].append(pend[0])
                vec[b].add((x.get("op0"), x.get("op1"), x.get("sig"), x.get("odata")))
                pend = []
        if nk == 0:
            bad.append(f"{os.path.basename(f)}:no-monitor")
    if bad:
        return None, "bad " + ",".join(bad[:3]), {}, vec
    if any(len(v) != len(files) for v in per.values()):
        return None, "partial", {}, vec
    med = {b: st.median(v) for b, v in per.items()}
    return sum(med.values()), "ok", med, vec


def task_info(d):
    t = rd(f"{d}/task.txt") or ""
    l1 = t.splitlines()[0] if t else ""
    m = re.search(r"task (\d+): kernel (\S+) seed (\S+) form (\S+) arm (\S+) \(flow v33 at (\S+)", l1)
    info = dict(dir=d, ok=bool(m))
    if not m:
        return info
    info.update(task=int(m.group(1)), k=m.group(2), s=m.group(3), form=m.group(4), arm=m.group(5), head=m.group(6))
    e = re.search(r"emits (\S+) \(census (\S+)\)", l1)
    info["emits"], info["census"] = (e.group(1), e.group(2)) if e else (None, None)
    p = re.search(r"selinit_v33.patch (\w+)", l1); info["patch"] = p.group(1) if p else None
    n = re.search(r"nextpnr (\w+)\)", l1); info["npnr"] = n.group(1) if n else None
    fx = re.search(r"fixture md5 (\w+)", l1); info["fixture"] = fx.group(1) if fx else None
    r = rd(f"{d}/result.txt") or ""
    info["res"] = kv(r.splitlines()[0]) if r.strip() else {}
    info["resline"] = r.splitlines()[0] if r.strip() else ""
    bf = rd(f"{d}/built_from.txt") or ""
    info["lanes"] = re.findall(r"lane (\S+) head (\w+) .*SEL_INIT-line: (\d+)", bf)
    c = re.search(r"compiled kernel.v md5 (\w+) \(emission check (\w+)\)", bf)
    info["compiled"] = (c.group(1), c.group(2)) if c else (None, None)
    info["links"] = re.findall(r"^(\S+) init links (\d+) muxes (\d+)", bf, re.M)
    # draws: every draw PASS n/n and EQUIVALENT
    dr = rd(f"{d}/draws.txt") or ""
    info["draws"] = [(re.search(r":: (\w+) (\d+)/(\d+)", l), "VERDICT: EQUIVALENT" in l) for l in dr.splitlines() if l.startswith("draw ")]
    eq = rd(f"{d}/equiv.txt") or ""
    info["equiv"] = re.findall(r"VERDICT: (\w+)", eq)
    info["kw"], info["kwwhy"], info["kwvec"], info["vec"] = kwin_recompute(d)
    return info


def main():
    census = {}
    if CENSUS:
        for l in open(CENSUS):
            f = l.rstrip("\n").split("\t")
            if len(f) > 9 and f[1] == "yes":
                census.setdefault(f[0], []).append((int(f[4]), f[8], f[9]))
    tasklines = []
    if TASKS:
        tasklines = [l.split() for l in open(TASKS) if l.strip() and not l.startswith("#")]
    TAG = {"x2": "frontend", "x4": "frontend_u4", "x8": "frontend_u8", "p8": "frontend_p8"}
    infos, missing = [], []
    for rq in REQS:
        for d in sorted(glob.glob(f"{ROOT}/{rq}/[0-9]*"), key=lambda p: int(os.path.basename(p))):
            i = task_info(d); i["rq"] = rq; i["dirn"] = int(os.path.basename(d))
            if not i["ok"] or not i.get("res"):
                missing.append((rq, i["dirn"], "no task.txt line / result")); continue
            infos.append(i)
    pairs = defaultdict(dict)
    problems = []
    for i in infos:
        if i["task"] != i["dirn"]:
            problems.append(f"{i['rq']}/{i['dirn']}: task.txt says task {i['task']}")
        if tasklines:
            tl = tasklines[i["task"] - 1]
            if tl[:5] != [i["k"], i["s"], i["form"], i["arm"], i["emits"]]:
                problems.append(f"{i['rq']}/{i['dirn']}: tasks.txt line {i['task']} {tl[:5]} != task.txt {i['k'], i['s'], i['form'], i['arm'], i['emits']}")
        key = (i["k"], i["s"], i["form"])
        if i["arm"] in pairs[key]:
            problems.append(f"duplicate arm {i['arm']} for {key}: {pairs[key][i['arm']]['dir']} and {i['dir']}")
        pairs[key][i["arm"]] = i
    hdr = ["kernel", "seed", "form", "tasks", "status s/c", "bits s/c", "rule s/c", "draws s/c(all PASS+EQ)", "ctl_fail/flip s|c",
           "sdf s/c", "kwin s/c (ps, result)", "recomputed==result", "kwin ratio", "per-vector ratio min/med/max",
           "vectors+outputs equal", "emits=census=compiled", "init links s|c (census)", "lanes s|c SEL_INIT", "npnr", "notes"]
    print("\t".join(hdr))
    per = defaultdict(list)
    lost = []
    for key in sorted(pairs, key=lambda k: (min(x["task"] for x in pairs[k].values()))):
        p = pairs[key]
        a, c = p.get("sel"), p.get("ctl")
        notes = []
        if not a or not c:
            print("\t".join(map(str, key)) + "\tUNPAIRED " + ",".join(p)); per[f"{key[0]} {key[2]}"].append(None); continue
        if c["task"] != a["task"] + 1:
            notes.append(f"ctl task {c['task']} not sel+1")
        ra, rc = a["res"], c["res"]
        for f in ("status", "bits", "rule"):
            if rc.get(f) in ("PASS", "EQUIVALENT", "clean") and ra.get(f) != rc.get(f):
                lost.append((key, f, ra.get(f), rc.get(f)))
        def drs(i):
            ds = i["draws"]
            return f"{len(ds)}:" + ("ok" if ds and all(m and m.group(1) == "PASS" and m.group(2) == m.group(3) and e for m, e in ds) else "BAD")
        cf = lambda r: f"{r.get('ctl_fail')}/{r.get('ctl_flip')}"
        ka, kc = a["kw"], c["kw"]
        rka, rkc = int(ra.get("kwin", "0")) if ra.get("kwin", "").isdigit() else None, int(rc.get("kwin", "0")) if rc.get("kwin", "").isdigit() else None
        same = (ka == rka, kc == rkc)
        if not all(same):
            notes.append(f"recomputed kwin {ka}/{kc} vs result {rka}/{rkc} ({a['kwwhy']}/{c['kwwhy']})")
        r = (ka / kc) if ka and kc else None
        per[f"{key[0]} {key[2]}"].append(r)
        vr = []
        for b in sorted(set(a["kwvec"]) & set(c["kwvec"])):
            vr.append(a["kwvec"][b] / c["kwvec"][b])
        vstr = f"{min(vr):.3f}/{st.median(vr):.3f}/{max(vr):.3f} (n={len(vr)})" if vr else "-"
        # vectors and outputs: one (op0, op1, sig, odata) per batch across all draws, equal between arms
        veq = set(a["vec"]) == set(c["vec"]) and all(len(a["vec"][b]) == 1 and a["vec"][b] == c["vec"][b] for b in a["vec"])
        if not veq:
            notes.append("vectors/outputs differ between arms or between draws")
        em = []
        for i in (a, c):
            want = None
            cr = census.get(f"{TAG[i['form']]}_{i['k']}")
            if cr:
                want = cr[0][2] if i["arm"] == "sel" else cr[0][1]
                if len(cr) > 1:
                    notes.append(f"census has {len(cr)} rows for {TAG[i['form']]}_{i['k']}")
            em.append(i["emits"] == i["census"] == i["compiled"][0] == i["compiled"][1] == want)
        cl = census.get(f"{TAG[key[2]]}_{key[0]}", [(None,)])[0][0]
        la = sorted(set(int(n) for _nm, n, _m in a["links"])); lc = sorted(set(int(n) for _nm, n, _m in c["links"]))
        if la != [cl] or lc != [0]:
            notes.append(f"init links sel {la} ctl {lc} census {cl}")
        lanes_a = sorted(set(x[2] for x in a["lanes"])); lanes_c = sorted(set(x[2] for x in c["lanes"]))
        heads_a = sorted(set(x[1] for x in a["lanes"])); heads_c = sorted(set(x[1] for x in c["lanes"]))
        if lanes_a != ["1"] or lanes_c != ["0"]:
            notes.append(f"lane SEL_INIT sel {lanes_a} ctl {lanes_c}")
        if heads_c != [c["head"]] or heads_a != [a["head"]]:
            notes.append(f"lane heads sel {heads_a} (task {a['head']}) ctl {heads_c} (task {c['head']})")
        if a["npnr"] != c["npnr"]:
            notes.append("nextpnr differs")
        if a["fixture"] != c["fixture"]:
            notes.append("fixture md5 differs")
        mux_a = sorted(set(m for _n, _l, m in a["links"])); mux_c = sorted(set(m for _n, _l, m in c["links"]))
        if mux_a != mux_c:
            notes.append(f"muxes sel {mux_a} ctl {mux_c}")
        row = [key[0], key[1], key[2], f"{a['rq']}/{a['task']}|{c['task']}", f"{ra.get('status')}/{rc.get('status')}",
               f"{ra.get('bits')}/{rc.get('bits')}", f"{ra.get('rule')}/{rc.get('rule')}", f"{drs(a)}|{drs(c)}",
               f"{cf(ra)}|{cf(rc)}", f"{ra.get('sdf')}/{rc.get('sdf')}", f"{rka}/{rkc}", f"{same[0]}/{same[1]}",
               f"{r:.4f}" if r else "NA", vstr, str(veq), f"{em[0]}/{em[1]}", f"{la}|{lc} ({cl})",
               f"{lanes_a}|{lanes_c}", "same" if a["npnr"] == c["npnr"] else "DIFF", "; ".join(notes) or "-"]
        print("\t".join(map(str, row)))
    print()
    print("kernel form\tpairs\tkwin pairs\tgeomean\tarith mean\trange")
    for k, rs in per.items():
        ok = [x for x in rs if x]
        g = math.exp(sum(map(math.log, ok)) / len(ok)) if ok else None
        print(f"{k}\t{len(rs)}\t{len(ok)}\t{g:.4f}\t{sum(ok)/len(ok):.4f}\t{min(ok):.3f}-{max(ok):.3f}" if ok else f"{k}\t{len(rs)}\t0\tNA")
    print(f"\nlost PASS/EQUIVALENT/clean: {lost or 'none'}")
    print(f"problems: {problems or 'none'}")
    print(f"tasks with no task.txt/result: {missing or 'none'}")
    print(f"sdf md5s unique across all tasks: {len(set(i['res'].get('sdf') for i in infos))} of {len(infos)}")


if __name__ == "__main__":
    main()
