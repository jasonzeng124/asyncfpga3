#!/usr/bin/env python3
"""replay.py -- replay edge-search policies on the pass/fail results already recorded on origin/claude/cluster
(no simulation).  Input: raw.pkl (fetch.py: every results file this needs, read with git cat-file).
Output: dyn_tasks.tsv, our_tasks.tsv, summary on stdout.

Dynamatic (research/tools/dyn38/edge38.sh @ 8acc13adfc): ladder A at META 0, top down, DYN38_J at a time, stop after the
batch with a failure; refinement loop (25 ps window fixed per iteration, META 0 then 1 then 2, a step failed at one META is
not run at later ones); negative control 0.5 x STA.  EDGE = shortest tested P with every tested period >= P passing every
META it ran.
Ours (research/tools/ouredge/edge_task.sh): ship META 0; rungs below at META 0, OE_J at a time top down, stop after the
batch holding the first failure; META 1 + 2 on the lowest passing rung above it, walking up on a failure.

A policy that needs a run the record lacks raises Unknown (the task is counted as "unknown" for that policy)."""
import pickle, re, sys, collections, statistics, math, json

import os
RAW = pickle.load(open(os.environ.get("REPLAY_RAW", "raw.pkl"), "rb"))["files"]


class Unknown(Exception):
    pass


def files_of(prefix):
    return {k[len(prefix):]: v for k, v in RAW.items() if k.startswith(prefix)}


def job_date(logtxt):
    m = re.search(r"== (\d{4}-\d\d-\d\dT[\d:]+Z) job", logtxt or "")
    return m.group(1) if m else ""


# ----------------------------------------------------------------------------------------------------------------- Dyn
def dyn_flow(req):
    if req.startswith("val_dyn"):
        return "val"
    m = re.match(r"dynedge38_(a|b|c)\d*$", req)
    if m:
        return "v16"
    for pre, fl in (("dynedge38_u4", "u4"), ("dynedge38_u8", "u8"), ("dynedge38_v20s", "v20"), ("dynedge38_v22pb", "v22pb"),
                    ("dynedge38_v22s", "v22")):
        if req.startswith(pre):
            return fl
    return req


def load_dyn():
    tasks = []
    keys = sorted({tuple(k.split("/")[1:3]) for k in RAW if k.split("/")[1].startswith(("dynedge38", "val_dyn"))
                   and k.endswith("/sweep_sorted.tsv")})
    for req, tid in keys:
        p = f"results/{req}/{tid}/"
        sw, et, rt = RAW.get(p + "sweep_sorted.tsv"), RAW.get(p + "edge.txt"), RAW.get(p + "result.txt") or ""
        if not sw or not et:
            continue
        row = et.strip().splitlines()[-1].split("\t")
        if len(row) < 17:
            continue
        rec = {}
        for l in sw.splitlines():
            f = l.split("\t")
            if len(f) < 13:
                continue
            rec[(int(f[0]), int(f[1]))] = dict(v=f[2], calls=int(f[3] or 0), right=int(f[4] or 0), wr=int(f[5] or 0),
                                               wc=int(f[6] or 0), hang=int(f[7] or 0), ran=int(f[11] or 0),
                                               wall=int(f[12] or 0))
        task = RAW.get(p + "task.txt") or ""
        tasks.append(dict(req=req, tid=tid, kernel=row[0], seed=row[1], mb=row[6], E=row[7], FF=row[8], runs=row[14],
                          rec=rec, flow=dyn_flow(req), date=job_date(RAW.get(p + "log.txt")), status=rt.split(" ")[0],
                          task=task.strip().splitlines()[0] if task.strip() else "", wall_rec=sum(r["wall"] for r in rec.values())))
    return tasks


def per(mb, xs):
    s = float(mb)
    return [int(round(s * float(x) / 10.0)) * 10 for x in xs]


LADDER_X = ["1.5", "1.4", "1.3", "1.2", "1.1", "1.0"] + ["%.2f" % (0.98 - 0.02 * i) for i in range(20)] + ["0.55", "0.50"]


