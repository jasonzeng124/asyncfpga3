"""ca_fast.py -- CA_FAST=1 (opt-in): corner_audit.py's audit runs, the same audits, shared between runs.

corner_audit.py measures which line a constraint depends on by re-running every audit (tighten.main, skew.main,
rule A', A'j, arb_fork) once per sized line with that line's internal arcs set to 0, each run a fresh process that
re-parses the route and re-derives everything: O(lines x design), ~1.5 h per rule step on gcd on the farm.  But such a
run changes nothing except the WEIGHTS of the arcs whose source is a pin of that line (its CHANGED pins): the graph's
topology, the storage nodes, the cells, the routed JSON, and every computation that reads none of those arcs come out
the same.  This module makes that reuse exact.  Nothing in the audits' arithmetic is re-implemented; their own
functions run, with a memo around some of the functions they call:

  * TOPOLOGY functions (reaches, site_peers, cell_boundary, starts_reaching, latch_data_pins, chain_endpoints,
    request_sites, find_chains, storage_nodes, state_nodes, the side-arc sets, back_reach, false_arcs,
    select_consumers, measure_delay_element; pin_split / is_output as dict lookups): they read no arc weight; keyed by
    an order-sensitive fingerprint of their arguments' content (pins, arcs without weights, iteration order kept),
    reused in every run.
  * WEIGHT functions (tighten.walk -- every Timing table --, latch_enables, and the composites earliest_disturbance,
    upstream_data_lag and corner_audit's per-site rows A' / A'j): keyed the same way; each entry records its READ SET,
    every pin whose outgoing arcs it read (a walk table: every pin in it; a composite: the union of what it called).
    A base-run entry is reused in a later run while its read set holds none of that run's changed pins.
  * LEVEL walks (skew.walk, walk_floor: one arrival table per storage-crossing count): level k is made from levels
    < k and the arcs of its own pins, so a base-run walk is handed to a later run up to the level before the first
    one holding a changed pin, behind a guard (_Walk) that makes the walk again on that run's arcs before any deeper
    level is read; every level read notes levels 0..k to the composites being computed.
  * earliest_disturbance (rule H's Dijkstra over the state nodes, arcs = the walk tables): its labels are shortest
    distances and its `hit` a minimum, both unique; in a run whose every scaled line is at a factor <= 1 (a sensitivity
    run: arcs only get shorter) it is updated from the base run's labels, relaxing from the nodes whose table changed
    -- the textbook update for decreased arc weights; any other run makes it in full.  CA_FAST_SELFCHECK=1 runs
    tighten's own function beside it and stops on any difference.
  * the graphs the audits derive (routed_graph, Timing's side-pruned graphs, rule A''s incoming arcs): built in the
    base run; a later run copies them and rebuilds the changed pins' entries only.
  * the base run is made in-process; every later run (one per sized line, each verify) is a fork of that process
    (Pool), so the parse, the routed JSON and the memo are inherited, not re-read.  arb_fork (rule J) reads the
    corner SDF file itself and no scaled arc, so a forked run reuses the base run's rule J log.
  * a memoized function that prints (upstream_data_lag's warnings) replays its output on a hit, so every log is the
    same text.

Exactness rests on: the audits are deterministic within one process and its forks (one hash seed); a memoized
function's result depends only on its arguments' content and the arcs in its read set; no caller mutates a returned
object (starts_reaching's result is, by rule D: it is handed out as a copy).  research/tools/auto/ca_fast_check.py
compares runs with the old path one by one, research/tools/auto/ca_fast_e2e.sh the whole rule's outputs.  Off (unset),
nothing here is imported."""
import collections, contextlib, copy, heapq, io, json, math, os, re, sys, tempfile, time

# ---------------------------------------------------------------- fingerprints (topology only, order-sensitive)


class G(collections.defaultdict):
    """parse_sdf's edges (defaultdict(list) of (dst, w)), with a topology fingerprint kept across assignments: an
    assignment that changes a pin's destinations (or adds a pin) drops it; one that only changes weights keeps it."""

    def __init__(self, *a, **k):
        super().__init__(*a, **k)
        self._tfp = None
        self._rc = None              # (stops, {start: reaches(self, start, stops)}): valid while _tfp is

    def __setattr__(self, name, val):
        object.__setattr__(self, name, val)
        if name == "_tfp" and val is None:
            object.__setattr__(self, "_rc", None)

    def __setitem__(self, key, val):
        if self._tfp is not None:
            old = dict.get(self, key)
            if old is None or len(old) != len(val) or any(x[0] != y[0] for x, y in zip(old, val)):
                self._tfp = None
        dict.__setitem__(self, key, val)

    def __delitem__(self, key):
        self._tfp = None
        dict.__delitem__(self, key)

    def pop(self, *a):
        self._tfp = None
        return dict.pop(self, *a)

    def popitem(self):
        self._tfp = None
        return dict.popitem(self)

    def clear(self):
        self._tfp = None
        dict.clear(self)

    def update(self, *a, **k):
        self._tfp = None
        dict.update(self, *a, **k)

    def setdefault(self, key, default=None):
        if key not in self:
            self._tfp = None
        return dict.setdefault(self, key, default)


def _graph_fp(d):
    """{pin: [(pin, w), ...]} -> fingerprint of the topology, weights left out, order kept."""
    t = tuple((k, tuple(x[0] for x in v)) for k, v in d.items())
    return ("g", len(t), sum(len(x[1]) for x in t), hash(t))


def _back_fp(d):
    """{pin: set(pins)} (or lists of pins) -> fingerprint, iteration order kept."""
    t = tuple((k, tuple(v)) for k, v in d.items())
    return ("b", len(t), hash(t))


def _seq_fp(s):
    t = tuple(s)
    return ("s", len(t), hash(t))


_IDFP = {}     # id(obj) -> (obj, len(obj), kind, fp): strong reference, so an id is never reused while cached


def _cached(o, kind, fn):
    e = _IDFP.get(id(o))
    if e is not None and e[0] is o and e[1] == len(o) and e[2] == kind:
        return e[3]
    f = fn(o)
    _IDFP[id(o)] = (o, len(o), kind, f)
    return f


def fp_graph(d):
    if isinstance(d, G):
        if d._tfp is None:
            d._tfp = _graph_fp(d)
        return d._tfp
    return _cached(d, "g", _graph_fp)


def fp_back(d):
    return _cached(d, "b", _back_fp)


def fp_set(s):
    if isinstance(s, frozenset) and len(s) < 64:
        return ("s", len(s), hash(tuple(s)))
    return _cached(s, "s", _seq_fp)


def fp_small(s):
    """A small set built per call (insts, en_pins, srcs, targets): no id cache."""
    return _seq_fp(s)


# ---------------------------------------------------------------- the memo


