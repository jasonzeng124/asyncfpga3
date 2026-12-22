# mk_dag.py FILE: rewrite _walkc.c's twalk with the acyclic longest-walk path (rule_walk). Run once on a v3 + c tree.
import sys
p = sys.argv[1]; s = open(p).read()
def rep(a, b):
    global s
    assert s.count(a) == 1, a
    s = s.replace(a, b)
rep('''static IV tord, tfr, tnx;
''', '''static IV tord, tfr, tnx;
static int32_t *tdeg;                   /* rule_walk: incoming arcs not yet relaxed, per reached pin */
static Py_ssize_t *tri;                 /* rule_walk: the pin's kept row (an index into trow), -1 when it has none */
''')
rep('''    RE(tiv, uint8_t, 1); RE(tsv, uint8_t, 1); RE(tsl, int32_t, 1); RE(tslk, uint8_t, 1);
''', '''    RE(tiv, uint8_t, 1); RE(tsv, uint8_t, 1); RE(tsl, int32_t, 1); RE(tslk, uint8_t, 1);
    RE(tdeg, int32_t, 1); RE(tri, Py_ssize_t, 1);
''')
rep('''static PyObject *w_twalk(PyObject *self, PyObject *args)
{''', '''/* rule_walk (2026-12-22): a LONGEST walk without its re-expansions.  The loop in w_twalk() expands a pin again each
 * time its arrival grows; on a longest walk through reconvergent logic that is ~8 expansions a pin (horner x8's confined
 * walks), on a shortest walk ~1.1.  The table the loop returns is fixed by two things, neither of them its order of work:
 *   - the keys' order is the order pins are FIRST reached.  A pin first reached in pass k is first expanded in pass
 *     k + 1, where it was first reached in pass k's list, and expanding a pin again reaches no new pin (every arc it has
 *     was followed at its first expansion).  So that order is breadth-first order from `start`, over the same arcs in
 *     the same order: inside `confine`, never leaving a stop pin (`start` itself is always left);
 *   - the values: the loop ends only at its fixpoint, where every pin holds the extremal over its reached inputs of
 *     input + arc.  When the reached graph is acyclic that is the extremal path length, one value, reached in any order
 *     of relaxation.
 * So: one breadth-first pass reads the row of each pin the loop would expand, once, and counts each reached pin's
 * incoming arcs; then the arrivals are made in topological order (Kahn), each arc relaxed once.  An arc back into
 * `start` (a walk from a storage output round its own feedback) is not an input of the order: the loop expands `start`
 * once at 0 and, when `start` is a stop, only records the largest arrival back at it (start's entry: max(0, those));
 * when `start` is not a stop and such an arrival is > 0, the loop would expand it again -- this returns 0.  Any other
 * cycle among the reached pins (a pin never freed) or more than 100000 reached pins: return 0, and w_twalk() runs its
 * loop from scratch, as before.  On an acyclic graph of at most 100000 pins that loop settles within 100000
 * passes and its sums stay inside VMAX, so it would not have returned None for those reasons.  Rows, `confine`'s test
 * and the stop test are read for the same pins as the loop reads them (rows: the expanded pins; tests: the reached
 * ones), so an input this code cannot represent gives None here as there.
 * -> 1 the table is in tord / tval; 0 run the loop; 2 return None; -1 error. */
static int twalk_dag(PyObject *E, PyObject *stops, int32_t sid, int longest, int conf, PyObject **pf, Py_ssize_t npf,
                     uint32_t S)
{
    tord.n = 0;
    if (iv_push(&tord, sid) < 0)
        return -1;
    tbs[sid] = S; tdeg[sid] = 0;
    int back = 0;                           /* an arc back into start */
    for (Py_ssize_t i = 0; i < tord.n; i++) {
        int32_t p = tord.a[i];
        tri[p] = -1;
        if (p != sid && tsv[p])
            continue;                       /* a stop: reached, never left */
        PyObject *seq = PyDict_GetItemWithError(E, PyList_GET_ITEM(names, p));
        if (!seq) {
            if (PyErr_Occurred())
                return -1;
            continue;
        }
        if (!PyList_CheckExact(seq) && !PyTuple_CheckExact(seq))
            return 2;
        Py_ssize_t n = PySequence_Fast_GET_SIZE(seq);
        if (!n)
            continue;
        Py_INCREF(seq);
        TRow *R;
        int rr = trow_get(p, seq, n, &R);
        Py_DECREF(seq);
        if (rr < 0)
            return -1;
        if (!R)
            return 2;
        tri[p] = R - trow;                  /* an index: a later trow_get() may move the rows */
        for (Py_ssize_t a = 0; a < R->n; a++) {
            int32_t d = R->dst[a];
            if (conf) {
                if (tis[d] != S) {
                    int in = t_inside(d, pf, npf);
                    if (in < 0)
                        return -1;
                    tis[d] = S; tiv[d] = (uint8_t)in;
                }
                if (!tiv[d])
                    continue;
            }
            if (d == sid) {
                back = 1;
                continue;
            }
            if (tbs[d] != S) {
                tbs[d] = S; tdeg[d] = 0;
                if (iv_push(&tord, d) < 0)
                    return -1;
                if (tss[d] != S) {
                    int c = PySequence_Contains(stops, PyList_GET_ITEM(names, d));
                    if (c < 0)
                        return -1;
                    tss[d] = S; tsv[d] = (uint8_t)c;
                }
            }
            tdeg[d]++;
        }
    }
    if (tord.n > 100000)
        return 0;
    tfr.n = 0;
    if (iv_push(&tfr, sid) < 0)
        return -1;
    tds[sid] = S; tval[sid] = 0;            /* tds: holds an arrival */
    int64_t sback = 0;                      /* start's entry: 0, or a larger arrival back at it */
    for (Py_ssize_t h = 0; h < tfr.n; h++) {
        int32_t u = tfr.a[h];
        if (tri[u] < 0)
            continue;
        const TRow *R = &trow[tri[u]];
        int64_t t = tval[u];
        for (Py_ssize_t a = 0; a < R->n; a++) {
            int32_t d = R->dst[a];
            if (conf && !tiv[d])
                continue;
            int64_t v = t + R->w[a];
            if (v >= VMAX || v <= -VMAX)
                return 0;
            if (d == sid) {
                if (v > sback)
                    sback = v;
                continue;
            }
            if (tds[d] != S) {
                tds[d] = S; tval[d] = v;
            } else if (longest ? v > tval[d] : v < tval[d])
                tval[d] = v;
            if (--tdeg[d] == 0 && iv_push(&tfr, d) < 0)
                return -1;
        }
    }
    if (tfr.n != tord.n)
        return 0;                           /* a cycle */
    if (back && sback > 0) {
        int c = PySequence_Contains(stops, PyList_GET_ITEM(names, sid));
        if (c < 0)
            return -1;
        if (!c)
            return 0;                       /* the loop would expand start again */
        tval[sid] = sback;
    }
    return 1;
}

static PyObject *w_twalk(PyObject *self, PyObject *args)
{''')
rep('''    uint32_t S = tw_stamp();
    tord.n = tfr.n = tnx.n = 0;''', '''    uint32_t S = tw_stamp();
    if (longest) {                          /* rule_walk: see twalk_dag() */
        int r = twalk_dag(E, stops, sid, longest, conf, pf, npf, S);
        if (r < 0)
            return NULL;
        if (r == 2)
            Py_RETURN_NONE;
        if (r == 1)
            goto table;
        S = tw_stamp();                     /* the loop, from scratch */
    }
    tord.n = tfr.n = tnx.n = 0;''')
rep('''        IV x = tfr; tfr = tnx; tnx = x;
    }
    PyObject *out = PyDict_New();''', '''        IV x = tfr; tfr = tnx; tnx = x;
    }
table:;
    PyObject *out = PyDict_New();''')
open(p, 'w').write(s)
