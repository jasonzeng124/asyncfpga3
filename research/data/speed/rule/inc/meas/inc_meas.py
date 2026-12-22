"""rule_inc measurement (CA_INC_MEAS=DIR [CA_INC_PREV=DIR of the previous sizer round, same band]): which base-run memo
work of this round is a pure function of inputs that did not change since the previous round.  Not for landing.

Graphs / back maps are identified by ROLE (first appearance of their fingerprint in the run); every other key part
(sets: content; pins; switches) as is.  C = pins whose entry (out-arcs with weights, or back-map entry) differs in
any role between the rounds (or exists in one only).  A base-run entry of this round is REUSABLE if its canonical
key was computed in the previous round and its read set (memo_weight / call: the pins it noted + every pin of the
walks it read per pin; a level walk: every pin of its levels) holds no pin of C.  Topology functions (memo_topo) have
no read set: reported apart.  Fork proxy: per sensitivity line L, the base entries a fork recomputes (read set meets
L's changed pins), and those of them reusable across rounds (also L's own pins outside C)."""
import collections, hashlib, os, pickle, sys, time, types
import ca_fast as F


def canon(x):
    if isinstance(x, tuple):
        if x in F._FPROLE:
            return ("R", F._FPROLE[x])
        return tuple(canon(y) for y in x)
    if isinstance(x, types.CodeType):
        return ("code", os.path.basename(x.co_filename), x.co_firstlineno, x.co_name)
    if isinstance(x, (set, frozenset)):
        return ("fs", tuple(sorted(repr(canon(y)) for y in x)))
    if callable(x):
        c = getattr(x, "__code__", None)
        return ("fn", canon(c) if c is not None else repr(type(x)))
    return x


def _roles(c, acc=None):
    acc = set() if acc is None else acc
    if isinstance(c, tuple):
        if len(c) == 2 and c[0] == "R" and isinstance(c[1], int):
            acc.add(c[1])
        else:
            for y in c:
                _roles(y, acc)
    return frozenset(acc)


LOCAL = ("twalk", "skew_walk", "walk_floor", "latch_enables")   # read only the graphs in their key


def digest(key):
    return hashlib.sha1(repr(canon(key)).encode()).hexdigest()


def sig(kind, v):
    if isinstance(v, (set, frozenset)):
        return hash(frozenset(v))
    try:
        return hash(tuple(v))
    except TypeError:
        return hash(repr(v))


def msig(v):
    if isinstance(v, (set, frozenset)):
        return hash(frozenset(v))
    try:
        return hash(tuple(sorted(v)))
    except TypeError:
        return hash(repr(sorted(map(repr, v))))