class Memo:
    def __init__(self):
        self.store = {}          # key -> (gen, readset or None, result, printed text or None)
        self.gen = 0             # 0: the base run (the parent); 1: a forked run
        self.changed = frozenset()
        self.decrease_only = False   # every scaled line at a factor <= 1 (a sensitivity run): weights only fall
        self.acc = []            # read-set accumulators of the composites being computed (innermost last)
        self.facc = []           # their per-pin walk reads (_fine): {walk key: {pin: deepest level read}}
        self.fs = {}             # a forked run's first_stale per walk key (_fine_ok)
        self.accn = []           # each one's serial (_push), for _Walk.touch
        self.nacc = 0
        self._stale = None
        self._stw = None         # (stale_keys(), its twalk index): _stale_twalk
        self.stats = collections.Counter()
        self.kept = []           # a forked run's replaced base-run entries (_put)


M = Memo()


def stale_keys():
    """The base-run entries a forked run cannot reuse (read set meets the changed pins), once per run."""
    if M._stale is None:
        C = M.changed
        M._stale = frozenset(k for k, e in M.store.items()
                             if e[0] == 0 and e[1] is not None and not e[1].isdisjoint(C))
    return M._stale


_NO = object()


def _stale_twalk():
    """stale_keys()'s tighten.walk entries of the earliest walk (longest False, confine None), indexed
    {(fp_graph, fp_set): {start pin}}, once per run: `("twalk",) + k + (s, False, None) in stale_keys()` is
    `s in this[k]`, with the same == and hash, without building a key per pin."""
    st = stale_keys()
    if M._stw is None or M._stw[0] is not st:
        ix = {}
        for k in st:
            if len(k) == 6 and k[0] == "twalk" and k[4] == False and k[5] == None:   # noqa: E711,E712 (tuple ==)
                ix.setdefault((k[1], k[2]), set()).add(k[3])
        M._stw = (st, ix)
    return M._stw[1]


def _put(key, v):
    """M.store[key] = v.  A forked run keeps the base run's entry it replaces (in M.kept, which nothing reads)
    instead of freeing it.  The entry and everything it holds (a read set, a walk's tables) are the parent's memory:
    freeing them in the fork writes every object's count, a copy-on-write fault per page, to give back memory
    os._exit gives back anyway."""
    if M.gen:
        old = M.store.get(key)
        if old is not None and old[0] == 0:
            M.kept.append(old)
    M.store[key] = v


def _valid(e):
    if e[1] is None or e[0] != 0 or M.gen == 0:
        return True
    if not e[1].isdisjoint(M.changed):
        return False
    return len(e) < 5 or not e[4] or _fine_ok(e[4])


def _note(rs):
    """Add rs to the innermost composite's read set only: each composite hands its whole read set to the one around
    it when it ends (_pop and the _note after it), so every enclosing one ends with the same set as when each note
    went to all of them."""
    if rs and M.acc:
        M.acc[-1].update(rs)


def _note_fine(f):
    """Add per-pin walk reads {walk key: {pin: level}} to the innermost composite's (the deeper level wins)."""
    if f and M.facc:
        d = M.facc[-1]
        for wk, pins in f.items():
            t = d.get(wk)
            if t is None:
                d[wk] = dict(pins)
                continue
            for p, k in pins.items():
                if t.get(p, -1) < k:
                    t[p] = k


def _push():
    acc = set()
    M.nacc += 1
    M.acc.append(acc)
    M.accn.append(M.nacc)
    M.facc.append({})
    return acc


def _pop(acc, ok):
    """ok: the caller notes the finished read set itself; on an exception the enclosing composite still gets what
    this one read (as it did when notes went to every composite at once)."""
    M.acc.pop()
    M.accn.pop()
    f = M.facc.pop()
    if not ok and acc and M.acc:
        M.acc[-1].update(acc)
    if not ok:
        _note_fine(f)


def memo_topo(name, fn, keyf, copy=None):
    def wrapped(*a, **k):
        key = keyf(*a, **k)
        if key is None:
            return fn(*a, **k)
        key = (name,) + key
        e = M.store.get(key)
        if e is None:
            M.stats[name + " miss"] += 1
            r = fn(*a, **k)
            _put(key, (M.gen, None, r, None))
        else:
            M.stats[name + " hit"] += 1
            r = e[2]
        return copy(r) if copy else r
    wrapped.__wrapped__ = fn
    return wrapped


_FORK_RS = """A forked run (M.gen 1) keeps no read sets: nothing reads them.  _valid takes a forked run's own entry as valid
on e[0] != 0 before it looks at the set; stale_keys() and _stale_twalk() read the base run's entries only; and a
read set noted into an enclosing composite only ever becomes that composite's read set, another forked-run entry's.
The run's results go back to the parent as JSON, and its memo dies with it.  So its entries are stored with read set
None (which _valid also takes as valid), and no composite accumulator is open in it (Pool.run empties the stack it
inherits), which makes _note and _Walk.touch's noting no-ops there."""


def _run(fn, a, k, prints):
    if prints:
        buf = io.StringIO()
        with contextlib.redirect_stdout(buf):
            r = fn(*a, **k)
        txt = buf.getvalue()
        sys.stdout.write(txt)
        return r, txt
    return fn(*a, **k), None


def memo_weight(name, fn, keyf, readset, prints=False):
    """readset(result, args) -> the pins whose outgoing arcs the call read (None: use what the inner calls noted)."""
    def wrapped(*a, **k):
        key = keyf(*a, **k)
        if key is None:
            return fn(*a, **k)
        key = (name,) + key
        e = M.store.get(key)
        if e is not None and _valid(e):
            M.stats[name + " hit"] += 1
            _note(e[1])
            if len(e) > 4:
                _note_fine(e[4])
            if e[3]:
                sys.stdout.write(e[3])
            return e[2]
        M.stats[name + (" miss" if e is None else " stale")] += 1
        if M.gen:           # a forked run keeps no read sets (_FORK_RS)
            r, txt = _run(fn, a, k, prints)
            _put(key, (M.gen, None, r, txt or None))
            return r
        acc = _push()
        facc = M.facc[-1]
        ok = False
        try:
            r, txt = _run(fn, a, k, prints)
            ok = True
        finally:
            _pop(acc, ok)
        own = readset(r, a, k) if readset else None
        if own:
            acc.update(own)
        rs = frozenset(acc)
        _put(key, (M.gen, rs, r, txt or None, facc or None))
        _note(rs)
        _note_fine(facc)
        return r
    wrapped.__wrapped__ = fn
    return wrapped


class _Lv(list):
    """One of a level walk's two lists (arrival tables, predecessor maps: one per storage-crossing count), as the
    list the walk returned.  Every read of level k goes through _Walk.touch(k) first: it notes the pins levels
    0..k hold (reading level k depends on all of them) to the composites being computed, and, in a forked run, makes
    the walk again on this run's arcs before handing out a level the base run's walk is not valid for."""
    __slots__ = ("_w",)

    def __getitem__(self, k):
        if isinstance(k, slice):
            r = range(*k.indices(len(self)))
            if len(r):
                self._w.touch(max(r))
            return list.__getitem__(self, k)
        self._w.touch(k if k >= 0 else len(self) + k)
        return list.__getitem__(self, k)

    def __iter__(self):
        for i in range(len(self)):
            self._w.touch(i)
            yield list.__getitem__(self, i)


