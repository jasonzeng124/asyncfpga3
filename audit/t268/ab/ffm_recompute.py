#!/usr/bin/env python3
"""ffm_recompute.py RESEARCH_DIR RESULTS_DIR [REQ]  -- audit T268's own recomputation of ffm_ab2.

Independent of research/data/ffmem/ab_judge.py: reads only raw files.
  RESEARCH_DIR: a checkout of the research branch (tasks.txt, ours_v30.tsv, ours_val.tsv, the spec files);
                the farm ran 8b5a9d81c4; none of these files differ between it and 40cb99c87a (checked by git diff).
  RESULTS_DIR:  a checkout's results/ dir of origin/claude/cluster.
Per task: the raw result.txt line, task.txt, built_from.txt, status.txt row; the control = the v30 farm record named
in the shipped spec's header (my own parse), its task.txt and its result line; the spec's SDF=. Prints a TSV of every
task, then the per-kernel geomeans and the decision rule's two tests applied as README states them.
Secondary columns: the ratio against the edge row's lat_ship (the request's original READ line) and against the ctl
task (seed 1), for sensitivity only.
"""
import math, os, re, sys
from collections import defaultdict

RD, RES = sys.argv[1], sys.argv[2]
REQ = sys.argv[3] if len(sys.argv) > 3 else "ffm_ab2"


def rd(p):
    try:
        with open(p, errors="replace") as f:
            return f.read()
    except OSError:
        return None


def kv(line):
    return dict(re.findall(r"(\w+)=(\S+)", line or ""))


def tsv(path):
    rows = rd(path).splitlines()
    h = rows[0].split("\t")
    return [dict(zip(h, r.split("\t"))) for r in rows[1:] if r.strip()]


tasks = [l.split() for l in rd(f"{RD}/research/data/ffmem/tasks.txt").splitlines() if l.strip() and not l.startswith("#")]
assert len(tasks) == 85, len(tasks)
edge = {}
for path, st in (("research/data/headline38/ours_v30.tsv", "h"), ("research/data/validation/table/ours_val.tsv", "v")):
    for c in tsv(f"{RD}/{path}"):
        key = (st, c["kernel"], c["seed"])
        assert key not in edge, key
        edge[key] = c

status_rows = {}
st_txt = rd(f"{RES}/{REQ}/status.txt") or ""
for l in st_txt.splitlines():
    p = l.split()
    if p and p[0].isdigit():
        status_rows[int(p[0])] = p[1:]


def control_of(spec_path, k, s):
    """my parse of the spec header -> (farm dir, result fields, task.txt first line, spec SDF, spec FASM, why)"""
    sp = rd(f"{RD}/{spec_path}")
    if sp is None:
        return None, None, None, None, None, "spec file missing"
    head = sp.splitlines()[0]
    sdf = re.search(r"^SDF=(\S+)", sp, re.M)
    fasm = re.search(r"^FASM=(\S+)", sp, re.M)
    sdf, fasm = (sdf.group(1) if sdf else None), (fasm.group(1) if fasm else None)
    m = re.search(r"\(farm results ([^)\s]+)\)", head)
    if not m:
        m2 = re.search(r"\(([^)]*)\)", head)
        return None, None, None, sdf, fasm, "header names no farm task: " + (m2.group(1) if m2 else head[:80])
    ref = m.group(1)
    m3 = re.match(r"part_\w+/(val_build_\w+?)_(\d+)$", ref)
    d = f"{m3.group(1)}/{m3.group(2)}" if m3 else ref
    res = rd(f"{RES}/{d}/result.txt")
    if res is None:
        return d, None, None, sdf, fasm, f"no result.txt in results/{d}"
    line = [l for l in res.splitlines() if l.startswith(f"{k} {s} ")]
    if len(line) != 1:
        return d, None, None, sdf, fasm, f"{len(line)} lines for {k} {s} in results/{d}"
    tt = (rd(f"{RES}/{d}/task.txt") or "").splitlines()
    return d, kv(line[0]), (tt[0] if tt else ""), sdf, fasm, "ok"


rows, per, per_edge, lost, problems = [], defaultdict(list), defaultdict(list), [], []
ctl_by_kernel = {}
print("task\tkernel\tseed\tset\tarm\tslurm\tstatus\tdraws\tbits\trule\tffmux\tform\tsdf\tlat\tnvec\tfx_md5\tlane_ffm\tlinkff\trfast_ship"
      "\tctl_dir\tctl_task_kernel_seed\tctl_form\tctl_status\tctl_bits\tctl_rule\tctl_sdf\tspec_sdf\tctl_lat\tctl_nvec\tctl_fx_md5\tratio\tratio_vs_edge_lat_ship\tnote")
