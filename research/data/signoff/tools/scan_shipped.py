#!/usr/bin/env python3
"""scan_shipped.py: for every SHIPPED v30 route (research/data/headline38/ours_v30.tsv + validation/table/ours_val.tsv),
read the farm's recorded audit outputs of THAT route (origin/claude/cluster results/PART/TASK/**/auto/) and report:
audit exit codes per corner_audit run (ca_<it>[tK]_<band>.txt), negative J rows, the C-element return gate's line for
the shipped iteration, the race check's inputs (race_<it>.txt lines race_pad.py cannot parse, race_kappa / xray
failures), and result.txt.  Read-only: git cat-file on the cluster branch."""
import re, subprocess, sys, collections
REPO = "/tmp/bot/repo"; BR = "origin/claude/cluster"
def git(*a):
    return subprocess.run(["git", "-C", REPO] + list(a), stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, text=True).stdout
def show(p):
    return git("show", "%s:%s" % (BR, p))
RE_RACE = re.compile(r"^(\S+) \(\S+ cond \S+, req \S+\) link (\S+): .*margin F - S mean (-?\d+) ps, sd (\d+) ps "
                     r"\(mean / sd (-?[\d.]+|inf)\)")
rows = []
for tab in ("research/data/headline38/ours_v30.tsv", "research/data/validation/table/ours_val.tsv"):
    for ln in open("%s/%s" % (REPO, tab)).read().splitlines()[1:]:
        f = ln.split("\t"); kern, seed, form, spec = f[3], f[4], f[17], f[18]
        hdr = open("%s/%s" % (REPO, spec)).readline()
        m = re.search(r"shipped route (\S+) \(farm results ([^/]+)/(\d+)\)", hdr)
        mp = re.search(r"shipped route (\S+) \(farm results part_\w+/(\w+?)_(\d+)\)", hdr)
        if mp and not m:
            m = mp
        if not m:
            ml = re.search(r"shipped route (\S+) \((local part [^,)]*)", hdr)
            rows.append((kern, seed, form, ml.group(1) if ml else "?", "LOCAL " + (ml.group(2) if ml else hdr[:80]), "", "", "", "", "", ""))
            continue
        route, part, task = m.groups(); N, it = route.rsplit("_", 1)
        tree = git("ls-tree", "-r", "--name-only", BR, "results/%s/%s/" % (part, task)).split()
        autos = sorted({p.rsplit("/", 1)[0] for p in tree if "/auto/" in p and p.endswith("/log.txt")})
        auto = None
        for a in autos:
            if show(a + "/log.txt").startswith("auto_size %s " % N):
                auto = a
        if auto is None:
            rows.append((kern, seed, form, route, "%s/%s" % (part, task), "NO AUTO DIR", "", "", "", "", "")); continue
        files = [p for p in tree if p.startswith(auto + "/")]
        cas = sorted(p for p in files if re.search(r"/ca_%s(t\d+)?_0\.\d+\.txt$" % it, p))
        exits, jneg = [], []
        for p in cas:
            t = show(p)
            e = re.search(r"audits exit: tighten (\S+), skew (\S+), arb_fork (\S+)", t)
            tag = p.rsplit("/", 1)[1][3:-4]
            exits.append("%s:%s" % (tag, "/".join(e.groups()) if e else "NONE"))
            jneg += ["%s %s" % (tag, l.split()[1]) for l in t.splitlines() if re.match(r"^  J\s+-\d", l)]
        nz = [x for x in exits if not x.endswith(":1/0/0") and not x.endswith(":1/1/0") and not x.endswith(":0/0/0") and not x.endswith(":0/1/0")]
        log = show(auto + "/log.txt")
        cer = [l for l in log.splitlines() if l.startswith("it %s:" % it) and ("CERET" in l or "C-element" in l)]
        cerneg = [l for l in cer if "kept with" in l or "built again and kept" in l]
        racef = auto + "/race_%s.txt" % it
        race = show(racef) if racef in files else None
        if race is None:
            rinfo = "no race_%s.txt" % it
        else:
            rl = [l for l in race.splitlines() if l.strip()]
            parsed = [l for l in rl if RE_RACE.match(l)]
            other = [l for l in rl if not RE_RACE.match(l)]
            rinfo = "races %d, other lines %d%s" % (len(parsed), len(other), (": " + " | ".join(o[:90] for o in other[:3])) if other else "")
        fails = [l for l in log.splitlines() if "FAILED" in l and ("race" in l or "xray" in l)]
        res = show(auto + "/result.txt").strip().splitlines()
        res = res[-1][:60] if res else "?"
        rows.append((kern, seed, form, route, "%s/%s" % (part, task), " ".join(exits), " ".join(nz) or "-",
                     " ".join(jneg) or "-", (("KEPT NEG: " + cerneg[-1][:110]) if cerneg else ((cer[-1].split(" worst_raw")[0][:60] if "CERET_GATE ok" in cer[-1] else cer[-1][:90]) if cer else "no line")), rinfo,
                     ("; ".join(fails) or "-") + " || " + res))
print("kernel\tseed\tform\troute\tfarm\taudit_exits(tag:tighten/skew/arb)\texits_not_in_{0,1}\tJ_neg\tceret_shipped_it\trace_file\tfailures || result")
for r in rows:
    print("\t".join(r))