class _Walk:
    """A level walk's result.  upto None: every level is this run's; upto u: levels 0..u are the base run's and read
    no pin this run changed (so they are what the walk makes on this run's arcs), and `redo` makes the walk again
    before any deeper level is read."""

    def __init__(self, r, upto=None, redo=None):
        self.out, self.pred = r
        self.upto, self.redo = upto, redo
        self.noted = None        # (serial of the composite, k): levels 0..k are already in its read set
        self.key = None          # its memo key (memo_levels)
        self.base = None         # a forked run's walk: the base-run walk it replaces (_fine_ok compares with it)
        self.views = (_Lv(), _Lv())
        list.extend(self.views[0], self.out)
        list.extend(self.views[1], self.pred)
        self.views[0]._w = self.views[1]._w = self

    def touch_quiet(self, k):
        """touch(k) without noting levels 0..k to a composite: a per-pin read (_fine) notes the pin itself."""
        if self.upto is not None and min(k, len(self.out) - 1) > self.upto:
            acc, M.acc = M.acc, []
            try:
                self.touch(k)
            finally:
                M.acc = acc

    def touch(self, k):
        if k >= len(self.out):
            k = len(self.out) - 1
        if k < 0:
            return
        if self.upto is not None and k > self.upto:
            M.stats["walk redo"] += 1
            self.out, self.pred = self.redo()
            self.upto = self.redo = self.noted = None
            list.__setitem__(self.views[0], slice(None), self.out)
            list.__setitem__(self.views[1], slice(None), self.pred)
        if M.acc:
            # Levels 0..k into the innermost composite's read set; the levels this composite already has from this
            # walk are not added again (a read set only grows, and these tables change only by the redo above).
            n = M.accn[-1]
            k0 = self.noted[1] if self.noted is not None and self.noted[0] == n else -1
            if k > k0:
                a = M.acc[-1]
                for tab in self.out[k0 + 1:k + 1]:
                    a.update(tab)
                self.noted = (n, k)

    def first_stale(self, C):
        for i, tab in enumerate(self.out):
            for c in C:
                if c in tab:
                    return i
        return None


def _fork_walk(key, e, fs, name, fn, a, k):
    """memo_levels in a forked run, on the base-run walk entry e whose first level holding a changed pin is fs > 0:
    levels 0..fs-1 are the base run's, and the redo (from level fs - 1, _resume) on THIS run's arguments (a, k: its
    arcs) is made before a deeper level is read."""
    W = e[2]
    if fs > 0:
        if name in ("skew_walk", "walk_floor"):   # the redo goes on from level fs - 1 (_resume), not from 0
            pre = (W.out[:fs], W.pred[:fs])
            W2 = _Walk((W.out, W.pred), fs - 1, lambda: fn(*a, **k, _resume=pre))
        else:
            W2 = _Walk((W.out, W.pred), fs - 1, lambda: fn(*a, **k))
    else:
        W2 = _Walk(fn(*a, **k))
    W2.key, W2.base = key, W
    _put(key, (M.gen, None, W2, None))
    return W2


_NO_ENTRY = object()


def _fine_ok(fine):
    """A forked run: do the walks give every pin a base-run composite read pin by pin (_fine) the same entries --
    arrival and predecessor, at every level up to the deepest it read -- as they gave the base run?  A level below
    the walk's first one holding a changed pin is the base run's own; deeper ones are compared on this run's walk
    (made, or resumed, as memo_levels makes it for any reader).  A walk this run has not asked for yet, with a pin
    read at or past its first changed level, makes the composite stale: only memo_levels has this run's arcs to make
    it on, and the composite's own recomputation asks for it; the composites after it then compare against it."""
    for wk, pins in fine.items():
        e = M.store.get(wk)
        if e is None:
            return False
        W = e[2]
        base = W if e[0] == 0 else W.base
        if base is None:
            return False
        fs = M.fs.get(wk, _NO_ENTRY)
        if fs is _NO_ENTRY:
            fs = M.fs[wk] = base.first_stale(M.changed)
        if fs is None:
            continue
        need = [(p, kp) for p, kp in pins.items() if kp >= fs]
        if not need:
            continue
        if e[0] == 0:
            return False
        W.touch_quiet(max(kp for _, kp in need))
        for p, kp in need:
            for lv in range(fs, min(kp, len(base.out) - 1) + 1):
                if lv >= len(W.out):
                    return False
                if (W.out[lv].get(p, _NO_ENTRY) != base.out[lv].get(p, _NO_ENTRY)
                        or W.pred[lv].get(p, _NO_ENTRY) != base.pred[lv].get(p, _NO_ENTRY)):
                    return False
            if len(W.out) != len(base.out):
                return False
    return True


def _fine(W, k, pin):
    """A per-pin read of pin's entries in levels 0..k of walk W, into the innermost composite (base run only)."""
    if M.facc and W.key is not None:
        d = M.facc[-1].get(W.key)
        if d is None:
            d = M.facc[-1][W.key] = {}
        if d.get(pin, -1) < k:
            d[pin] = k


def fine_level_at(levels, pin):
    """skew.level_at, noting pin by pin (the original notes every pin of the levels it reads)."""
    if not isinstance(levels, _Lv):
        return _ORIG_LEVEL[0](levels, pin)
    W = levels._w
    n = list.__len__(levels)
    for k in range(n):
        W.touch_quiet(k)
        tab = list.__getitem__(levels, k)
        if pin in tab:
            _fine(W, k, pin)
            return tab[pin], k
    _fine(W, n - 1, pin)
    return None


def fine_level_get(levels, k, pin):
    if not isinstance(levels, _Lv):
        return _ORIG_LEVEL[1](levels, k, pin)
    W = levels._w
    kk = k if k >= 0 else list.__len__(levels) + k
    W.touch_quiet(kk)
    tab = list.__getitem__(levels, k)
    _fine(W, kk, pin)
    return tab.get(pin)


def fine_level_item(levels, k, pin):
    if not isinstance(levels, _Lv):
        return _ORIG_LEVEL[2](levels, k, pin)
    W = levels._w
    kk = k if k >= 0 else list.__len__(levels) + k
    W.touch_quiet(kk)
    tab = list.__getitem__(levels, k)
    _fine(W, kk, pin)
    return tab[pin]


_ORIG_LEVEL = []


