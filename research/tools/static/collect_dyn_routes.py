#!/usr/bin/env python3
"""collect_dyn_routes.py REQ... > dyn_route_info.tsv -- per Dynamatic route of the dynsta requests (dynsta_task.sh /
dynsta_route.sh results on origin/claude/cluster, fetched first): the call set's CYCLES and the AREA, the two per-route
facts collect_cols.py's period table does not carry.
  cycles  the sum of the per-call "cycles N" lines of the task's own dyn38/K_sS/est.txt (front.sh's estimator on the very
          export that task routed: on-merges buffers, every call's answer checked against the C; its "status: ok (n of n
          calls right)" line is required, else cycles = NA).  Taken per route, so a recipe that rebuilt another form than a
          table meant (dyn_routes.tsv's fold64 s3 / s4: an x2 recipe where dyn_u8ms.tsv's row is the x4 route, cycles 139
          against x2's 223) cannot pair one form's period with another form's cycles.
  area    the task's area.tsv row (research/tools/static/area.py on the route's san_routed.json): whole design and kernel-only.
  hold_pins  the failing capture-pin classes of the fast-corner hold check (the task's hold.txt, hold_fast.py's line
          "exact checks < 0 by capture pin: D 4, DIADI 4" -> "D:4,DIADI:4"; "none" -> "none"; no hold.txt or no such
          line -> "NA"): the table's A4-5 flag (audit T272 A4-5: a hold FAIL is flagged with its pin class).
Every task with a result.txt gets a row (status and reason= from result.txt; only status=OK rows are timed by the table)."""
import re
import subprocess
import sys

AREA = ("lut", "lut6", "lut5", "ff", "latch", "carry4", "dsp", "ramb18", "f7f8", "slices", "dline_lut", "k_lut", "k_ff",
        "k_carry4", "k_dsp", "k_ramb18", "k_f7f8", "k_slices", "k_dline_lut", "unattr", "lut_thru", "k_lut_thru")


def show(path):
    r = subprocess.run(["git", "show", "origin/claude/cluster:" + path], capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else None


def ls(path):
    r = subprocess.run(["git", "ls-tree", "--name-only", "origin/claude/cluster:" + path], capture_output=True, text=True)
    return r.stdout.split() if r.returncode == 0 else []


def hold_pins(txt):
    """hold_fast.py's 'exact checks < 0 by capture pin:' line -> 'D:4,DIADI:4' / 'none'; NA when absent"""
    m = re.search(r"^\s*exact\s+checks < 0 by capture pin:\s*(.*?)\s*$", txt or "", re.M)
    if not m:
        return "NA"
    if m.group(1) == "none":
        return "none"
    out = []
    for x in m.group(1).split(","):
        p = x.split()
        if len(p) != 2 or not p[1].isdigit():
            return "NA"
        out.append("%s:%s" % (p[0], p[1]))
    return ",".join(out)


H = ["req", "task", "status", "kernel", "seed", "form", "front", "nextpnr", "cycles", "calls", "est_status"] + list(AREA) + ["reason", "hold_pins"]
print("\t".join(H))
for req in sys.argv[1:]:
    tasks = sorted((t for t in ls("results/%s" % req) if t.isdigit()), key=int)
    for t in tasks:
        base = "results/%s/%s" % (req, t)
        res = show(base + "/result.txt")
        if not res:
            continue
        kv = dict(re.findall(r"(\w+)=(\S+)", res.strip().splitlines()[-1]))
        st = res.split()[0].split("=", 1)[1] if res.startswith("status=") else "NONE"
        k, s = kv.get("kernel", "-"), kv.get("seed", "-")
        cyc = calls = "NA"
        est_st = "no-est"
        est = show("%s/dyn38/%s_s%s/est.txt" % (base, k, s))
        if est:
            m = re.search(r"^status: (.*)$", est, re.M)
            est_st = m.group(1).replace(" ", "_") if m else "no-status-line"
            cl = [int(x) for x in re.findall(r"^\s+call .*?\bcycles\s+(\d+)", est, re.M)]
            mm = re.match(r"ok \((\d+) of (\d+) calls right\)", m.group(1)) if m else None
            if cl and mm and mm.group(1) == mm.group(2) == str(len(cl)):
                cyc, calls = str(sum(cl)), str(len(cl))
        ar = {}
        a = show(base + "/area.tsv")
        if a:
            ln = [l.split("\t") for l in a.strip().splitlines()]
            if len(ln) >= 2:
                ar = dict(zip(ln[0], ln[-1]))
        print("\t".join([req, t, st, k, s, kv.get("form", "-"), kv.get("front", "-"), kv.get("nextpnr", "-"), cyc, calls,
                         est_st] + [ar.get(x, "NA") for x in AREA] + [kv.get("reason", "-"), hold_pins(show(base + "/hold.txt"))]))