def dump(lines, sens_macs, RE_LINK, pin_split):
    out = os.environ["CA_INC_MEAS"]
    prev = os.environ.get("CA_INC_PREV")
    os.makedirs(out, exist_ok=True)
    t = os.times()
    cpu_self = t.user + t.system
    cpu_ch = t.children_user + t.children_system
    sigs, msigs = {}, {}
    for i, (kind, d) in F._ROLEOBJ.items():
        sigs[i] = (kind, len(d), {p: sig(kind, v) for p, v in d.items()})
        msigs[i] = {p: msig(v) for p, v in d.items()}
    walk_pins = {}

    def wpins(W):
        r = walk_pins.get(id(W))
        if r is None:
            s = set()
            for tab in W.out:
                s.update(tab)
            r = walk_pins[id(W)] = (W, frozenset(s))
        return r[1]
    ents = {}
    for key, e in F.M.store.items():
        if e[0] != 0:
            continue
        name = key[0]
        exc = F._TX.get(key, (name, 0.0))[1]
        if isinstance(e[2], F._Walk):
            rs = wpins(e[2])
            kind = "level"
        elif e[1] is not None:
            rs = set(e[1])
            if len(e) > 4 and e[4]:
                for wk in e[4]:
                    we = F.M.store.get(wk)
                    if we is not None and isinstance(we[2], F._Walk):
                        rs |= wpins(we[2])
            rs = frozenset(rs)
            kind = "weight"
        else:
            rs = None
            kind = "topo"
        ents[key] = (name, kind, exc, rs, digest(key), _roles(canon(key)))
    keys = {d: (n, k, x) for (n, k, x, _, d, _) in ents.values()}
    with open(os.path.join(out, "meas.pkl"), "wb") as f:
        pickle.dump({"sigs": sigs, "msigs": msigs, "keys": keys, "cpu_self": cpu_self, "cpu_ch": cpu_ch}, f,
                    protocol=4)
    L = []
    w = L.append
    w("rule_inc measurement %s  base run CPU self %.1f s children %.1f s  memo entries %d  roles %d" %
      (out, cpu_self, cpu_ch, len(ents), len(sigs)))
    tot = collections.Counter()
    for (n, k, x, rs, d, _) in ents.values():
        tot[k] += x
    w("exclusive CPU by kind: " + "  ".join("%s %.1f" % kv for kv in sorted(tot.items())) +
      "  unmemoized (self - all) %.1f" % (cpu_self - sum(tot.values())))
    if not prev or not os.path.exists(os.path.join(prev, "meas.pkl")):
        w("no previous round")
        open(os.path.join(out, "inc.txt"), "w").write("\n".join(L) + "\n")
        return
    P = pickle.load(open(os.path.join(prev, "meas.pkl"), "rb"))
    pk = P["keys"]
    nk = sum(1 for (n, k, x, rs, d, _) in ents.values() if d in pk)
    w("keys of this round found in the previous one: %d of %d" % (nk, len(ents)))
    lp = {mac: F.changed_pins({b: 0.0 for b in lines[mac]}, RE_LINK, pin_split) for mac in sens_macs}
    for variant, mine, theirs in (("EXACT (per-pin lists, order kept)", {i: v[2] for i, v in sigs.items()},
                                   {i: v[2] for i, v in P["sigs"].items()}),
                                  ("IF THE PARSE ORDER WERE CANONICAL (per-pin multisets)", msigs, P.get("msigs"))):
        if theirs is None:
            continue
        w("")
        w("== " + variant)
        _analyze(w, L, ents, pk, mine, theirs, sigs, P, cpu_self, sens_macs, lp)
    open(os.path.join(out, "inc.txt"), "w").write("\n".join(L) + "\n")