def fine_path_to(orig):
    """skew.path_to, the same reads in the same order (rulefast8): on a level walk's predecessor list (_Lv) each hop is
    fine_level_get's read inlined (in C when no composite is open to note pins in: _walkc.c path_lv) -- _Walk.touch_quiet(k) made only when k is deeper than every level this call has
    touched (touch_quiet(k) after touch_quiet(k' >= k) does nothing: either k' was within the base run's levels, so k
    is, or the walk was made again and every level is this run's), the table read, the pin noted (_fine) when a
    composite is open.  Any other list goes to skew's own path_to."""
    C = getattr(getattr(sys.modules.get("skew"), "_WALKC", None), "path_lv", None)

    def path_to(pred_out, level, node):
        if not isinstance(pred_out, _Lv):
            return orig(pred_out, level, node)
        W = pred_out._w
        top = -1
        if C is not None and not (M.facc and W.key is not None) and type(level) is int:
            # no pin to note (a forked run): levels 0..level made readable here, the hops in C (_walkc.c path_lv),
            # which hands back NotImplemented for anything else -- the loop below then runs from the start
            top = level if level >= 0 else list.__len__(pred_out) + level
            W.touch_quiet(top)
            r = C(pred_out, level, node, top)
            if r is not NotImplemented:
                return r
        chain = [(level, node)]
        seen = {(level, node)}
        k, pin = level, node
        while True:
            kk = k if k >= 0 else list.__len__(pred_out) + k
            if kk > top:
                W.touch_quiet(kk)
                top = kk
            tab = list.__getitem__(pred_out, k)
            if M.facc and W.key is not None:
                _fine(W, kk, pin)
            p = tab.get(pin)
            if p is None:
                break
            if p in seen:
                return None
            seen.add(p)
            chain.append(p)
            k, pin = p
        chain.reverse()
        return chain
    path_to.__wrapped__ = orig
    return path_to


def memo_levels(name, fn, keyf):
    """skew.walk / walk_floor: keyed like memo_weight; a base-run walk is reused in a forked run up to the level
    before the first one holding a changed pin (a level's tables are made from the levels before it and the arcs of
    its own pins: every pin a level reads an arc of is in its table), behind _Walk's guard."""
    def wrapped(*a, **k):
        key = keyf(*a, **k)
        if key is None:
            return fn(*a, **k)
        key = (name,) + key
        e = M.store.get(key)
        if e is not None:
            W = e[2]
            if M.gen == 0 or e[0] != 0 or W.upto is not None:
                M.stats[name + " hit"] += 1
                return W.views
            fs = W.first_stale(M.changed)
            if fs is None:
                M.stats[name + " hit"] += 1
                return W.views
            if fs > 0:
                M.stats[name + " partial"] += 1
                return _fork_walk(key, e, fs, name, fn, a, k).views
        M.stats[name + (" miss" if e is None else " stale")] += 1
        W = _Walk(fn(*a, **k))
        W.key = key
        if M.gen and e is not None:
            W.base = e[2]
        _put(key, (M.gen, None, W, None))
        return W.views
    wrapped.__wrapped__ = fn
    return wrapped


def _fp_timing(t):
    return (fp_graph(t.edges), fp_set(t.stops))


_INSTALLED = []