for i, (k, s, sset, arm) in enumerate(tasks, 1):
    d = f"{RES}/{REQ}/{i}"
    res = rd(f"{d}/result.txt")
    srow = status_rows.get(i, ["(not in status.txt)"])
    slurm = "/".join(srow[:1] + srow[2:3])
    if res is None:
        problems.append((i, k, s, arm, "NO RESULT DIR/FILE", slurm))
        print(f"{i}\t{k}\t{s}\t{sset}\t{arm}\t{slurm}\tNO-RESULT")
        continue
    first = res.splitlines()[0] if res.strip() else ""
    a = kv(first)
    if not first.startswith(f"{k} {s} "):
        problems.append((i, k, s, arm, "result line is not for this kernel/seed: " + first[:80], slurm))
    tt = rd(f"{d}/task.txt") or ""
    fx = re.search(r"fixture md5 (\w+)", tt)
    fx = fx.group(1) if fx else "?"
    bf = rd(f"{d}/built_from.txt") or ""
    lane = re.search(r"head (\w+) (.*?) emit.py fastfall-line: (\d+)", bf)
    lane_ffm = ("ffm" if lane and "ffm.patch (local only)" in lane.group(2) else "v30") + (f":{lane.group(3)}" if lane else ":?")
    lff = re.findall(r"link fast fall (\d)", bf)
    lff = lff[-1] if lff else "?"
    rf = dict(re.findall(r"^(\S+) RFAST/FASTFALL\(1\): (\d+)", bf, re.M))
    form = a.get("form", "?")
    pre = {"x2": "su", "x4": "u4", "u4": "u4", "p8": "p8"}.get(form, "?")
    shipped = [v for n, v in rf.items() if n.startswith(f"{pre}_{k}_{s}_")]
    rfast = ",".join(sorted(set(shipped))) if shipped else "none"
    e = edge.get((sset, k, s))
    cd, c, ctt, ssdf, sfasm, why = control_of(e["spec"], k, s) if e else (None, None, None, None, None, "no edge row")
    ctl_fx = re.search(r"fixture md5 (\w+)", ctt or "")
    ctl_fx = ctl_fx.group(1) if ctl_fx else "-"
    ctl_ks = re.search(r"kernel (\S+) seed (\d+)(?: form (\S+))?", ctt or "")
    ctl_ks_s = f"{ctl_ks.group(1)}/{ctl_ks.group(2)}/{ctl_ks.group(3) or c.get('form', '?')}" if ctl_ks and c else "-"
    note = [] if why == "ok" else [why]
    ratio = r_edge = ""
    if c and a.get("lat_call_sum_ns", "NA") not in ("NA", "") and c.get("lat_call_sum_ns", "NA") not in ("NA", ""):
        r = float(a["lat_call_sum_ns"]) / float(c["lat_call_sum_ns"])
        ratio = f"{r:.4f}"
        if arm == "ffm":
            per[k].append((s, r))
    if e and e.get("lat_ship", "NA") not in ("NA", "") and a.get("lat_call_sum_ns", "NA") not in ("NA", ""):
        re_ = float(a["lat_call_sum_ns"]) / float(e["lat_ship"])
        r_edge = f"{re_:.4f}"
        if arm == "ffm":
            per_edge[k].append((s, re_))
    # correctness of every task, control or not
    for key, good in (("status", "PASS"), ("bits", "EQUIVALENT"), ("rule", "clean")):
        if a.get(key) != good:
            problems.append((i, k, s, arm, f"{key}={a.get(key)}", slurm))
            if c and c.get(key) == good:
                lost.append((i, k, s, key, a.get(key)))
    if "ffmux-clean" not in first:
        problems.append((i, k, s, arm, "not ffmux-clean", slurm))
    if a.get("draws", "").split("/")[0] != a.get("draws", "/").split("/")[-1]:
        problems.append((i, k, s, arm, f"draws={a.get('draws')}", slurm))
    if srow[0] != "COMPLETED" or (len(srow) > 2 and srow[2] != "0"):
        problems.append((i, k, s, arm, f"slurm {slurm}", slurm))
    # what was built
    if arm == "ffm" and not (lane_ffm == "ffm:1" and lff == "1" and rfast != "none" and all(int(x) > 0 for x in rfast.split(","))):
        problems.append((i, k, s, arm, f"arm not shown to build ffm (lane {lane_ffm}, link ff {lff}, rfast {rfast})", slurm))
    if arm == "ctl" and not (lane_ffm == "v30:0" and lff == "0" and rfast == "0"):
        problems.append((i, k, s, arm, f"ctl not v30 (lane {lane_ffm}, link ff {lff}, rfast {rfast})", slurm))
    if c:
        if ctl_ks and (ctl_ks.group(1) != k or ctl_ks.group(2) != s):
            note.append(f"CONTROL TASK IS {ctl_ks.group(1)} s{ctl_ks.group(2)}")
        if ssdf and c.get("sdf") != ssdf:
            note.append(f"control record sdf {c.get('sdf')} != spec SDF {ssdf}")
        if a.get("nvec") != c.get("nvec"):
            note.append(f"nvec {a.get('nvec')} vs {c.get('nvec')}")
        if ctl_fx != "-" and fx != ctl_fx and form == "x2" and c.get("form", "x2") == "x2":
            note.append(f"fixture md5 {fx} vs control {ctl_fx}")
        if form != (c.get("form") or (ctl_ks.group(3) if ctl_ks else None) or "?"):
            note.append(f"form {form} vs control {c.get('form') or (ctl_ks.group(3) if ctl_ks else '?')}")
    if arm == "ctl":
        tgt = c.get("sdf") if c else ssdf
        note.append(("REPRODUCES" if a.get("sdf") == tgt else "DIFFERS") + f" ({'record' if c else 'spec SDF'} {tgt})")
        ctl_by_kernel[k] = a
    print("\t".join(str(x) for x in (i, k, s, sset, arm, slurm, a.get("status"), a.get("draws"), a.get("bits"), a.get("rule"),
                                      "clean" if "ffmux-clean" in first else "NOT", form, a.get("sdf"), a.get("lat_call_sum_ns"),
                                      a.get("nvec"), fx, lane_ffm, lff, rfast, cd or "-", ctl_ks_s,
                                      (c.get("form") or (ctl_ks.group(3) if ctl_ks else "?")) if c else "-",
                                      c.get("status") if c else "-", c.get("bits") if c else "-", c.get("rule") if c else "-",
                                      c.get("sdf") if c else "-", ssdf or "-", c.get("lat_call_sum_ns") if c else "-",
                                      c.get("nvec") if c else "-", ctl_fx, ratio, r_edge, "; ".join(note))))