def _analyze(w, L, ents, pk, mine, theirs, sigs, P, cpu_self, sens_macs, lp):
    C = set()
    CR = {}
    rolerow = []
    for i, s in mine.items():
        o = theirs.get(i)
        if o is None or P["sigs"][i][0] != sigs[i][0]:
            rolerow.append("role %d %s n %d: not in previous round" % (i, sigs[i][0], sigs[i][1]))
            continue
        ch = {p for p in s if o.get(p) != s[p]} | {p for p in o if p not in s}
        rolerow.append("role %d %s n %d -> %d: changed %d" % (i, sigs[i][0], P["sigs"][i][1], sigs[i][1], len(ch)))
        C |= ch
        CR[i] = frozenset(ch)
    C = frozenset(C)
    w("changed pins (union over roles) %d; per role: %s" % (len(C), "; ".join(r.split(": ")[1] for r in rolerow)))
    CE = {}

    def c_of(n, roles):
        if n not in LOCAL:
            return C
        r = CE.get(roles)
        if r is None:
            r = CE[roles] = frozenset().union(*[CR.get(i, C) for i in roles]) if roles else C
        return r
    by = collections.defaultdict(lambda: collections.Counter())
    for key, (n, k, x, rs, d, ro) in ents.items():
        b = by[(n, k)]
        b["n"] += 1
        b["cpu"] += x
        if d not in pk:
            b["nokey"] += 1
            b["cpu_nokey"] += x
        elif rs is None:
            b["topo_key"] += 1
            b["cpu_topo_key"] += x
        elif rs.isdisjoint(c_of(n, ro)):
            b["reuse"] += 1
            b["cpu_reuse"] += x
        else:
            b["stale"] += 1
            b["cpu_stale"] += x
    w("%-24s %-6s %7s %9s %7s %9s %7s %9s %7s %9s" % ("name", "kind", "n", "cpu", "reuse", "cpu_reuse", "stale",
                                                      "cpu_stale", "nokey", "cpu_nokey"))
    S = collections.Counter()
    for (n, k), b in sorted(by.items(), key=lambda kv: -kv[1]["cpu"]):
        if b["cpu"] >= 0.05 or b["reuse"] or n in LOCAL:
            w("%-24s %-6s %7d %9.1f %7d %9.1f %7d %9.1f %7d %9.1f" % (
                n[:24], k, b["n"], b["cpu"], b["reuse"], b["cpu_reuse"], b["stale"], b["cpu_stale"], b["nokey"],
                b["cpu_nokey"]))
        S.update(b)
    tw = collections.defaultdict(lambda: [0, 0.0, 0])
    for key, (n, k, x, rs, d, ro) in ents.items():
        if n != "twalk" or rs is None:
            continue
        st = "reuse" if (d in pk and rs.isdisjoint(c_of(n, ro))) else "stale"
        sz = len(rs)
        b = "<100" if sz < 100 else "<1k" if sz < 1000 else "<10k" if sz < 10000 else ">=10k"
        t = tw[(st, "confined" if key[5] is not None else "unconfined", "late" if key[4] else "early", b)]
        t[0] += 1
        t[1] += x
        t[2] += sz
    for kk in sorted(tw, key=lambda q: -tw[q][1]):
        n_, x_, s_ = tw[kk]
        w("  twalk %-6s %-10s %-5s size%-6s n %6d cpu %7.2f s mean pins %7.0f" % (kk + (n_, x_, s_ / max(n_, 1))))
    w("TOTAL memo excl CPU %.1f: reusable %.1f (%.1f %%), stale %.1f, key not in prev %.1f, topo (no read set) %.1f" % (
        S["cpu"], S["cpu_reuse"], 100 * S["cpu_reuse"] / max(S["cpu"], 1e-9), S["cpu_stale"], S["cpu_nokey"],
        S["cpu_topo_key"]))
    w("base run CPU self %.1f: reusable share %.1f %% (memo work only; unmemoized and topology work recomputed)" % (
        cpu_self, 100 * S["cpu_reuse"] / max(cpu_self, 1e-9)))
    wl = [(x, rs, d in pk, c_of(n, ro)) for key, (n, k, x, rs, d, ro) in ents.items() if rs]
    tf = collections.Counter()
    rows = []
    for mac in sens_macs:
        cp = lp[mac]
        own_ok = cp.isdisjoint(C)
        st = rr = 0.0
        nst = nrr = 0
        for x, rs, inprev, ce in wl:
            if not rs.isdisjoint(cp):
                st += x
                nst += 1
                if own_ok and inprev and rs.isdisjoint(ce):
                    rr += x
                    nrr += 1
        tf["stale"] += st
        tf["reuse"] += rr
        tf["lines"] += 1
        tf["lines_own_ok"] += own_ok
        tf["lines_all"] += (own_ok and nrr == nst)
        rows.append("  %-44s cp %4d own_unchanged %d recomputed %5d %7.2f s reusable %5d %7.2f s" % (
            mac[:44], len(cp), own_ok, nst, st, nrr, rr))
    w("FORK proxy (%d lines): base entries a fork recomputes, excl CPU sum %.1f s; reusable across rounds %.1f s "
      "(%.1f %%); lines with own pins unchanged %d; lines with every recomputed entry reusable %d" % (
          tf["lines"], tf["stale"], tf["reuse"], 100 * tf["reuse"] / max(tf["stale"], 1e-9), tf["lines_own_ok"],
          tf["lines_all"]))
    L.extend(rows)