def install(T, skew, ca):
    """Wrap the functions named in the docstring, once per process."""
    if _INSTALLED:
        return
    _INSTALLED.append(True)
    orig_parse = T.parse_sdf
    raw = {}

    def parse_sdf(path):
        p = str(path)
        if p not in raw:
            edges, celltype, n_io, n_ic = orig_parse(path)
            g = G(list)
            for k, v in edges.items():
                dict.__setitem__(g, k, v)
            g._tfp = _graph_fp(g)
            raw[p] = (g, celltype, n_io, n_ic)
        g0, celltype, n_io, n_ic = raw[p]
        g = G(list)
        dict.update(g, g0)           # the arc lists are shared: every caller replaces a list, none edits one
        g._tfp = g0._tfp
        return g, dict(celltype), n_io, n_ic
    T.parse_sdf = parse_sdf
    install.raw = raw

    # pin_split / is_output: the same function of the pin (is_output's pin sets are complete after the first parse,
    # which every run makes before anything else), answered from a dict after its first call per pin
    o_ps, o_io = T.pin_split, T.is_output

    class _PS(dict):
        def __missing__(self, pin):
            v = self[pin] = o_ps(pin)
            return v

    class _IO(dict):
        def __missing__(self, pin):
            v = self[pin] = o_io(pin)
            return v
    T.pin_split = _PS().__getitem__
    T.is_output = _IO().__getitem__
    reach = memo_topo("reaches", T.reaches, lambda e, s, st: (fp_graph(e), fp_set(st), s))

    def reaches(e, s, st):           # the same memo, with a per-graph-object front cache (rule A asks per site)
        if isinstance(e, G):
            rc = e._rc
            if rc is None or rc[0] is not st:
                rc = (st, {})
                object.__setattr__(e, "_rc", rc)
            r = rc[1].get(s)
            if r is None:
                r = rc[1][s] = reach(e, s, st)
            return r
        return reach(e, s, st)
    T.reaches = reaches
    # routed_graph and Timing's side-pruned graphs: built in the base run; a forked run copies them and rebuilds only
    # the pins its scale changed (every other pin's arcs are the base run's, the same parse pruned the same way)
    orig_rg = T.routed_graph

    def routed_graph(sdf):
        k = ("routed_graph", str(sdf))
        d = _DER.get(k)
        if d is None or M.gen == 0:
            r = orig_rg(sdf)
            if M.gen == 0 and d is None:
                fp_graph(r[0]), fp_back(r[1]), fp_set(r[2])
                _DER[k] = r
            return r
        pe, pb, ps = d
        g = T.parse_sdf(sdf)[0]                   # this run's arcs
        dead = T.false_arcs(g, sdf)[0]
        e = G(list)
        dict.update(e, pe)
        for src in M.changed:
            if src in g:
                dict.__setitem__(e, src, [(x, w) for x, w in g[src] if (src, x) not in dead])
        e._tfp = pe._tfp
        return e, pb, ps
    T.routed_graph = routed_graph

    def tinit(self, edges, stops):              # Timing.__init__, its two side-pruned graphs through side_pruned()
        self.edges, self.stops = edges, stops
        ff, fr = T.fastfall_side_arcs(edges), T.fastrise_side_arcs(edges)
        self.early_edges, self.fall_edges = side_pruned(edges, ff), side_pruned(edges, fr)
        self._late, self._early, self._fall, self._any = {}, {}, {}, {}
    T.Timing.__init__ = tinit

    # tighten.main / skew.main's false-arc cut, tighten.main's reverse map and its cycle-check graph: built in the base
    # run; a forked run with the same topology re-cuts only the pins the base run cut (a pin's other arcs, the same
    # dsts, keep their list), takes the reverse map's sets (pins only; nothing adds to them after) in a fresh dict, and
    # takes every fingerprint from the base run instead of hashing the whole graph again.
    o_prune, o_back, o_nost = T.prune_dead, T.back_map, T.no_storage

    def prune_dead(edges, dead):
        if not isinstance(edges, G) or edges._tfp is None:
            return o_prune(edges, dead)
        k = ("prune_dead", edges._tfp, fp_set(dead))
        d = _DER.get(k)
        if d is None or M.gen == 0:
            srcs = [s for s, lst in edges.items() if any((s, x) in dead for x, _ in lst)]
            cut = o_prune(edges, dead)
            if M.gen == 0 and d is None:
                _DER[k] = (srcs, cut, fp_graph(edges))
            return cut
        srcs, cut, fpa = d
        for s in srcs:
            dict.__setitem__(edges, s, [(x, w) for x, w in edges[s] if (s, x) not in dead])
        edges._tfp = None            # drops the reaches cache, as the plain cut's assignments do
        edges._tfp = fpa
        return cut
    T.prune_dead = prune_dead

    def back_map(edges):
        k = ("back_map", fp_graph(edges))
        d = _DER.get(k)
        if d is None or M.gen == 0:
            b = o_back(edges)
            if M.gen == 0 and d is None:
                snap = dict(b)
                _DER[k] = (snap, _back_fp(snap))
            return b
        snap, fpb = d
        b = collections.defaultdict(set)
        dict.update(b, snap)
        _IDFP[id(b)] = (b, len(b), "b", fpb)
        return b
    T.back_map = back_map

    def no_storage(edges, stops):
        r = o_nost(edges, stops)
        k = ("no_storage", fp_graph(edges), fp_set(stops))
        d = _DER.get(k)
        if d is None:
            if M.gen == 0:
                _DER[k] = fp_graph(r)
        else:
            _IDFP[id(r)] = (r, len(r), "g", d)
        return r
    T.no_storage = no_storage
    T.site_peers = memo_topo("site_peers", T.site_peers,
                             lambda e, st, parent, head, tail, links: (fp_graph(e), fp_set(st), parent, head, tail,
                                                                       tuple(links)))
    # skew.main's rule E, one gate at a time (skew.main's one_check): a composite like corner_audit's per-site rows,
    # keyed by the gate, the topology and every switch its check reads; its read set is what its walks noted plus the
    # arcs it reads directly (skew._NOTE: steer_self_site's J -> request arc, self_request_floor's arcs into J).  The
    # result goes out as a deep copy: the base run's entry is what every forked run reuses, so no caller may share it.
    skew._NOTE = _note
    # per-pin walk reads (6a): skew's three table readers note the pin, not the levels; a composite that read the
    # walk only through them is reused in a forked run while the walk gives those pins the same entries
    _ORIG_LEVEL[:] = [skew.level_at, skew.level_get, skew.level_item]
    skew.level_at, skew.level_get, skew.level_item = fine_level_at, fine_level_get, fine_level_item
    skew.path_to = fine_path_to(skew.path_to)

    def check_memo(graph, fn, *gate):
        edges, stops = graph
        key = ("echeck", fp_graph(edges), fp_set(stops), fp_small(skew.AND_NODES), skew.K, skew.GUARD_LO,
               skew.GUARD_HI, skew.STRICT_LAPS, skew.STEER_SELF, skew.AND_JOIN) + gate
        return copy.deepcopy(call(key, fn, *gate, name="echeck"))
    skew._CHECK_MEMO = check_memo
    skew.lap_cut_edges = lap_cut_fp(skew.lap_cut_edges)
    T.median_hop = median_hop_inc(T.median_hop)
    skew.back_reach = memo_topo("back_reach", skew.back_reach,
                                lambda pin, so, fd, bi, st: (fp_back(so), fp_set(fd), fp_graph(bi), fp_set(st), skew.K,
                                                             pin))
    T.cell_boundary = memo_topo("cell_boundary", T.cell_boundary,
                                lambda e, b, st, p: (fp_graph(e), fp_back(b), fp_set(st), p))
    T.starts_reaching = memo_topo("starts_reaching", T.starts_reaching,
                                  lambda b, p, st, limit=20000: (fp_back(b), p, fp_set(st), limit), copy=set)
    T.latch_data_pins = memo_topo("latch_data_pins", T.latch_data_pins,
                                  lambda b, i, e: (fp_back(b), fp_small(i), fp_small(e)))
    T.chain_endpoints = memo_topo("chain_endpoints", T.chain_endpoints,
                                  lambda e, b, links: (fp_graph(e), fp_back(b), tuple(links)))
    T.request_sites = memo_topo("request_sites", T.request_sites,
                                lambda e, b, c: (fp_graph(e), fp_back(b), fp_back(c)))
    T.find_chains = memo_topo("find_chains", T.find_chains, lambda e: (fp_graph(e),))
    T.link_pins = memo_topo("link_pins", T.link_pins, lambda e, b: (fp_graph(e), fp_back(b)))
    skew._side_pruned = side_pruned      # skew.main's early_edges: the base run's, re-read at the changed pins
    skew._incoming = incoming            # skew.main's binc / srcs_of / feed: the same
    T.storage_nodes = memo_topo("storage_nodes", T.storage_nodes, lambda e: (fp_graph(e),))
    T.state_nodes = memo_topo("state_nodes", T.state_nodes, lambda e: (fp_graph(e),))
    T.chain_side_arcs = memo_topo("chain_side_arcs", T.chain_side_arcs, lambda e: (fp_graph(e),))
    T.fastfall_side_arcs = memo_topo("fastfall_side_arcs", T.fastfall_side_arcs, lambda e: (fp_graph(e),))
    T.fastrise_side_arcs = memo_topo("fastrise_side_arcs", T.fastrise_side_arcs, lambda e: (fp_graph(e),))
    T.false_arcs = memo_topo("false_arcs", T.false_arcs, lambda e, sdf=None: (str(sdf if sdf is not None else T.SDF),))
    T.select_consumers = memo_topo("select_consumers", T.select_consumers, lambda j: (str(j),))
    T.muxn_decode_sites = memo_topo("muxn_decode_sites", T.muxn_decode_sites, lambda j: (str(j),))   # BD_SKEW_MUXN
    T.measure_delay_element = memo_topo("measure_delay_element", T.measure_delay_element,
                                        lambda text: (len(text), hash(text)))

    def le_rs(r, a, k):            # ctl's arcs, and (bd_link_dc) the ult arcs two hops on
        e, ctl = a[0], a[1]
        s = {ctl}
        for d, _ in e.get(ctl, ()):
            s.add(d)
            for d2, _ in e.get(d, ()):
                s.add(d2)
        return s
    T.latch_enables = memo_weight("latch_enables", T.latch_enables,    # later: A113's arc_later reading (a close)
                                  lambda e, c, later=False: (fp_graph(e), c, later), le_rs)
    # Timing's own per-instance table caches would hide a table's read from a composite: every access goes to the
    # memo (the same walk, the same arguments, the same object returned on every call)
    T.Timing.late = lambda self, s, confine=None: T.walk(self.edges, s, self.stops, True, confine)
    T.Timing.early = lambda self, s, confine=None: T.walk(self.early_edges, s, self.stops, False, confine)
    T.Timing.early_fall = lambda self, s, confine=None: T.walk(self.fall_edges, s, self.stops, False, confine)
    T.Timing.early_any = lambda self, s, confine=None: T.walk(self.edges, s, self.stops, False, confine)
    T.walk = memo_weight("twalk", T.walk,
                         lambda e, s, st, lng, confine=None: (fp_graph(e), fp_set(st), s, lng, confine),
                         lambda r, a, k: r)

    def ed_key(timing, start, targets, skip, falls=True):
        d = getattr(skip, "__defaults__", None)
        if not d or len(d) != 1 or not isinstance(d[0], (set, frozenset)):
            return None
        return (_fp_timing(timing), start, fp_small(targets), skip.__code__, fp_small(d[0]), falls)
    T.earliest_disturbance = memo_weight("earliest_disturbance", _ed(T), ed_key, None)
    _ED_KEY[0] = ed_key
    T.upstream_data_lag = memo_weight(
        "upstream_data_lag", T.upstream_data_lag,
        lambda timing, back, confine, links, srcs: (_fp_timing(timing), fp_back(back), confine, tuple(links),
                                                    fp_small(srcs)), None, prints=True)

    def guard_key(g):          # rulefast7: a guard function by what it computes -- its code, its closure's values
        code = getattr(g, "__code__", None)
        if code is None or getattr(g, "__defaults__", None) or getattr(g, "__kwdefaults__", None):
            return None
        try:
            vals = tuple(c.cell_contents for c in (g.__closure__ or ()))
            hash(vals)
        except (TypeError, ValueError):
            return None
        return (code, vals, getattr(T, "SLACK", None))

    def ck_key(timing, srcs, late_pins, early_pin, guard_of, confine=None):
        gk = guard_key(guard_of)
        if gk is None:
            return None
        return (_fp_timing(timing), fp_small(srcs), fp_small(late_pins), early_pin, gk, confine)
    # rulefast7: rule A's pairing per site (tighten.main calls check / check_bundled by their module names): a
    # composite of the walk tables it reads, as upstream_data_lag; a forked run reuses the base run's result while no
    # table it read holds a changed pin
    T.check = memo_weight("check", T.check, ck_key, None)
    T.check_bundled = memo_weight("check_bundled", T.check_bundled, ck_key, None)

    def sw_key(we, stops, binc, feed, launch, longest, term=None, floor=None, fhit=None):
        if floor is not None or fhit is not None:
            return None
        return (fp_graph(we), fp_set(stops), fp_graph(binc), fp_set(feed), fp_small(skew.AND_NODES), skew.K,
                launch, longest, term)
    skew.walk = memo_levels("skew_walk", skew.walk, sw_key)

    def wf_key(sk, we, stops, binc, feed, launch, longest, and_nodes, floor=None, req_only=None):
        return (fp_graph(we), fp_set(stops), fp_graph(binc), fp_set(feed), fp_small(and_nodes), sk.K, launch,
                longest, tuple(sorted((floor or {}).items())), tuple((req_only or {}).items()))
    ca.walk_floor = memo_levels("walk_floor", ca.walk_floor, wf_key)


