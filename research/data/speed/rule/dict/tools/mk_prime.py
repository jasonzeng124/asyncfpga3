# mk_prime.py TREE: rule_dict step 2 -- (a) _walkc.c pick_base() scores a kept graph by its rows that are the very
# list objects first (then by rows with the same arcs); (b) _walkc.prime(D): sync a kept graph to dict D now, with the
# feed / fsrc of the latest used one (a graph a forked run's graphs are copied from: their rows are then the kept
# lists, found by identity); (c) research/tools/ca_fast.py Pool.run primes, in the parent before it forks, the base
# run's graphs a forked run copies its walked graphs from (ca_fast's parse cache, routed_graph, side_pruned).
import sys
T = sys.argv[1]
p = T + "/cells/verify/_walkc.c"; s = open(p).read()
def rep(a, b, n=1):
    global s
    c = s.count(a)
    assert c == n, (a[:90], c)
    s = s.replace(a, b)
rep('''/* the kept graph to start dict D's rows from: of those with as many keys, the one whose rows equal D's at the most of
 * ~64 positions spread over D (the same key there, and the same list or the same arcs); ties go to the latest used */''',
'''/* the kept graph to start dict D's rows from: of those with as many keys, the one whose rows are D's own list objects
 * at the most of ~64 positions spread over D (the same key there), then the one whose rows have the same arcs there at
 * the most; ties go to the latest used (rule_dict: rows found by identity cost nothing to sync) */''')
rep('''                    if (r->key[i] == k && (r->lst[i] == v || row_same(r, i, v)))
                        score[c]++;''', '''                    if (r->key[i] == k && (r->lst[i] == v || row_same(r, i, v)))
                        score[c] += r->lst[i] == v ? 1025 : 1;''')
rep('''/* ------------------------------------------------------------------ the storage nodes and their inputs (binc) */''',
'''/* prime(D): keep dict D's rows now (rows_for, as a walk on D would), with the feed / fsrc of the latest used kept
 * graph; nothing when none is kept yet.  research/tools/ca_fast.py calls it in the parent, before it forks, on the
 * base run's graphs a forked run copies its walked graphs from, so the forked run's sync finds those rows by
 * identity (rule_dict).  What a walk reads is unchanged: every kept row is still made to equal its dict's row. */
static PyObject *w_prime(PyObject *self, PyObject *args)
{
    PyObject *D;
    if (!PyArg_ParseTuple(args, "O", &D))
        return NULL;
    if (!PyDict_Check(D))
        Py_RETURN_NONE;
    Rows *last = NULL;
    for (int i = 0; i < NROWS; i++)
        if (rows[i].d && rows[i].feed && rows[i].fsrc && (!last || rows[i].used > last->used))
            last = &rows[i];
    if (!last)
        Py_RETURN_NONE;
    PyObject *feed = last->feed, *fsrc = last->fsrc;
    Py_INCREF(feed); Py_INCREF(fsrc);
    Rows *R = rows_for(D, feed, fsrc);
    Py_DECREF(feed); Py_DECREF(fsrc);
    if (!R)
        return NULL;
    Py_RETURN_NONE;
}

/* ------------------------------------------------------------------ the storage nodes and their inputs (binc) */''')
rep('''    {"path_lv", w_path_lv, METH_VARARGS, "skew.path_to() on a level list; NotImplemented when the Python loop must run"},''',
'''    {"path_lv", w_path_lv, METH_VARARGS, "skew.path_to() on a level list; NotImplemented when the Python loop must run"},
    {"prime", w_prime, METH_VARARGS, "keep dict D's rows now (the parent, before it forks: rule_dict)"},''')
open(p, "w").write(s)
p = T + "/research/tools/ca_fast.py"; s = open(p).read()
rep('''        sys.stdout.flush()
        sys.stderr.flush()
        import gc
        gc.freeze()''', '''        sys.stdout.flush()
        sys.stderr.flush()
        _prime()
        import gc
        gc.freeze()''')
rep('''class Pool:''', '''_PRIMED = {}         # rule_dict: the lap-cut graphs _prime made (kept: the compiled walk keeps them by identity)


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


class Pool:''')
open(p, "w").write(s)
print("ok")
