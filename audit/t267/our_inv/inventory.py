#!/usr/bin/env python3
"""inventory.py CLUSTER RESEARCH REPO MATCH.tsv OUTDIR -- T267 our-edge restart inventory (auditor's own code).

For every row of ours_v30.tsv / ours_u8m.tsv / ours_val.tsv (match.tsv from match_rows.py), its source (the farm task or
local dir whose result.txt carries the row's values), and for each source:
  starts    farm: the runner's log.txt "== TS job ..." lines, each start's end ("CANCELLED ... DUE TO X", "== TS exit N");
            local: edge_task.sh log.txt headers (job_edge.sh removes its OUTDIR before a start).
  onelog    farm: edge_task.sh's own log.txt was not published (name clash with the runner's), but SKIPPED.txt gives its
            size. We predict that size from the published files for ONE edge_task start (every line but the header's
            unknown checkout / TC prefix); residual = actual - predicted must be a per-request constant. A reused OUTDIR
            (resume) would carry a second header + rebuilt + vectors + ke + chain lines (>= ~600 bytes more).
  route     the rebuilt sdf / trimmed fasm (rebuild.txt or the log's "rebuilt:" line) against the spec's SDF / FASM at the
            request commit and at research HEAD.
  sim       the search replayed from the recorded verdicts (rows.tsv) on the chain (rungs/*.txt or ladder.txt), with the
            edge_task.sh version the source ran (batch STOP or not), J = OE_J: the runs an uninterrupted search makes
            must be exactly the rows (rungs below a batch's first failure optional when the version stops them), and the
            edge / first_fail / lat_ship / lat_edge / runs must be the result's.
"""
import collections, csv, glob, hashlib, os, re, subprocess, sys

CL, RT, REPO = "/tmp/bot/w/cluster/results", "/tmp/bot/w/research", "/tmp/bot/repo"   # set by main()
TS = 21  # "2026-12-13T21:08:08Z "