_DER = {}            # derived structures of the base run's graphs (routed_graph, side-pruned graphs, incoming arcs)


def side_pruned(edges, side):
    """{src: [(dst, w) ... if (src, dst) not in side]} for every src of edges (Timing's early / fall graphs, rule A''s
    early_edges)."""
    k = ("side_pruned", fp_graph(edges), fp_set(side))
    d = _DER.get(k)
    if d is None or M.gen == 0:
        r = {s: [(x, w) for x, w in lst if (s, x) not in side] for s, lst in edges.items()}
        if M.gen == 0 and d is None:
            _DER[k] = (r, fp_graph(r))
        return r
    pr, fpr = d
    r = dict(pr)
    for s in M.changed:
        if s in edges:
            r[s] = [(x, w) for x, w in edges[s] if (s, x) not in side]
    _IDFP[id(r)] = (r, len(r), "g", fpr)
    return r


def lap_cut_fp(orig):
    """skew.lap_cut_edges, the same graph (rulefast8): a forked run's request graph (early_edges less the bd_steer select
    pins' rows) has the base run's topology -- its early_edges has the base run's (the key) and the same pins are cut --
    so it is handed the base run's fingerprint instead of fingerprinting every row again (skew.walk's memo key)."""
    def lap_cut_edges(checks, early_edges):
        r, sel = orig(checks, early_edges)
        if r is early_edges:
            return r, sel
        k = ("lap_cut", fp_graph(early_edges), frozenset(sel))
        d = _DER.get(k)
        if M.gen == 0:
            if d is None:
                _DER[k] = fp_graph(r)
        elif d is not None:
            _IDFP[id(r)] = (r, len(r), "g", d)
        return r, sel
    lap_cut_edges.__wrapped__ = orig
    return lap_cut_edges


_MH = {}             # median_hop: fp_graph(edges) -> (its rows as the base run had them, their positive weights sorted)


def median_hop_inc(orig):
    """tighten.median_hop, the same value (rulefast8): the median positive arc weight.  The base run keeps its multiset
    (sorted) and a copy of every row; a forked run on the same topology takes out the weights of the rows that differ
    from the base run's (compared element for element) and puts in theirs, and selects the same order statistic,
    len // 2 of the new multiset, by counting (bisect) -- the value sorted() would put there.  Only for int weights (the
    value is then unique whatever the order); anything else runs tighten's own function."""
    import bisect

    def median_hop(edges):
        if not isinstance(edges, dict):
            return orig(edges)
        k = fp_graph(edges)
        if M.gen == 0:
            if k not in _MH:
                d = sorted(x for lst in edges.values() for _, x in lst if x > 0)
                _MH[k] = ({p: list(v) for p, v in edges.items()}, d,
                          all(type(x) is int for x in d)) if d else None
            return orig(edges)
        e = _MH.get(k)
        if e is None or not e[2] or len(edges) != len(e[0]):
            return orig(edges)
        snap, d0, _ = e
        rem, add = [], []
        for p, v in edges.items():
            b = snap.get(p)
            if b is None:
                return orig(edges)
            if v != b:
                rem.extend(x for _, x in b if x > 0)
                add.extend(x for _, x in v if x > 0)
        if not all(type(x) is int for x in add):
            return orig(edges)
        n = len(d0) - len(rem) + len(add)
        if n <= 0:
            return orig(edges)
        rem.sort()
        add.sort()
        want = n // 2 + 1                         # the value at index n // 2: the least x with count(<= x) >= want
        lo = d0[0] if not add else min(d0[0], add[0])
        hi = d0[-1] if not add else max(d0[-1], add[-1])
        br = bisect.bisect_right
        while lo < hi:
            mid = (lo + hi) // 2
            if br(d0, mid) - br(rem, mid) + br(add, mid) >= want:
                hi = mid
            else:
                lo = mid + 1
        return lo
    median_hop.__wrapped__ = orig
    return median_hop


