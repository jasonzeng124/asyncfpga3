#!/usr/bin/env python3
"""ours_stop_replay.py RAW_PKL RAW_EXP_PKL BENCH_GATE_SH [--wrong off-by-one] -- bench_gate_stop.patch's stop rule replayed
on every recorded GLS run of our edge tasks (results/{tfedge_,ouredge38_,u8edge_,val_edge_}*/T/g/RUNG_mM/benchres.txt:
the BENCHRES / MEMPORT / RUNT / RAMB18 lines of its run.log, in order; exp.txt). The rule's Python is taken verbatim from
the patched BENCH_GATE_SH (the heredoc of its stop loop) and run on every prefix of a run's lines ending at a line, as the
poll would see them. A GATE_MEMEXP stand-in lists every call (no data line is in the record, so no data is compared):
a `void` call's odata check then reads as it did on the farm, where GATE_MEMEXP was set.
Checks: a run recorded PASS is never stopped (the exactness condition); for a run recorded FAIL, the first stopping line
and the simulated time after it (BENCHRES t=, ps) -- the saving. --wrong off-by-one: the same rule with batch j checked
against EXPFILE line j+1 (a negative control: it must stop recorded PASS runs)."""
import os, pickle, re, sys, tempfile, collections, subprocess
raw = pickle.load(open(sys.argv[1], "rb"))["files"]; rexp = pickle.load(open(sys.argv[2], "rb"))["files"]
src = open(sys.argv[3]).read()
code = src.split("<<'PY' 2> /dev/null || true\n", 1)[1].split("\nPY\n", 1)[0] + "\n"
wrong = "--wrong" in sys.argv
if wrong:
    assert code.count("    e = exp[j]\n") == 1
    code = code.replace("    e = exp[j]\n", "    e = exp[j + 1] if j + 1 < N else exp[j]\n")
comp = compile(code, "stoprule", "exec")
tmp = tempfile.mkdtemp(dir=os.environ.get("TMPDIR"))
LOG, EXP, MEX = tmp + "/run.log", tmp + "/exp.txt", tmp + "/memexp.txt"


def rule(lines):
    open(LOG, "w").write("".join(l + "\n" for l in lines))
    import io, contextlib
    buf = io.StringIO(); sys.argv[1:] = [EXP, LOG, MEX]
    try:
        with contextlib.redirect_stdout(buf):
            exec(comp, {"__name__": "__main__"})
    except SystemExit:
        pass
    except Exception as e:
        return "ERROR %r" % e
    return buf.getvalue().strip()


tasks = sorted({tuple(k.split("/")[1:3]) for k in raw if k.endswith("/rows.tsv")})
byt = collections.defaultdict(list)
for k, v in raw.items():
    m = re.match(r"results/([^/]+)/([^/]+)/g/([^/]+)_m(\d)/verdict\.txt$", k)
    if m:
        byt[(m.group(1), m.group(2))].append((k, v, m))
st = collections.Counter(); sim = collections.Counter(); ex = []
per_task = []
for req, tid in tasks:
    p = "results/%s/%s/" % (req, tid)
    e = rexp.get(p + "exp.txt")
    if not e:
        st["no exp.txt"] += 1; continue
    exp = e.split(); open(EXP, "w").write(e)
    open(MEX, "w").write("".join("call=%d mem=0 data=RECORD_HAS_NO_DATA\n" % j for j in range(len(exp))))
    tt = collections.Counter()
    for k, v, m0 in byt[(req, tid)]:
        m = re.match(re.escape(p) + r"g/([^/]+)_m(\d)/verdict\.txt$", k)
        if not m or v is None:
            continue
        verd = v.splitlines()[0] if v.strip() else ""
        br = raw.get(p + "g/%s_m%s/benchres.txt" % (m.group(1), m.group(2))) or ""
        # the request bodies replace the RAMB18 event lines by a count line ("RAMB18 lines: N", not a run.log line)
        rcount = [int(x) for x in re.findall(r"^RAMB18 lines: (\d+)$", br, re.M)]
        lines = [l for l in br.splitlines() if re.match(r"^(BENCHRES|RUNT|MEMPORT|RAMB18)", l) and not re.match(r"^RAMB18 lines: \d+$", l)]
        ronly = bool(rcount and rcount[0] > 0 and not any(l.startswith("RAMB18 ") for l in lines))
        ts = [int(x.group(1)) for x in (re.search(r"\bt=(\d+)", l) for l in lines if l.startswith("BENCHRES")) if x]
        tend = max(ts) if ts else 0
        kind = "PASS" if verd.startswith("PASS ") else ("STOPPED" if verd.startswith("STOPPED") else "FAIL")
        if kind == "STOPPED":
            st["STOPPED (killed below a failure, no verdict)"] += 1; continue
        fire = None
        for i in range(len(lines)):
            if not lines[i].startswith(("BENCHRES", "MEMPORT", "RAMB18")):
                continue
            w = rule(lines[:i + 1])
            if w:
                fire = (i, w); break
        if kind == "PASS":
            st["PASS runs"] += 1; sim["PASS"] += tend
            if fire:
                st["PASS runs STOPPED (must be 0)"] += 1; ex.append((req, tid, m.group(1), m.group(2), fire[1]))
        else:
            st["FAIL runs"] += 1; sim["FAIL"] += tend
            if fire:
                i = fire[0]
                tb = [int(x.group(1)) for x in (re.search(r"\bt=(\d+)", l) for l in lines[:i + 1] if l.startswith("BENCHRES")) if x]
                tf = tb[-1] if tb else 0
                if lines[i].startswith("RAMB18"):
                    mm = re.search(r" at (\d+)", lines[i]); tf = int(mm.group(1)) if mm else tf
                st["FAIL runs stopped"] += 1; sim["cut"] += max(0, tend - tf); tt["cut"] += max(0, tend - tf)
                st["  first stop: " + re.sub(r"[0-9a-fA-FxX]{8}", "H", re.sub(r"batch \d+: ", "", fire[1])).split(",")[0][:40]] += 1
            elif ronly:
                st["FAIL runs with RAMB18 events whose position the record lacks (stopped in the run; counted as no cut)"] += 1
            else:
                st["FAIL runs not stopped (failure not in the recorded lines: memory data, runts, missing batches)"] += 1
        tt["sim"] += tend
    per_task.append((req, tid, tt["sim"], tt["cut"]))
print("rule:", "WRONG (batch j against EXPFILE line j+1)" if wrong else "bench_gate_stop.patch as written")
for k in sorted(st):
    print("  %-90s %d" % (k, st[k]))
tot = sim["PASS"] + sim["FAIL"]
if tot:
    print("  simulated time (sum of each run's last BENCHRES t): PASS %.4g ps, FAIL %.4g ps; cut by the stop %.4g ps = %.1f%% of all, %.1f%% of the FAIL runs'"
          % (sim["PASS"], sim["FAIL"], sim["cut"], 100.0 * sim["cut"] / tot, 100.0 * sim["cut"] / max(1, sim["FAIL"])))
for x in ex[:10]:
    print("  PASS run stopped:", *x)
if not wrong:
    with open(os.path.join(os.path.dirname(os.path.abspath(sys.argv[0])), "..", "results", "ours_stop_pertask.tsv"), "w") as f:
        f.write("req\ttask\tsim_ps\tcut_ps\n")
        for r in per_task:
            f.write("%s\t%s\t%d\t%d\n" % r)