def git_show(commit, path):
    r = subprocess.run(["git", "-C", REPO, "show", "%s:%s" % (commit, path)], capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else None


def kv(line):
    return dict(re.findall(r"(\w+)=(\S+)", line))


def readf(p):
    try:
        return open(p, errors="replace").read()
    except OSError:
        return None


def spec_fields(text):
    d = {}
    for l in (text or "").splitlines():
        m = re.match(r"^([A-Z_]+)=(.*)$", l)
        if m and m.group(1) not in d:
            d[m.group(1)] = m.group(2)
    return d


# ---------- edge_task.sh versions (from git history of research/tools/ouredge/edge_task.sh)
V_OLD, V_RETRY, V_STOP = "ef4862bea8", "5a79d20937", "e208958155"


def et_version(commit):
    r = subprocess.run(["git", "-C", REPO, "log", "-1", "--format=%h", "--abbrev=10", commit, "--",
                        "research/tools/ouredge/edge_task.sh"], capture_output=True, text=True)
    return r.stdout.strip()


# ---------- the chain
def chain_from_rungs(rdir):
    if not os.path.isdir(rdir):
        return None
    # an EMPTY rung file (no trims) is not published by the farm: SKIPPED.txt lists it as rungs/NAME.txt(0)
    sk = readf(os.path.join(os.path.dirname(rdir), "SKIPPED.txt")) or ""
    empty = set(re.findall(r"rungs/(\w+)\.txt\(0\)", sk))
    ex = lambda r: os.path.exists(os.path.join(rdir, r + ".txt")) or r in empty
    ch = ["ship", "ke", "ke1"]
    n = 1
    while ex("d%d" % n):
        ch.append("d%d" % n)
        n += 1
    ch.append("all1")
    L, prev = [], None
    for r in ch:
        p = os.path.join(rdir, r + ".txt")
        if not ex(r):
            return None
        txt = open(p).read() if os.path.exists(p) else ""
        c = hashlib.md5("".join(sorted(txt.splitlines(True))).encode()).hexdigest()
        if c == prev:
            continue
        L.append(r)
        prev = c
    return L


def chain_from_ladder(path):
    t = readf(path)
    if not t:
        return None
    lad = {}
    for l in t.splitlines():
        m = re.match(r"^(\S+)\s+removes\s+-?\d+ element\(s\) vs ship; (.*)$", l)
        if m:
            lad[m.group(1)] = m.group(2)
    if "ship" not in lad:
        return None
    ch = ["ship", "ke", "ke1"]
    n = 1
    while "d%d" % n in lad:
        ch.append("d%d" % n)
        n += 1
    ch.append("all1")
    L, prev = [], None
    for r in ch:
        if r not in lad:
            return None
        if lad[r] == prev:
            continue
        L.append(r)
        prev = lad[r]
    return L


# ---------- replay
def replay(L, rows, J, stop):
    """rows: list of (rung, meta, verdict, lat, md5). Returns dict with expected runs, edge, first_fail, problems."""
    V = {}
    dup = []
    for r in rows:
        k = (r[0], r[1])
        if k in V:
            dup.append(k)
        V[k] = r
    ok = lambda k: k in V and V[k][2].startswith("PASS ")
    req, opt, prob = [("ship", "0")], set(), []
    if dup:
        prob.append("duplicate rows %s" % dup)
    if not ok(("ship", "0")):
        return dict(req=req, opt=opt, prob=prob + ["ship not PASS"], edge=None, ff=None, status="SHIP-FAILED")
    ff, i, N = None, 1, len(L)
    while i < N and ff is None:
        B = L[i:i + J]
        f = None
        for k, r in enumerate(B):
            if (r, "0") not in V:
                if f is None:
                    prob.append("missing run %s META 0 (batch %s)" % (r, B))
                continue
            if f is None and not ok((r, "0")):
                f = k
        for k, r in enumerate(B):
            if f is not None and k > f:
                (opt.add if stop else req.append)((r, "0"))
            else:
                req.append((r, "0"))
        if f is not None:
            ff = i + f
        i += J
    c = (ff if ff is not None else N) - 1
    while c >= 0:
        req += [(L[c], "1"), (L[c], "2")]
        if ok((L[c], "1")) and ok((L[c], "2")):
            break
        if (L[c], "1") not in V or (L[c], "2") not in V:
            prob.append("missing META 1/2 on %s" % L[c])
            break
        c -= 1
    if c < 0:
        return dict(req=req, opt=opt, prob=prob, edge=None, ff=None, status="SHIP-META-FAILED")
    E, F = L[c], (L[c + 1] if c + 1 < N else "none")
    st = "EDGE-AT-FLOOR" if (ff is None and F == "none") else "EDGE"
    have = set(V)
    miss = [k for k in req if k not in have]
    extra = [k for k in have if k not in set(req) and k not in opt]
    if miss:
        prob.append("missing %s" % miss)
    if extra:
        prob.append("extra rows %s" % sorted(extra))
    return dict(req=req, opt=opt, prob=prob, edge=E, ff=F, status=st, V=V, ff0=(L[ff] if ff is not None else None),
                optrun=sorted(k for k in opt if k in have), optstop=sorted(k for k in opt if k not in have))


def read_rows(p):
    t = readf(p)
    if t is None:
        return None
    out = []
    for l in t.splitlines():
        f = l.split("\t")
        if len(f) >= 5:
            out.append((f[0], f[1], f[2], f[3], f[4]))
    return out


HANGLAT = 4294967295 * 12


def definite(d, kind, r, m, row, expl):
    """Is the FAIL of run (r, m) final whatever its unprinted batches would do? 'definite: why' / 'INDEFINITE: why'."""
    v = row[2]
    pre = ""
    if not v.startswith("FAIL"):   # e.g. bench_gate.sh's judge crashing on mism_st=X: edge_task.sh reads it as a fail
        pre = "judge did not judge (%s), " % v[:50]
    for a in ("MISMATCH in", "MEMORY wrong", "X in a run", "o_req transient", "ONEHOT FAIL", "RAMB18 timing events"):
        if a in v:
            return pre + "definite: verdict says %s" % a
    if kind == "farm":
        b = readf(os.path.join(d, "g", "%s_m%s" % (r, m), "benchres.txt"))
        if b is None:
            return pre + "unknown: no benchres"
        got = {}
        for l in b.splitlines():
            if l.startswith("BENCHRES"):
                x = kv(l)
                got[int(x["batch"])] = x
        ram = re.search(r"RAMB18 lines: (\d+)", b)
        if ram and int(ram.group(1)) > 0:
            return pre + "definite: RAMB18 events (%s)" % ram.group(1)
        bad = []
        for j, x in got.items():
            if x.get("completed") != x.get("n"):
                bad.append("%d:hang" % j)
            elif j < len(expl) and expl[j] != "void" and x.get("odata") != expl[j]:
                bad.append("%d:value" % j)
            elif re.search(r"[xXzZ]", x.get("mism_st", "0") + x.get("sig", "")):
                bad.append("%d:x" % j)
            elif int(x.get("mism_st", "0"), 16) & 5:
                bad.append("%d:mism" % j)
        if bad:
            return pre + "definite: failing batch(es) printed %s" % ",".join(bad[:4])
        if len(got) == len(expl) and not pre:
            return "definite: complete run (%d/%d batches)" % (len(got), len(expl))
        return pre + "INDEFINITE: %d/%d batches printed, none failing" % (len(got), len(expl))
    # local: no benchres kept; the row's latency sum carries latmin = 2^32-1 for a HANG batch
    try:
        ls_ = int(row[3])
    except ValueError:
        ls_ = 0
    if ls_ >= HANGLAT:
        return pre + "definite: %d HANG batch(es) in the row's latency sum" % (ls_ // HANGLAT)
    return pre + "INDEFINITE from kept files (no HANG / mismatch shown; %s)" % v[:40]


# ---------- the runner's log
def starts_of(logtext):
    st = []
    for l in (logtext or "").splitlines():
        m = re.match(r"^== (\S+) job (\S+) on (\S+), (\d+) cpus", l)
        if m:
            st.append({"start": m.group(1), "end": None, "how": "running/unknown", "exit": None, "cpus": int(m.group(4))})
            continue
        m = re.search(r"CANCELLED AT \S+ DUE TO ([A-Z_ ]+?) \*\*\*", l)
        if m and st:
            st[-1]["how"] = m.group(1).lower().replace(" ", "_")
            continue
        if "oom_kill" in l and st:
            st[-1]["oom"] = True
            continue
        m = re.match(r"^== (\S+) exit (\S+)", l)
        if m and st:
            st[-1]["end"], st[-1]["exit"] = m.group(1), m.group(2)
            if st[-1]["how"] == "running/unknown":
                st[-1]["how"] = "completed" if m.group(2) == "0" else "exit%s" % m.group(2)
    return st


def vfile(K, commit):
    # suite_one.sh's case block (edge_task.sh step 2)
    special = {"xorshift": "research/data/eventgraph/gate/xor19.hex", "collatz": "research/data/eventgraph/gate/col18.hex",
               "collatz64": "research/data/eventgraph/gate/c6419.hex", "ipow": "research/data/eventgraph/gate/ipow17.hex",
               "isprime": "research/data/alltable/isp17.hex", "gcd": "research/data/suite/vec/gcd8.hex"}
    if K in special:
        V = special[K]
    else:
        V = "kernels/%s/vec.hex" % K
        if git_show(commit, V) is None:
            V = "research/data/suite/vec/%s.hex" % K
    t = git_show(commit, V)
    if t is None:   # vedge.sh copies research/data/validation/vec/K.hex to research/data/suite/vec/K.hex at run time
        t = git_show(commit, "research/data/validation/vec/%s.hex" % K)
    if t is None and os.path.exists(os.path.join(RT, V)):
        t = open(os.path.join(RT, V)).read()
    me = bool(t) and t.splitlines()[0].startswith("// benchvec")
    return V, me


def tb_of(benchres_text):
    t = [int(m.group(1)) for m in (re.search(r"\bt=(\d+)", l) for l in (benchres_text or "").splitlines()
                                    if l.startswith("BENCHRES")) if m]
    dt = [b - a for a, b in zip([0] + t, t)]
    return max(30000, 8 * max(dt) // 1000) if dt else 1200000


def predict_log(d, K, S, spec_rel, spec_txt, result_line, version, J, commit, L):
    """bytes of edge_task.sh's log.txt for ONE start, less the header's unknown part (checkout prefix + TC path)."""
    n = 0
    notes = []
    sf = spec_fields(spec_txt)
    # header: TS + "edge_task K sS spec <PFX>/spec_rel TC <TC> nextpnr NP J J corner meas\n"; the unknown <PFX> / <TC> go
    # to the residual
    np_ = kv(result_line).get("nextpnr", "")
    n += TS + len("edge_task %s s%s spec /%s TC  nextpnr %s J %d corner meas" % (K, S, spec_rel, np_, J)) + 1
    if sf.get("INPLACE") == "1":
        n += TS + len("INPLACE: line lengths from the sizer's r5") + 1
    rb = readf(os.path.join(d, "rebuild.txt"))
    if rb is None:
        return None, "no rebuild.txt"
    last = rb.rstrip("\n").splitlines()[-1] if rb.strip() else ""
    n += TS + len("rebuilt: " + last[:150]) + 1
    V, me = vfile(K, commit)
    exp = readf(os.path.join(d, "exp.txt"))
    if exp is None:
        return None, "no exp.txt"
    ncalls = sum(1 for l in exp.splitlines() if l.strip())
    n += TS + len("vectors %s (%d calls%s)" % (V, ncalls, ", arrays checked" if me else "")) + 1
    kl = readf(os.path.join(d, "ke", "log.txt"))
    kok = os.path.exists(os.path.join(d, "ke", "ke_trims.txt"))
    if kl is None:
        return None, "no ke/log.txt"
    kls = kl.rstrip("\n").splitlines()
    nk = sum(1 for l in kls if l.strip())
    n += TS + len("ke=%s: %d log line(s); %s" % ("ok" if kok else "FAILED", nk, (kls[-1] if kls else "")[:150])) + 1
    n += TS + len("chain: " + " ".join(L)) + 1
    for g in sorted(glob.glob(os.path.join(d, "g", "*_m*"))):
        r, m = re.match(r"^(.*)_m(\d)$", os.path.basename(g)).groups()
        vt = readf(os.path.join(g, "verdict.txt"))
        if vt is None or not vt.strip():
            notes.append("empty verdict %s m%s" % (r, m))
            v1 = ""
        else:
            v1 = vt.splitlines()[0]
        if v1.startswith("STOPPED below"):
            F = re.match(r"STOPPED below (\S+),", v1).group(1)
            n += TS + len("run %s META 0: STOPPED (below %s, which failed; its verdict cannot move the edge)" % (r, F)) + 1
        elif v1.startswith("MKRUNG-FAILED"):
            notes.append("MKRUNG-FAILED %s" % r)
        else:
            n += TS + len("run %s META %s: %s" % (r, m, v1[:120])) + 1
    sb = readf(os.path.join(d, "g", "ship_m0", "benchres.txt"))
    rk = kv(result_line)
    n += TS + len("ship PASS, cycles %s, measband_v16 %s; GATE_TBATCH for the rungs below: %d ns"
                  % (rk.get("cyc_ship"), rk.get("ship_repro"), tb_of(sb))) + 1
    n += TS + len("RESULT " + result_line.rstrip("\n")) + 1
    return n, "; ".join(notes)


# ---------- main
def main():
    global CL, RT, REPO
    CL, RT, REPO, MATCH, OUTD = sys.argv[1:6]
    M = list(csv.DictReader(open(MATCH), delimiter="\t"))
    tabs = {"ours_v30.tsv": os.path.join(RT, "research/data/headline38/ours_v30.tsv"),
            "ours_u8m.tsv": os.path.join(RT, "research/data/headline38/ours_u8m.tsv"),
            "ours_val.tsv": os.path.join(RT, "research/data/validation/table/ours_val.tsv")}
    trow = {}
    for tn, p in tabs.items():
        for i, r in enumerate(csv.DictReader(open(p), delimiter="\t"), 1):
            trow[(tn, str(i))] = r


    def choose(r):
        ms = [x for x in r["matches"].split(",") if x]
        p, t = r["part"], r["task"]
        if p.startswith(("cut", "comp")):
            want = "tfedge_%s/%s" % (p, t)
        elif p.startswith("val_edge"):
            want = "%s/%s" % (p, t)
        elif p == "p8loc":
            want = "research/data/pred8v29/ours_local/%s_s%s" % (r["kernel"], r["seed"])
        else:
            want = None
        if want in ms:
            return want
        farm = [x for x in ms if x.startswith("u8edge_")]
        if farm:
            return farm[0]
        loc = [x for x in ms if x.startswith("research/")]
        return loc[0] if loc else (ms[0] if ms else None)


    src_rows = collections.defaultdict(list)
    for r in M:
        src_rows[choose(r)].append(r)

    reqinfo = {}


    def req(rq):
        if rq not in reqinfo:
            st = readf(os.path.join(CL, rq, "status.txt")) or ""
            c = re.search(r"^commit\s+(\S+)", st, re.M)
            tl = re.search(r"^tasks\s+.*?(\d+) cores, (\S+), (\d+) min each", st, re.M)
            tasks = {}
            for l in st.splitlines():
                f = l.split()
                if len(f) >= 3 and f[0].isdigit():
                    tasks[f[0]] = f[1:]
            reqinfo[rq] = dict(commit=c.group(1) if c else None, cores=int(tl.group(1)) if tl else None,
                               tlimit=int(tl.group(3)) if tl else None, tasks=tasks)
        return reqinfo[rq]


    S_OUT = []
    for src, rs in sorted(src_rows.items(), key=lambda x: str(x[0])):
        r0 = rs[0]
        tr = trow[(r0["table"], r0["row"])]
        K = r0["kernel"]
        info = dict(source=src or "-", kernel=K, seed=r0["seed"], form=r0["form"], spec=tr.get("spec", "-"))
        if src is None:
            info.update(kind="none", starts="0", how="-", resumed="-", same_route="-", check="no source (MISSING row)")
            S_OUT.append(info)
            continue
        if not src.startswith("research/"):
            rq, t = src.split("/")
            d = os.path.join(CL, rq, t)
            ri = req(rq)
            commit = ri["commit"]
            ver = et_version(commit)
            st = starts_of(readf(os.path.join(d, "log.txt")))
            info.update(kind="farm", commit=commit[:10], et=ver, tlimit=ri["tlimit"], state=" ".join(ri["tasks"].get(t, ["?"])))
            info["starts"] = str(len(st))
            info["how"] = ",".join("%s" % s["how"] for s in st) or "-"
            J = st[-1]["cpus"] if st else (ri["cores"] or 2)
            stop = ver == V_STOP
            spec_txt = git_show(commit, tr["spec"])
            res = readf(os.path.join(d, "result.txt")) or ""
            rl = [l for l in res.splitlines() if l.startswith("status=")]
            rl = rl[-1] if rl else ""
            L = chain_from_rungs(os.path.join(d, "rungs"))
            rows = read_rows(os.path.join(d, "rows.tsv"))
            sk = readf(os.path.join(d, "SKIPPED.txt")) or ""
            m = re.search(r"\blog\.txt\((\d+)\)", sk)
            info["etlog_bytes"] = m.group(1) if m else "-"
            if L and rows is not None and spec_txt:
                sf = spec_fields(spec_txt)
                pred, pn = predict_log(d, K, sf.get("SEED"), tr["spec"], spec_txt, rl, ver, J, commit, L)
                info["etlog_pred"] = str(pred) if pred else "-"
                info["etlog_resid"] = str(int(m.group(1)) - pred) if (m and pred) else "-"
                info["etlog_notes"] = pn
            # route: rebuild.txt against the spec (at the request commit and at HEAD)
            rb = readf(os.path.join(d, "rebuild.txt")) or ""
            mm = re.search(r"OK -- sdf (\w+), trimmed fasm (\w+)", rb)
            sf = spec_fields(spec_txt)
            sh = spec_fields(readf(os.path.join(RT, tr["spec"])))
            if mm:
                info["route"] = "sdf %s fasm %s; spec@req SDF %s FASM %s; spec@HEAD SDF %s FASM %s" % (
                    mm.group(1), mm.group(2), sf.get("SDF"), sf.get("FASM"), sh.get("SDF"), sh.get("FASM"))
                same_sdf = mm.group(1) == sf.get("SDF")
                fasm_ok = sf.get("FASM") in (mm.group(2),) or (sf.get("FASM") == "00000000" and sh.get("FASM") in (mm.group(2), "00000000"))
                info["same_route"] = "y" if same_sdf and fasm_ok else "n"
                info["fasm_checked_at_run"] = "y" if sf.get("FASM") not in (None, "00000000") else "n (BQ_FASM_REPORT, compared with spec@HEAD)"
            else:
                info["route"] = "no rebuild OK line"
                info["same_route"] = "?"
        else:
            d = os.path.join(RT, src)
            info.update(kind="local")
            lg = readf(os.path.join(d, "log.txt"))
            tk = readf(os.path.join(d, "task.txt")) or ""
            mt = re.search(r" at (\w+) ", tk) or re.search(r" at ([0-9a-f]{10,})\b", readf(os.path.join(d, "local_part.txt")) or "")
            commit = None
            if mt:
                r_ = subprocess.run(["git", "-C", REPO, "rev-parse", mt.group(1)], capture_output=True, text=True)
                commit = r_.stdout.strip() or None
            ver = et_version(commit) if commit else "?"
            if src.endswith("local_comp2_t1") or src.endswith("local_comp4_t1"):
                lp = readf(os.path.join(d, "local_part.txt")) or ""
                info["local_part"] = lp.strip().replace("\n", " | ")[:300]
            info.update(commit=(commit or "?")[:10], et=ver, tlimit="-", state="-")
            hdr = len(re.findall(r" edge_task \S+ s\d+ spec ", lg or ""))
            info["starts"] = str(hdr) if lg else "?(no log)"
            info["how"] = "-"
            J = 2
            if lg:
                mj = re.search(r" J (\d+) corner", lg)
                J = int(mj.group(1)) if mj else 2
            stop = ver == V_STOP
            res = readf(os.path.join(d, "result.txt")) or ""
            rl = [l for l in res.splitlines() if l.startswith("status=")]
            rl = rl[-1] if rl else ""
            L = chain_from_ladder(os.path.join(d, "ladder.txt"))
            if L is None and lg:
                mc = re.search(r" chain: (.*)$", lg, re.M)
                L = mc.group(1).split() if mc else None
            rows = read_rows(os.path.join(d, "rows.tsv"))
            if lg:
                mm = re.search(r"OK -- sdf (\w+), trimmed fasm (\w+)", lg)
                sh = spec_fields(readf(os.path.join(RT, tr["spec"])))
                sc = spec_fields(git_show(commit, tr["spec"])) if commit else {}
                if mm:
                    info["route"] = "sdf %s fasm %s; spec@run SDF %s FASM %s; spec@HEAD SDF %s FASM %s" % (
                        mm.group(1), mm.group(2), sc.get("SDF"), sc.get("FASM"), sh.get("SDF"), sh.get("FASM"))
                    info["same_route"] = "y" if mm.group(1) == (sc.get("SDF") or sh.get("SDF")) and \
                        mm.group(2) in (sc.get("FASM"), sh.get("FASM")) or (sc.get("FASM") == "00000000" and sh.get("FASM") == "00000000") else "n"
                else:
                    info["route"] = "no rebuilt line"
                    info["same_route"] = "?"
            else:
                info["route"] = "no log kept (task.txt/rows.tsv/result.txt only)"
                info["same_route"] = "? (sdf not kept)"
        info["J"] = str(J)
        info["version"] = {V_OLD: "old(no retry, no stop)", V_RETRY: "retry, no stop", V_STOP: "retry+stop"}.get(info.get("et"), info.get("et"))
        rk = kv(rl)
        info["result"] = "%s edge=%s ff=%s lat_ship=%s lat_edge=%s runs=%s" % (rk.get("status"), rk.get("edge"), rk.get("first_fail"),
                                                                             rk.get("lat_ship"), rk.get("lat_edge"), rk.get("runs"))
        # replay
        chk = []
        if rows is None:
            chk.append("no rows.tsv")
        if L is None:
            chk.append("no chain (rungs/ladder/log)")
            # partial: rows only (p8 local): check the META 0 rows form a prefix of the canonical order, ff and the META 1/2
            if rows:
                order = ["ship", "ke", "ke1"] + ["d%d" % i for i in range(1, 200)] + ["all1"]
                m0 = [r[0] for r in rows if r[1] == "0"]
                pos = sorted(order.index(x) for x in m0 if x in order)
                fails = [r[0] for r in rows if r[1] == "0" and not r[2].startswith("PASS ")]
                hi = order.index(rk.get("edge")) if rk.get("edge") in order else None
                ffp = order.index(rk.get("first_fail")) if rk.get("first_fail") in order else None
                chk.append("rows-only: m0 rungs %s; m0 fails %s" % (" ".join(order[p] for p in pos), " ".join(fails) or "-"))
                if rows:
                    e = rk.get("edge")
                    le = [r for r in rows if r[0] == e and r[1] == "0"]
                    if le and le[0][3] != rk.get("lat_edge"):
                        chk.append("lat_edge mismatch")
                    pas = lambda r_, m_: any(x[0] == r_ and x[1] == m_ and x[2].startswith("PASS ") for x in rows)
                    above_fail = [x for x in m0 if hi is not None and x in order and order.index(x) < hi and not pas(x, "0")]
                    if above_fail:
                        chk.append("FAIL above edge: %s" % above_fail)
                    if not (pas(e, "1") and pas(e, "2")):
                        chk.append("edge lacks META1/2 PASS")
                    if ffp is not None and pas(rk.get("first_fail"), "0") and not (pas(rk.get("first_fail"), "1") is False):
                        pass
                    if str(len(rows)) != rk.get("runs"):
                        chk.append("runs %s != rows %d" % (rk.get("runs"), len(rows)))
            if rows:
                # gap-tolerant replay: the chain taken as the META 0 rungs in ladder order (a name absent there is taken as
                # dropped by the chain's dedupe), then unknown rungs
                L0 = [order[p_] for p_ in pos] + ["?%d" % i_ for i_ in range(1, 5)]
                sim = replay(L0, rows, J, stop)
                gaps = [x for x in order[:pos[-1] + 1] if x not in set(m0) and x not in ("all1",)] if pos else []
                V = sim.get("V", {})
                prob = [x for x in sim["prob"] if "?" not in x]
                if sim["edge"] != rk.get("edge") or sim["ff"] != rk.get("first_fail"):
                    prob.append("replay edge %s ff %s != result" % (sim["edge"], sim["ff"]))
                chk.append("rows-only replay: %s%s" % ("; ".join(prob) or "consistent", "; names absent (dedupe assumed): " + " ".join(gaps) if gaps else ""))
                expl = []
                dec = []
                if sim.get("ff0") and (sim["ff0"], "0") in V and not V[(sim["ff0"], "0")][2].startswith("PASS "):
                    dec.append((sim["ff0"], "0"))
                for (r_, m_), row_ in V.items():
                    if m_ in ("1", "2") and not row_[2].startswith("PASS "):
                        dec.append((r_, m_))
                info["decisive"] = "; ".join("%s_m%s %s" % (r_, m_, definite(d, info["kind"], r_, m_, V[(r_, m_)], expl)) for r_, m_ in dec) or "-"
                odd = [(k, v_[2][:50]) for k, v_ in V.items() if not v_[2].startswith(("PASS ", "FAIL "))]
                info["odd_verdicts"] = "; ".join("%s_m%s: %s" % (k[0], k[1], t) for k, t in odd) or "-"
                if sim["edge"] in L0:
                    ci = L0.index(sim["edge"])
                    info["rung_above"] = L0[ci - 1] if ci > 0 else "-"
                    info["lat_above"] = V.get((L0[ci - 1], "0"), ("",) * 4)[3] if ci > 0 else "-"
            info["sim"] = "partial"
        elif rows is not None:
            sim = replay(L, rows, J, stop)
            info["sim_edge"] = "%s/%s" % (sim["edge"], sim["ff"])
            if sim["edge"] != rk.get("edge") or sim["ff"] != rk.get("first_fail") or sim["status"] != rk.get("status"):
                chk.append("replay edge %s ff %s status %s != result" % (sim["edge"], sim["ff"], sim["status"]))
            chk += sim["prob"]
            if str(len(rows)) != rk.get("runs"):
                chk.append("runs %s != rows %d" % (rk.get("runs"), len(rows)))
            V = sim.get("V", {})
            if sim["edge"]:
                if V.get((sim["edge"], "0"), ("",) * 4)[3] != rk.get("lat_edge"):
                    chk.append("lat_edge %s != row %s" % (rk.get("lat_edge"), V.get((sim["edge"], "0"), ("",) * 4)[3]))
                if V.get(("ship", "0"), ("",) * 4)[3] != rk.get("lat_ship"):
                    chk.append("lat_ship mismatch")
            empties = [k for k, v in V.items() if not v[2].strip()]
            if empties:
                chk.append("EMPTY verdict rows %s" % empties)
            # the FAIL verdicts the search's decisions rest on: the first failure at META 0, every META 1 / 2 failure
            expl = [l.strip() for l in (readf(os.path.join(d, "exp.txt")) or "").splitlines() if l.strip()]
            dec = []
            if sim.get("ff0") and (sim["ff0"], "0") in V and not V[(sim["ff0"], "0")][2].startswith("PASS "):
                dec.append((sim["ff0"], "0"))
            for (r_, m_), row_ in V.items():
                if m_ in ("1", "2") and not row_[2].startswith("PASS "):
                    dec.append((r_, m_))
            info["decisive"] = "; ".join("%s_m%s %s" % (r_, m_, definite(d, info["kind"], r_, m_, V[(r_, m_)], expl)) for r_, m_ in dec) or "-"
            odd = [(k, v_[2][:50]) for k, v_ in V.items() if not v_[2].startswith(("PASS ", "FAIL "))]
            info["odd_verdicts"] = "; ".join("%s_m%s: %s" % (k[0], k[1], t) for k, t in odd) or "-"
            if "INDEFINITE" in info["decisive"] or "NOT-A-FAIL" in info["decisive"]:
                chk.append("decisive FAIL not definite")
            info["sim"] = "ok" if not chk else "PROBLEM"
            info["optrun"] = " ".join("%s_m%s" % k for k in sim.get("optrun", [])) or "-"
            info["optstop"] = " ".join("%s_m%s" % k for k in sim.get("optstop", [])) or "-"
            # the rung above the edge (worst case if the edge rung were wrong) and lat at each rung
            if sim["edge"] in L:
                ci = L.index(sim["edge"])
                info["rung_above"] = L[ci - 1] if ci > 0 else "-"
                info["lat_above"] = V.get((L[ci - 1], "0"), ("",) * 4)[3] if ci > 0 else "-"
        info["check"] = "; ".join(chk) or "ok"
        S_OUT.append(info)

    cols = ["source", "kind", "kernel", "seed", "form", "spec", "commit", "et", "version", "J", "tlimit", "state", "starts", "how",
            "etlog_bytes", "etlog_pred", "etlog_resid", "etlog_notes", "route", "same_route", "fasm_checked_at_run", "result",
            "sim", "sim_edge", "optrun", "optstop", "decisive", "odd_verdicts", "rung_above", "lat_above", "check", "local_part"]
    with open(os.path.join(OUTD, "sources.tsv"), "w") as o:
        o.write("\t".join(cols) + "\n")
        for i in S_OUT:
            o.write("\t".join(str(i.get(c, "-")) for c in cols) + "\n")
    with open(os.path.join(OUTD, "row_source.tsv"), "w") as o:
        o.write("table\trow\tpart\ttask\tkernel\tseed\tform\tstatus\tedge\tlat_ship\tlat_edge\truns\tsource\tall_matches\n")
        for r in M:
            o.write("\t".join([r["table"], r["row"], r["part"], r["task"], r["kernel"], r["seed"], r["form"], r["status"], r["edge"],
                               r["lat_ship"], r["lat_edge"], r["runs"], choose(r) or "-", r["matches"] or "-"]) + "\n")
    print(len(S_OUT), "sources")



if __name__ == "__main__":
    main()