def incoming(edges, stops):
    """(binc, srcs_of, feed) as corner_audit / skew.main build them; a forked run copies binc with the arcs of its
    changed pins re-read, and shares srcs_of and feed (no weight in them; nothing writes to them after)."""
    k = ("incoming", fp_graph(edges), fp_set(stops))
    d = _DER.get(k)
    if d is None or M.gen == 0:
        binc, srcs_of = collections.defaultdict(list), collections.defaultdict(set)
        for s, lst in edges.items():
            for x, w in lst:
                binc[x].append((s, w))
                srcs_of[x].add(s)
        feed = {(o, ip) for o in stops for ip, _ in binc.get(o, ()) if o in srcs_of[ip]}
        if M.gen == 0 and d is None:
            _DER[k] = (binc, srcs_of, feed, fp_graph(binc))
            fp_back(srcs_of), fp_set(feed)
        return binc, srcs_of, feed
    pb, ps, pf, fpb = d
    binc = collections.defaultdict(list)
    dict.update(binc, pb)
    wmap = {}
    for s in M.changed:
        for x, w in edges.get(s, ()):
            wmap[(s, x)] = w
    for x in {x for _, x in wmap}:
        binc[x] = [(s, wmap.get((s, x), w)) for s, w in pb[x]]
    _IDFP[id(binc)] = (binc, len(binc), "g", fpb)
    return binc, ps, pf


def call(key, fn, *a, name="site"):
    """fn(*a), memoized under `key` like a composite: its read set is everything the memoized functions it calls
    read, and a base-run result is reused while none of that changed."""
    e = M.store.get(key)
    if e is not None and _valid(e):
        M.stats[name + " hit"] += 1
        _note(e[1])
        if len(e) > 4:
            _note_fine(e[4])
        return e[2]
    M.stats[name + " " + ("miss" if e is None else "stale")] += 1
    if M.gen:               # a forked run keeps no read sets (_FORK_RS)
        r = fn(*a)
        _put(key, (M.gen, None, r, None))
        return r
    acc = _push()
    facc = M.facc[-1]
    ok = False
    try:
        r = fn(*a)
        ok = True
    finally:
        _pop(acc, ok)
    rs = frozenset(acc)
    _put(key, (M.gen, rs, r, None, facc or None))
    _note(rs)
    _note_fine(facc)
    return r


_ED_KEY = [None]
_SA = {}             # id(table) -> (table, [(stop, arrival)] in table order): the stop entries of a walk table
_ED_DATA = {}        # earliest_disturbance key -> (hit, best, {node: its nearest target}, start, falls)
_ED_ANY = {}         # _fp_timing -> {state node: (its early_any table, that table's stop entries)}: the base run's


def _stop_arcs(tab, stops):
    e = _SA.get(id(tab))
    if e is not None and e[0] is tab:
        return e[1]
    sa = [(p, d) for p, d in tab.items() if p in stops]
    _SA[id(tab)] = (tab, sa)
    return sa


def _ed(T):
    """tighten.earliest_disturbance, the same computation: a Dijkstra over the state nodes whose arcs are the walk
    tables (the start's early_fall / early, every other node's early_any), every reachable non-skipped stop labelled
    with its shortest arrival, `hit` the least (label + table arrival) at a target.  Both are unique (shortest
    distances, a minimum), whatever the order of pops and pushes.  Two ways to get them:
      * full: the Dijkstra itself, reading each table's targets and stop entries (not every pin of it);
      * incremental, in a forked run whose every scaled line is at a factor <= 1 (weights only fall, so every table
        arrival falls or stays and the base run's labels are upper bounds): the base run's labels, relaxed again from
        the nodes whose table this run recomputes -- the textbook update for decreased arc weights, exact -- and `hit`
        re-taken over every node.
    CA_FAST_SELFCHECK=1 runs tighten's own function beside it and stops on any difference."""
    orig = T.earliest_disturbance
    check = os.environ.get("CA_FAST_SELFCHECK") == "1"

    def table(timing, s, start, falls):
        if s == start:
            return timing.early_fall(s) if falls else timing.early(s)
        return timing.early_any(s)

    def nearest(tab, targets):
        m = None
        for x in targets:
            v = tab.get(x)
            if v is not None and (m is None or v < m):
                m = v
        return m

    def full(timing, start, targets, skip, falls, old=None):
        best, heap, near = {start: 0}, [(0, start)], {}
        stops = timing.stops
        # Speed, not semantics (2026-12-05, npnr's rule6e).  The base run keeps every node's early_any table and its
        # stop entries (_ED_ANY).  A forked run that has to make the Dijkstra in full (a verify run: some lines
        # longer) takes them for every node other than the start whose earliest walk is not stale -- that walk read
        # no changed pin, so the run's table is the base run's own object -- with the node's nearest target from the
        # base run's call of this key when the base popped it (the same table and targets, so the same value).
        # The pops, pushes and labels are the plain loop's, in its order.
        tfp = _fp_timing(timing)
        if M.gen:
            node = _ED_ANY.get(tfp)
            sf = _stale_twalk().get(tfp, ())
            best0, near0 = (old[1], old[2]) if old is not None else ((), None)
        else:
            node, keep = None, _ED_ANY.setdefault(tfp, {})
        while heap:
            t, s = heapq.heappop(heap)
            if t > best.get(s, t):
                continue
            e = node.get(s) if node is not None and s != start and s not in sf else None
            if e is not None:
                tab, sa = e
                m = near0.get(s) if s in best0 else nearest(tab, targets)
            else:
                tab = table(timing, s, start, falls)
                m = nearest(tab, targets)
                sa = _stop_arcs(tab, stops)
                if node is None and not M.gen and s != start:
                    keep[s] = (tab, sa)
            if m is not None:
                near[s] = m
            for pin, d in sa:
                if pin == s:
                    continue
                at = t + d
                if at < best.get(pin, math.inf) and not skip(pin):
                    best[pin] = at
                    heapq.heappush(heap, (at, pin))
        return best, near

    def incremental(timing, start, targets, skip, falls, old):
        """-> (best, near, same): `same` when neither changed, so they are the base run's own dicts (not copied:
        `best` is read only for membership by its callers, `near` only here) and the base run's hit stands."""
        _, best0, near0, _, _ = old
        tw = _stale_twalk()
        kf = (fp_graph(timing.edges), fp_set(timing.stops))
        ks = (fp_graph(timing.fall_edges if falls else timing.early_edges), kf[1])
        sf, ss = tw.get(kf, ()), tw.get(ks, ())
        # The labelled nodes whose table this run recomputes: the start if ss has it, every other one if sf has it.
        # Read from the smaller side.  Their order reaches no result: the heap pops its distinct (label, node) entries
        # in one order whatever order they went in, so `best` gets the same writes in the same order, and `hit` is a
        # minimum.
        if not (sf or ss):
            changed = []
        elif len(sf) < len(best0):
            changed = [s for s in sf if s != start and s in best0]
            if start in ss:
                changed.append(start)
        else:
            changed = [s for s in best0 if s in (ss if s == start else sf)]
        best, near = best0, near0          # copied on the first write
        cb = cn = False
        new = {}
        for s in changed:
            tab = new[s] = table(timing, s, start, falls)
            m = nearest(tab, targets)
            if m is None:
                if s in near:
                    if not cn:
                        near, cn = dict(near), True
                    del near[s]
            elif near.get(s, _NO) != m:
                if not cn:
                    near, cn = dict(near), True
                near[s] = m
        heap = [(best[s], s) for s in changed]
        heapq.heapify(heap)
        stops = timing.stops
        while heap:
            t, s = heapq.heappop(heap)
            if t > best[s]:
                continue
            tab = new[s] if s in new else table(timing, s, start, falls)
            for pin, d in _stop_arcs(tab, stops):
                if pin == s:
                    continue
                at = t + d
                if at < best.get(pin, math.inf) and not skip(pin):
                    if not cb:
                        best, cb = dict(best), True
                    best[pin] = at
                    heapq.heappush(heap, (at, pin))
        return best, near, not (cb or cn)

    def ed(timing, start, targets, skip, falls=True):
        key = _ED_KEY[0](timing, start, targets, skip, falls)
        old = _ED_DATA.get(key) if key is not None else None
        same = False
        if old is not None and M.gen and M.decrease_only:
            best, near, same = incremental(timing, start, targets, skip, falls, old)
        else:
            best, near = full(timing, start, targets, skip, falls, old)
        if same:
            hit = old[0]
        else:
            hit = None
            for s, m in near.items():
                at = best[s] + m
                if hit is None or at < hit:
                    hit = at
        if key is not None and M.gen == 0:
            _ED_DATA[key] = (hit, best, near, start, falls)
        if check:
            h2, b2 = orig(timing, start, targets, skip, falls)
            if h2 != hit or b2 != best:
                raise AssertionError("ca_fast: earliest_disturbance differs at %s: %s vs %s" % (start, hit, h2))
        return hit, best
    ed.__wrapped__ = orig
    return ed