def gm(xs):
    return math.exp(sum(math.log(x) for x in xs) / len(xs))


print("\n# per kernel (arm ffm vs the spec-named v30 farm record): seeds with a pinned control, geomean, range")
worst = []
for k in dict.fromkeys(t[0] for t in tasks):
    rs = per.get(k, [])
    seeds_run = [t[1] for t in tasks if t[0] == k and t[3] == "ffm"]
    if not rs:
        print(f"{k}\t0 of {len(seeds_run)} seeds have a pinned control")
        continue
    g = gm([r for _, r in rs])
    worst.append((g, k))
    print(f"{k}\t{len(rs)} of {len(seeds_run)} seeds ({','.join(x for x, _ in rs)})\tgeomean {g:.4f}\trange {min(r for _, r in rs):.4f}-{max(r for _, r in rs):.4f}"
          f"\tvs edge lat_ship: {gm([r for _, r in per_edge[k]]):.4f} ({len(per_edge[k])} seeds){'  ABOVE 1.03' if g > 1.03 else ''}")
print("\n# kernels with no pinned control: arm vs the same-request ctl task (seed 1 only; sensitivity, not the rule)")
for k in dict.fromkeys(t[0] for t in tasks):
    if per.get(k) and len(per[k]) == 4:
        continue
    c = ctl_by_kernel.get(k)
    arms = [(t[1], kv((rd(f"{RES}/{REQ}/{i}/result.txt") or "").splitlines()[0] if rd(f"{RES}/{REQ}/{i}/result.txt") else ""))
            for i, t in enumerate(tasks, 1) if t[0] == k and t[3] == "ffm"]
    print(k, "ctl s1 lat", c.get("lat_call_sum_ns") if c else "-", "| arm lats",
          " ".join(f"s{s}={a.get('lat_call_sum_ns', 'NA')}" for s, a in arms),
          "| arm/ctl-s1 per seed", " ".join(f"{float(a['lat_call_sum_ns']) / float(c['lat_call_sum_ns']):.3f}" for s, a in arms
                                            if c and a.get('lat_call_sum_ns', 'NA') != 'NA'))
print(f"\n# tasks with a result: {sum(1 for i in range(1, 86) if rd(f'{RES}/{REQ}/{i}/result.txt') is not None)} of 85")
print("# problems (any task: non-PASS / non-EQUIVALENT / non-clean / not ffmux-clean / draws short / slurm not COMPLETED 0 /"
      " arm or ctl not built from what it should be / no result):")
for p in problems:
    print("  ", p)
if not problems:
    print("   none")
print(f"# decision test 1 (no (kernel, seed) loses PASS / EQUIVALENT / clean against its control): {'PASS (none lost)' if not lost else lost}")
print(f"# decision test 2 (no sampled kernel's 4-seed geomean above 1.03): "
      f"{'PASS' if all(g <= 1.03 for g, _ in worst) else 'FAIL'}; max {max(worst)[0]:.4f} ({max(worst)[1]}); "
      f"kernels judged with 4 seeds: {sum(1 for k in per if len(per[k]) == 4)}, with fewer: "
      f"{[f'{k}:{len(v)}' for k, v in per.items() if len(v) != 4]}")