class DynRun:
    """the state of one replayed search: tested (p, m) -> verdict, run log and sweep calls (for the latency model)"""

    def __init__(self, t, J, mono=False, fA=None, kill=False):
        self.t, self.J, self.rec = t, J, t["rec"]
        self.mono, self.fA, self.kill = mono, fA, kill
        self.irrelevant, self.assumed = [], []
        self.tested = {}
        self.calls = []      # each sw(): list of (p, m)
        self.grid = per(t["mb"], LADDER_X)
        self.neg = per(t["mb"], ["0.50"])[0]

    def look(self, p, m, group=()):
        """the recorded verdict of (p, m).  Missing: if another run at p (tested, or in the same call) failed, the AND is
        decided and the run's verdict cannot matter ('IRRELEVANT', cost = mean recorded wall at p); with mono=True a
        META 0 run below today's first failing grid point is assumed to FAIL (the monotone assumption, counted)."""
        if (p, m) in self.rec:
            return self.rec[(p, m)]["v"]
        if self.failed_any(p) or any(q == p and self.rec.get((q, mm), {}).get("v", "PASS") != "PASS" for q, mm in group):
            self.irrelevant.append((p, m)); return "IRRELEVANT"
        if self.mono and m == 0 and self.fA is not None and p < self.fA:
            self.assumed.append((p, m)); return "PASS" if self.mono == "pass" else "ASSUMED_FAIL"
        raise Unknown((p, m))

    def wall(self, x):
        if x in self.rec:
            return self.rec[x]["wall"]
        w = [r["wall"] for (q, m), r in self.rec.items() if q == x[0]] or [statistics.mean(r["wall"] for r in self.rec.values())]
        return statistics.mean(w)

    def sw(self, m, ps):
        ps = [p for p in ps if (p, m) not in self.tested]
        if not ps:
            return
        vs = [self.look(p, m) for p in ps]
        for p, v in zip(ps, vs):
            self.tested[(p, m)] = v
        self.calls.append([(p, m) for p in ps])

    def failed_any(self, p):
        return any(v != "PASS" for (q, m), v in self.tested.items() if q == p)

    def ok(self):
        ok = collections.defaultdict(lambda: True)
        for (p, m), v in self.tested.items():
            ok[p] &= (v == "PASS")
        return ok

    def edge_of(self):
        ok = self.ok()
        edge = ff = None
        for p in sorted(ok, reverse=True):
            if ok[p]:
                edge = p
            else:
                ff = p
                break
        return edge, ff

    def nonmono(self):
        ok = self.ok(); e, ff = self.edge_of()
        return [p for p in ok if ff is not None and p < ff and ok[p]]

    # ---- ladder phase strategies: each leaves the tested set holding (eA, fA) as edge_of
    def ladder_today(self, start=0):
        A = self.grid[start:]
        i = 0
        while i < len(A):
            b = A[i:i + self.J]; i += self.J
            self.sw(0, b)
            if any(self.failed_any(p) for p in b):
                break
        self.fallback()

    def fallback(self):
        e, f = self.edge_of()
        if e is None:
            for x in ("2.0", "3.0"):
                p = per(self.t["mb"], [x])[0]
                self.sw(0, [p])
                if not self.failed_any(p):
                    break

    def ladder_contig(self, s):
        """start at grid index s, batches of J; walk down until a failure, then up until fA's upper neighbour is tested"""
        g = self.grid; n = len(g)
        s = max(0, min(s, n - 1))
        self.sw(0, g[s:s + self.J])
        lo_t = min(s + self.J, n)     # next index to test going down
        hi_t = s                      # indices < hi_t untested going up
        while True:
            fails = [i for i in range(n) if (g[i], 0) in self.tested and self.tested[(g[i], 0)] != "PASS"]
            if not fails:
                if lo_t >= n:
                    break
                self.sw(0, g[lo_t:lo_t + self.J]); lo_t += self.J
                continue
            k = min(fails)
            if k == 0 or (g[k - 1], 0) in self.tested:
                break
            # upper neighbour untested: test the J above hi_t
            b = g[max(0, hi_t - self.J):hi_t]
            hi_t = max(0, hi_t - self.J)
            self.sw(0, b)
        self.fallback()

    def ladder_bisect(self, k_ary=1):
        """binary (k_ary=1) or J-ary search over the grid; the bottom (0.50 x STA = the negative control) is run first"""
        g = self.grid; n = len(g)
        self.sw(0, [g[n - 1]])
        lo, hi = -1, (n - 1 if self.tested[(g[n - 1], 0)] != "PASS" else n)
        while hi - lo > 1:
            if k_ary == 1:
                pts = [(lo + hi) // 2]
            else:
                q = min(k_ary, hi - lo - 1)
                pts = sorted({lo + round((hi - lo) * (j + 1) / (q + 1)) for j in range(q)})
                pts = [i for i in pts if lo < i < hi]
            self.sw(0, [g[i] for i in pts])
            fails = [i for i in pts if self.tested[(g[i], 0)] != "PASS"]
            if fails:
                hi = min(fails)
            passes = [i for i in pts if i < hi and self.tested[(g[i], 0)] == "PASS"]
            if passes:
                lo = max(passes)
        self.fallback()

    # ---- refinement strategies
    def fill(self):
        """test the grid point just above FF when it lies below E and is untested (the ladder above may have gaps)"""
        while True:
            e, ff = self.edge_of()
            if ff is None:
                return
            ab = [p for p in self.grid if p > ff]
            if not ab:
                return
            G = min(ab)
            if (e is None or G < e) and (G, 0) not in self.tested:
                self.sw(0, [G])
                continue
            return

    def window(self):
        e, ff = self.edge_of()
        return e, ff, (list(range(ff + 25, e, 25)) if ff is not None else [])

    def refine_today(self):
        for it in range(12):
            self.fill()
            e, ff, w = self.window()
            if e is None:
                break
            Bp = w + [e]
            todo = 0
            for ms in (0, 1, 2):
                u = [p for p in Bp if not self.failed_any(p) and (p, ms) not in self.tested]
                if not u:
                    continue
                todo = 1; self.sw(ms, u)
            if not todo:
                break

    def refine_bisect(self, meta="seq", lazy=False):
        """bisection over the 25 ps lattice between FF and EDGE.  lazy=False: a probe's verdict is the AND over META 0,1,2
        (meta=seq: META 0 first, then 1 and 2 together if it passed; meta=par: all three at once).  lazy=True: probes at
        META 0 only, META 1 and 2 on the final candidate (walking up when it fails)."""
        for it in range(200):
            self.fill()
            e, ff, w = self.window()
            if e is None:
                break
            if not lazy or not w:
                need = [m for m in (1, 2) if (e, m) not in self.tested and not self.failed_any(e)]
                if need:
                    if meta == "par":
                        self.calls_sw_multi([(e, m) for m in need])
                    else:
                        self.sw(need[0], [e])
                    continue
            if not w:
                break
            mid = w[len(w) // 2]
            if lazy:
                self.sw(0, [mid]); continue
            if meta == "par":
                self.calls_sw_multi([(mid, 0), (mid, 1), (mid, 2)])
            else:
                for m in (0, 1, 2):
                    if not self.failed_any(mid):
                        self.sw(m, [mid])

    def refine_lazy_scan(self):
        """today's window at META 0 (all steps at once), META 1 / 2 only on the candidate EDGE, walking up on a failure"""
        for it in range(200):
            self.fill()
            e, ff, w = self.window()
            if e is None:
                break
            u = [p for p in w if (p, 0) not in self.tested]
            if u:
                self.sw(0, u); continue
            need = [m for m in (1, 2) if (e, m) not in self.tested and not self.failed_any(e)]
            if need:
                self.calls_sw_multi([(e, m) for m in need]); continue
            break

    def calls_sw_multi(self, pm):
        pm = [x for x in pm if x not in self.tested]
        if not pm:
            return
        vs = [self.look(p, m, pm) for p, m in pm]
        for x, v in zip(pm, vs):
            self.tested[x] = v
        self.calls.append(pm)

    def refine_scan(self, width=None):
        """EXACT by construction: the highest not-fully-run point first -- EDGE's missing META seeds, then the window's
        steps top down (META 0, 1, 2 each) -- `width` (default J) runs at a time, re-reading edge_of after each batch.
        It runs every step at or above today's FIRST_FAIL that today's loop runs, and nothing below it but the rest of
        the batch holding the failure, so EDGE and FIRST_FAIL are today's (a run is deterministic in period and META)."""
        width = width or self.J
        for it in range(500):
            self.fill()
            e, ff, w = self.window()
            if e is None:
                break
            pairs = []
            for p in [e] + sorted(w, reverse=True):
                if self.failed_any(p):
                    continue
                pairs += [(p, m) for m in (0, 1, 2) if (p, m) not in self.tested]
            if not pairs:
                break
            self.calls_sw_multi(pairs[:width])

    def negctl(self):
        self.sw(0, [self.neg])

    # ---- accounting
    def runs(self):
        return len(self.tested)

    def cost(self):
        """(core_s, latency_s): each call = xargs -P J over its list in order (greedy earliest-free slot); calls run one
        after another.  kill=True: once a run fails, the runs listed after it in the same call that are still running are
        stopped then (their verdicts cannot move EDGE / FIRST_FAIL: the lists are in top-down order)."""
        core = lat = 0
        for c in self.calls:
            slots = [0] * self.J
            st = {}
            for x in c:
                i = slots.index(min(slots)); st[x] = (slots[i], slots[i] + self.wall(x)); slots[i] += self.wall(x)
            end = max(e for s, e in st.values())
            topdown = all(c[i][0] >= c[i + 1][0] for i in range(len(c) - 1))
            if self.kill and topdown:
                fails = [x for x in c if self.tested.get(x) != "PASS"]
                if fails:
                    f = fails[0]; tk = st[f][1]
                    after = c[c.index(f) + 1:]
                    for x in after:
                        s0, e0 = st[x]
                        st[x] = (s0, min(e0, max(s0, tk)))
                    end = max(e for s, e in st.values())
            core += sum(e - s for s, e in st.values()); lat += end
        return core, lat

    def core_s(self):
        return self.cost()[0]

    def latency_s(self):
        return self.cost()[1]


def dyn_policy(t, J, ladder, refine, start=None, mono=False, fA=None, kill=False):
    r = DynRun(t, J, mono=mono, fA=fA, kill=kill)
    try:
        if ladder == "today":
            r.ladder_today()
        elif ladder == "contig":
            r.ladder_contig(start)
        elif ladder == "bisect":
            r.ladder_bisect(1)
        elif ladder == "kary":
            r.ladder_bisect(J)
        else:
            raise ValueError(ladder)
        eA, fA = r.edge_of()
        if eA is None:
            return dict(unknown=False, E="NA", FF="NA", r=r, eA=None, fA=None)
        if refine == "today":
            r.refine_today()
        elif refine == "bisect_seq":
            r.refine_bisect("seq")
        elif refine == "bisect_par":
            r.refine_bisect("par")
        elif refine == "bisect_lazy":
            r.refine_bisect(lazy=True)
        elif refine == "lazy_scan":
            r.refine_lazy_scan()
        elif refine == "scan":
            r.refine_scan()
        elif refine == "scan3":
            r.refine_scan(3)
        elif refine == "scan1":
            r.refine_scan(1)
        else:
            raise ValueError(refine)
        E, FF = r.edge_of()
        r.negctl()
        return dict(unknown=False, E=str(E) if E is not None else "NA", FF=str(FF) if FF is not None else "NA", r=r,
                    eA=eA, fA=fA)
    except Unknown as u:
        return dict(unknown=True, missing=u.args[0], r=r)


# ---------------------------------------------------------------------------------------------------------------- Ours
def our_flow(req):
    for pre, fl in (("ouredge38_a", "v16"), ("ouredge38_b", "v16"), ("ouredge38_c", "v16"), ("ouredge38_u4", "u4"),
                    ("ouredge38_v20", "v20"), ("ouredge38_v22", "v22"), ("ouredge38_v24", "v24"), ("ouredge38_v26", "v26"),
                    ("tfedge_arm", "tf_arm"), ("tfedge_comp", "tf_comp"), ("tfedge_cut", "tf_cut"), ("tfedge_v28", "v28"),
                    ("u8edge", "u8"), ("val_edge", "val")):
        if req.startswith(pre):
            return fl
    return req


def is_pass(v):
    return v is not None and v.startswith("PASS ")


def load_ours():
    tasks = []
    keys = sorted({tuple(k.split("/")[1:3]) for k in RAW if k.split("/")[1].startswith(("tfedge_", "ouredge38_", "u8edge_", "val_edge_"))
                   and k.endswith("/rows.tsv")})
    for req, tid in keys:
        p = f"results/{req}/{tid}/"
        rt = RAW.get(p + "result.txt") or ""
        if not rt.startswith("status=EDGE"):
            continue
        res = dict(re.findall(r"(\w+)=(\S+)", rt.splitlines()[0]))
        lad = RAW.get(p + "ladder.txt") or ""
        desc = {}
        for l in lad.splitlines():
            m = re.match(r"^(\S+)\s+removes\s+(\d+) element\(s\) vs ship;\s*(.*)$", l)
            if m:
                desc[m.group(1)] = m.group(3)
        CH = ["ship", "ke", "ke1"]
        n = 1
        while f"d{n}" in desc:
            CH.append(f"d{n}"); n += 1
        CH.append("all1")
        L, prev = [], None
        for r in CH:
            c = desc.get(r)
            if c is None:
                continue
            if c == prev:
                continue
            L.append(r); prev = c
        verd = {}
        bres = {}
        for k, v in files_of(p + "g/").items():
            m = re.match(r"^(\S+)_m(\d)/(verdict|benchres)\.txt$", k)
            if not m or v is None:
                continue
            if m.group(3) == "verdict":
                verd[(m.group(1), int(m.group(2)))] = v.splitlines()[0] if v.strip() else ""
            else:
                bres[(m.group(1), int(m.group(2)))] = v
        rows = [l.split("\t") for l in (RAW.get(p + "rows.tsv") or "").splitlines() if l.strip()]
        ph = RAW.get(p + "phases.txt") or ""
        m = re.search(r"^gls-sim\s+(\d+)", ph, re.M)
        tasks.append(dict(req=req, tid=tid, kernel=res.get("kernel"), seed=res.get("seed"), E=res.get("edge"),
                          FF=res.get("first_fail"), status=rt.split(" ")[0], runs=int(res.get("runs", 0) or 0), L=L,
                          verd=verd, bres=bres, rows=rows, flow=our_flow(req), date=job_date(RAW.get(p + "log.txt")),
                          gls_sim_s=int(m.group(1)) if m else None, task=(RAW.get(p + "task.txt") or "").splitlines()[0]
                          if RAW.get(p + "task.txt") else ""))
    return tasks


class OurRun:
    def __init__(self, t, J):
        self.t, self.J, self.L = t, J, t["L"]
        self.tested = {}
        self.calls = []

    def v(self, r, m):
        x = self.t["verd"].get((r, m))
        if x is None or x.startswith("STOPPED"):
            raise Unknown((r, m))
        return x

    def run(self, pm):
        pm = [x for x in pm if x not in self.tested]
        if not pm:
            return
        vs = [self.v(*x) for x in pm]
        for x, v in zip(pm, vs):
            self.tested[x] = v
        self.calls.append(pm)

    def p(self, r, m):
        return is_pass(self.tested.get((r, m)))

    def meta_phase(self, c):
        """META 1 and 2 on rung c, walking up on a failure (today's).  Returns c (edge index) or -1"""
        L = self.L
        while c >= 0:
            self.run([(L[c], 1), (L[c], 2)])
            if self.p(L[c], 1) and self.p(L[c], 2):
                break
            c -= 1
        return c

    def finish(self, c, ff):
        L = self.L
        c = self.meta_phase(c)
        if c < 0:
            return "SHIP-META-FAILED", None
        return L[c], (L[c + 1] if c + 1 < len(L) else "none")

    def today(self, start=1):
        L, N = self.L, len(self.L)
        self.run([("ship", 0)])
        ff = None; i = start
        while i < N and ff is None:
            B = L[i:i + self.J]
            # rungs below a batch's first failure were run before 2026-12-14 and STOPPED after: no verdict needed
            got = []
            for r in B:
                x = self.t["verd"].get((r, 0))
                if x is None or x.startswith("STOPPED"):
                    if any(not is_pass(self.tested.get((q, 0))) for q in got):
                        continue
                    raise Unknown((r, 0))
                got.append(r); self.tested[(r, 0)] = x
            self.calls.append([(r, 0) for r in got])
            for k, r in enumerate(B):
                if (r, 0) in self.tested and not self.p(r, 0):
                    ff = i + k; break
            i += self.J
        c = (ff if ff is not None else N) - 1
        return self.finish(c, ff)

    def bisect(self, k_ary=1, lo0=0):
        L, N = self.L, len(self.L)
        self.run([("ship", 0)])
        lo, hi = lo0, N   # lo passes META 0 (ship); hi = first failing (N = virtual, beyond all1)
        if lo0 > 0:
            self.run([(L[lo0], 0)])
            if not self.p(L[lo0], 0):
                # the start rung failed: walk up one batch at a time (today's top-down rule above it)
                hi = lo0; lo = 0
        while hi - lo > 1:
            if k_ary == 1:
                pts = [(lo + hi) // 2]
            else:
                q = min(k_ary, hi - lo - 1)
                pts = sorted({lo + round((hi - lo) * (j + 1) / (q + 1)) for j in range(q)})
                pts = [i for i in pts if lo < i < hi]
            self.run([(L[i], 0) for i in pts])
            f = [i for i in pts if not self.p(L[i], 0)]
            if f:
                hi = min(f)
            ps = [i for i in pts if i < hi and self.p(L[i], 0)]
            if ps:
                lo = max(ps)
        return self.finish(hi - 1, hi if hi < N else None)

    def contig(self, s):
        """start the top-down batches at rung index s (>= 1); if the first rung tested fails, walk up in batches of J"""
        L, N = self.L, len(self.L)
        self.run([("ship", 0)])
        s = max(1, min(s, N - 1))
        top = s
        i = s; ff = None
        while i < N and ff is None:
            B = L[i:i + self.J]
            self.run([(r, 0) for r in B])
            for k, r in enumerate(B):
                if not self.p(r, 0):
                    ff = i + k; break
            i += self.J
        while ff is not None and ff == top and top > 1:
            B = L[max(1, top - self.J):top]
            self.run([(r, 0) for r in B])
            top = max(1, top - self.J)
            f = [j for j in range(top, top + len(B)) if not self.p(L[j], 0)]
            if f:
                ff = min(f)
        c = (ff if ff is not None else N) - 1
        return self.finish(c, ff)

    def runs(self):
        return len(self.tested)


def our_policy(t, J, kind, **kw):
    r = OurRun(t, J)
    try:
        if kind == "today":
            E, FF = r.today()
        elif kind == "bisect":
            E, FF = r.bisect(1)
        elif kind == "kary":
            E, FF = r.bisect(J)
        elif kind == "contig":
            E, FF = r.contig(kw["s"])
        else:
            raise ValueError(kind)
        return dict(unknown=False, E=E, FF=FF, r=r)
    except Unknown as u:
        return dict(unknown=True, missing=u.args[0], r=r)