_CP = {}    # raw sdf path -> (its graph, {line base: [(position, src), ...]}, {instance: line base or None})


def changed_pins(scale, RE_LINK, pin_split, prime=False):
    """The pins whose outgoing arcs a scale changes: exactly the srcs corner_audit.worker's parse rewrites with a
    weight that differs.  Each raw graph's line pins are indexed once (prime=True: by the base run, so every fork
    inherits the index); the set is filled in the graphs' own order, as a scan of every pin would fill it."""
    hits = []
    for n, (p, (g, _, _, _)) in enumerate(install.raw.items()):
        e = _CP.get(p)
        if e is None or e[0] is not g:
            lb = {}
            by = collections.defaultdict(list)
            for k, src in enumerate(g):
                i = pin_split(src)[0]
                if i not in lb:
                    m = RE_LINK.match(i)
                    lb[i] = m.group("base") if m else None
                if lb[i] is not None:
                    by[lb[i]].append((k, src))
            e = _CP[p] = (g, dict(by), lb)
        if prime:
            continue
        _, by, lb = e
        for b, f in scale.items():
            for k, src in by.get(b, ()):
                for dst, w in g[src]:
                    i = pin_split(dst)[0]
                    if i not in lb:
                        m = RE_LINK.match(i)
                        lb[i] = m.group("base") if m else None
                    if lb[i] == b and (int(round(w * f)) != w or (f not in (0.0, 1.0) and w)):
                        hits.append((n, k, src))   # scale_line_exact: any arc of a line scaled by f != 0, 1 may move
                        break
    if not scale:
        return frozenset()
    out = set()
    for _, _, src in sorted(hits):
        out.add(src)
    return frozenset(out)


# ---------------------------------------------------------------- forked runs


_PRIMED = {}         # rule_dict: the lap-cut graphs _prime made (kept: the compiled walk keeps them by identity)


def _prime():
    """rule_dict (speed, not semantics): hand skew's compiled walk (_walkc.prime) the base run's graphs a forked run
    copies its walked graphs from -- the parse cache (install.raw: every run's edges before its false-arc cut),
    routed_graph's and side_pruned's -- so that a forked run's sync of a walked graph finds its rows (the same list
    objects) by identity instead of comparing every arc.  Each is kept as a walk on it would keep it."""
    C = getattr(sys.modules.get("skew"), "_WALKC", None)
    prime = getattr(C, "prime", None)
    if prime is None:
        return
    gs = [v[0] for v in getattr(install, "raw", {}).values()]
    sp = {}
    for k, v in _DER.items():
        if k[0] == "routed_graph":
            gs.append(v[0])
        elif k[0] == "side_pruned":
            gs.append(v[0])
            sp.setdefault(v[1], v[0])
    for k in list(_DER):
        if k[0] == "lap_cut" and k[1] in sp:     # skew.lap_cut_edges of that side-pruned graph, as a forked run makes it
            g = _PRIMED.get(k)
            if g is None:
                g = _PRIMED[k] = {p: a for p, a in sp[k[1]].items() if p not in k[2]}
            gs.append(g)
    for g in gs:
        prime(g)


class Pool:
    """run(fn, specs, jobs): fn(spec) -> JSON-able, each in a fork of this process, at most `jobs` at a time."""

    def __init__(self):
        self.dir = tempfile.mkdtemp(prefix="ca_fast_")
        self.n = 0
        self.cpu = 0.0

    def run(self, fn, specs, jobs=1):
        specs = list(specs)
        res, running, todo = [None] * len(specs), {}, list(range(len(specs)))
        sys.stdout.flush()
        sys.stderr.flush()
        _prime()
        import gc
        gc.freeze()
        while todo or running:
            while todo and len(running) < max(1, jobs):
                i = todo.pop(0)
                self.n += 1
                path = os.path.join(self.dir, "r%d.json" % self.n)
                pid = os.fork()
                if pid == 0:
                    code = 0
                    try:
                        M.gen = 1
                        M.acc, M.accn, M.facc = [], [], []      # no read sets in a forked run (_FORK_RS)
                        M.fs = {}
                        gc.disable()        # a forked run's collections find nothing (gcd 0.31: 0 objects in 261
                        #                     runs) and os._exit ends it; results never depend on when one runs
                        r = fn(specs[i])
                        with open(path + ".tmp", "w") as f:
                            json.dump(r, f)
                        os.rename(path + ".tmp", path)
                    except BaseException as e:      # noqa: BLE001 -- reported by the parent
                        import traceback
                        with open(path + ".err", "w") as f:
                            f.write(traceback.format_exc())
                        code = 1
                    finally:
                        os._exit(code)
                running[pid] = (i, path)
            pid, status, ru = os.wait3(0)
            if pid not in running:
                continue
            i, path = running.pop(pid)
            self.cpu += ru.ru_utime + ru.ru_stime
            if status != 0 or not os.path.exists(path):
                err = open(path + ".err").read() if os.path.exists(path + ".err") else "status %d" % status
                for p in running:
                    try:
                        os.kill(p, 9)
                    except OSError:
                        pass
                sys.exit("corner_audit: CA_FAST run failed:\n" + err[-3000:])
            with open(path) as f:
                res[i] = json.load(f)
            os.unlink(path)
        return res
