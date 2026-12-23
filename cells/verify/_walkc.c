/* _walkc.c: skew.walk()'s relaxation in C, step for step.
 *
 * cells/verify/skew.py walk() is the reference.  This runs the same FIFO label-correcting loop over the same arcs in
 * the same order, so every table, predecessor and seed comes out as walk()'s own -- including which of two equal
 * arrivals a pin keeps, which path_to(), divergence() and req_knob() read.  The pins become integers; the graph
 * (`walked_edges`, and `binc` for the storage nodes) is read into arrays once and kept, and a later call re-reads only
 * the rows whose list object changed (a forked run of research/tools/corner_audit.py changes a few pins' arcs).
 * A row is known by its list object: every change to an arc list after it is built assigns a new list (tighten's
 * prune_dead, corner_audit's link scaling, ca_fast's forked copies), never edits one in place -- the rule ca_fast's
 * fingerprints already rest on.  The kept list objects are held, so their identities cannot be reused.
 *
 * walk(walked_edges, stops, binc, feed, fsrc, and_nodes, launch, longest, term, floor, fhit, resume, K, cap
 *      [, req_only, slot])
 *   -> (out, pred_out), exactly walk()'s; or None when this code cannot represent the input (an arc weight or arrival
 *   that is not an int, a pin that is not a str, a container of another type) or the walk does not settle within
 *   `cap` passes: skew.py then runs its Python loop, which gives the answer or raises CombinationalCycle itself.
 * req_only ({storage node: pin}, research/tools/corner_audit.py walk_floor): on the earliest walk that node is seeded
 *   from that input pin alone (an AND node keeps its own rule).  slot (0 skew.walk, 1 walk_floor): which cache of the
 *   storage nodes and their inputs (binc) the call uses, so callers with their own binc do not evict each other's.
 */
#define PY_SSIZE_T_CLEAN
#include <Python.h>
#include <stdint.h>
#include <string.h>
#include <unistd.h>

/* Speed, not semantics (2026-12-05, npnr's rule6w): (a) a dict this code has synced is watched (Python 3.12's dict
 * watchers), and a later call on the same, unmodified dict skips the scan that would find every row and every storage
 * node's input list as it left them; (b) a dict seen for the first time starts from the kept graph whose rows match it
 * best on a sample (it was the latest one used with as many keys, often another of the walk's graphs, so most rows
 * were read again); (c) in a forked process, a graph the parent kept is taken over rather than copied, and one the
 * parent kept is let go without releasing its references (each would write a parent object's count: a copy-on-write
 * fault per page, for memory the fork's exit gives back) -- ca_fast's forks are one job each; (d) 16 graphs kept, not
 * 8.  What a walk reads is the same: every kept row still equals its dict's row when the loop runs. */
#if PY_VERSION_HEX >= 0x030C0000
#define WATCH 1
static int watcher = -1;
#endif

#define WMAX ((int64_t)1 << 40)          /* |weight| and |arrival| bound: sums stay far inside int64 */

/* ------------------------------------------------------------------ the pins: name <-> id, one table per process */
static PyObject *ids;                   /* {name: int} */
static PyObject *names;                 /* [name] */
static Py_ssize_t nn, ncap;

/* per-pin state */
static int64_t *val, *dval, *sval;
static uint32_t *ts, *ds, *sd;          /* stamps: in this level's table / expanded at dval / seeded at this level */
static int32_t *plv, *pnd, *splv, *spnd;
static uint8_t *tflag;
static uint32_t *rqs; static int32_t *rqv;    /* req_only: rqs[o] == RQ when o has one, rqv[o] its pin */
static uint32_t RQ;
static int sb_grow(Py_ssize_t from, Py_ssize_t to);
static uint32_t T;                      /* the current level's stamp */
#define NPT 16
static PyObject **ptc[NPT];             /* ptc[l][p]: the tuple (l, name of p), made once (tuples are immutable) */

static int grow_nodes(Py_ssize_t need)
{
    if (need <= ncap)
        return 0;
    Py_ssize_t c = ncap ? ncap : 1024;
    while (c < need)
        c *= 2;
#define RE(p, t) do { void *q = PyMem_Realloc(p, (size_t)c * sizeof(t)); if (!q) { PyErr_NoMemory(); return -1; } \
                      p = q; memset((char *)p + ncap * sizeof(t), 0, (size_t)(c - ncap) * sizeof(t)); } while (0)
    RE(val, int64_t); RE(dval, int64_t); RE(sval, int64_t);
    RE(ts, uint32_t); RE(ds, uint32_t); RE(sd, uint32_t);
    RE(plv, int32_t); RE(pnd, int32_t); RE(splv, int32_t); RE(spnd, int32_t);
    RE(tflag, uint8_t); RE(rqs, uint32_t); RE(rqv, int32_t);
    if (sb_grow(ncap, c) < 0)
        return -1;
    for (int l = 0; l < NPT; l++)
        if (ptc[l])
            RE(ptc[l], PyObject *);
#undef RE
    ncap = c;
    return 0;
}

/* id of `name` (a str), adding it; -1 with an exception set on error, -2 when name is not a str */
static int32_t node_id(PyObject *name)
{
    if (!PyUnicode_CheckExact(name))
        return -2;
    PyObject *v = PyDict_GetItemWithError(ids, name);
    if (v)
        return (int32_t)PyLong_AsLong(v);
    if (PyErr_Occurred())
        return -1;
    if (grow_nodes(nn + 1) < 0)
        return -1;
    PyObject *iv = PyLong_FromSsize_t(nn);
    if (!iv)
        return -1;
    int r = PyDict_SetItem(ids, name, iv);
    Py_DECREF(iv);
    if (r < 0 || PyList_Append(names, name) < 0)
        return -1;
    return (int32_t)(nn++);
}

/* ------------------------------------------------------------------ growable int arrays */
typedef struct { int32_t *a; Py_ssize_t n, cap; } IV;

static int iv_push(IV *v, int32_t x)
{
    if (v->n == v->cap) {
        Py_ssize_t c = v->cap ? v->cap * 2 : 1024;
        int32_t *q = PyMem_Realloc(v->a, (size_t)c * sizeof(int32_t));
        if (!q) { PyErr_NoMemory(); return -1; }
        v->a = q; v->cap = c;
    }
    v->a[v->n++] = x;
    return 0;
}

static IV order, frontier, nxt, seeds;

/* ------------------------------------------------------------------ arcs of a row */
typedef struct {
    int32_t *dst; int64_t *w; uint8_t *fb;
    Py_ssize_t n, cap;
} Arcs;

static int arcs_reserve(Arcs *A, Py_ssize_t more)
{
    if (A->n + more <= A->cap)
        return 0;
    Py_ssize_t c = A->cap ? A->cap : 4096;
    while (c < A->n + more)
        c *= 2;
    void *a = PyMem_Realloc(A->dst, (size_t)c * sizeof(int32_t)); if (!a) goto nomem; A->dst = a;
    a = PyMem_Realloc(A->w, (size_t)c * sizeof(int64_t)); if (!a) goto nomem; A->w = a;
    a = PyMem_Realloc(A->fb, (size_t)c * sizeof(uint8_t)); if (!a) goto nomem; A->fb = a;
    A->cap = c;
    return 0;
nomem:
    PyErr_NoMemory();
    return -1;
}

/* Append row `seq` ([(name, w), ...]) of pin `srcname`; *off, *cnt get its place.  fb = (srcname, name) in feed
 * (tested only when srcname is in fsrc, the pins with a feedback arc out).  0 ok, 1 not representable, -1 error. */
static int read_row(Arcs *A, PyObject *srcname, PyObject *seq, PyObject *feed, PyObject *fsrc,
                    int32_t *off, int32_t *cnt)
{
    if (!PyList_CheckExact(seq) && !PyTuple_CheckExact(seq))
        return 1;
    int fbrow = PySequence_Contains(fsrc, srcname);
    if (fbrow < 0)
        return -1;
    Py_ssize_t n = PySequence_Fast_GET_SIZE(seq);
    if (arcs_reserve(A, n) < 0)
        return -1;
    *off = (int32_t)A->n;
    *cnt = (int32_t)n;
    for (Py_ssize_t i = 0; i < n; i++) {
        PyObject *it = PySequence_Fast_GET_ITEM(seq, i);     /* re-read: node_id() may not run Python code, but be safe */
        if (!PyTuple_CheckExact(it) || PyTuple_GET_SIZE(it) != 2)
            return 1;
        PyObject *d = PyTuple_GET_ITEM(it, 0), *w = PyTuple_GET_ITEM(it, 1);
        if (!PyLong_CheckExact(w))
            return 1;
        int ovf = 0;
        long long wv = PyLong_AsLongLongAndOverflow(w, &ovf);
        if (ovf || wv >= WMAX || wv <= -WMAX)
            return 1;
        if (wv == -1 && PyErr_Occurred())
            return -1;
        int32_t did = node_id(d);
        if (did == -2)
            return 1;
        if (did < 0)
            return -1;
        uint8_t fb = 0;
        if (fbrow) {
            PyObject *t = PyTuple_Pack(2, srcname, d);
            if (!t)
                return -1;
            int c = PySequence_Contains(feed, t);
            Py_DECREF(t);
            if (c < 0)
                return -1;
            fb = (uint8_t)c;
        }
        A->dst[A->n] = did; A->w[A->n] = wv; A->fb[A->n] = fb; A->n++;
    }
    return 0;
}

/* ------------------------------------------------------------------ the walked graph: one Rows per dict seen */
typedef struct {
    PyObject *d, *feed, *fsrc;          /* strong refs; d NULL = free slot */
    Py_ssize_t nk;
    PyObject **key, **lst;              /* strong refs, the dict's items in its order */
    int32_t *kid;                       /* each key's pin id */
    Py_ssize_t ocap;                    /* off/cnt are per pin id; ids >= ocap have no row */
    int32_t *off, *cnt;
    Arcs A;
    Py_ssize_t built;                   /* arcs after the last full read: re-read rows pile up past it */
    int bad;
    uint64_t used;
    long pid;                           /* the process that made these arrays */
    int leak;                           /* taken over from the parent process: replaced references are not released */
    int watched, dirty;                 /* d is watched; d changed since the last sync */
} Rows;

#define NROWS 16
static Rows rows[NROWS];
static uint64_t tick;

static void rows_free(Rows *R)
{
    if (!R->leak && R->pid == (long)getpid()) {
        for (Py_ssize_t i = 0; i < R->nk; i++) { Py_XDECREF(R->key[i]); Py_XDECREF(R->lst[i]); }
        Py_XDECREF(R->d); Py_XDECREF(R->feed); Py_XDECREF(R->fsrc);
    }
    PyMem_Free(R->key); PyMem_Free(R->lst); PyMem_Free(R->kid);
    PyMem_Free(R->off); PyMem_Free(R->cnt);
    PyMem_Free(R->A.dst); PyMem_Free(R->A.w); PyMem_Free(R->A.fb);
    memset(R, 0, sizeof *R);
}

static int rows_ocap(Rows *R, Py_ssize_t need)
{
    if (need <= R->ocap)
        return 0;
    Py_ssize_t c = R->ocap ? R->ocap : 1024;
    while (c < need)
        c *= 2;
    int32_t *a = PyMem_Realloc(R->off, (size_t)c * sizeof(int32_t));
    if (!a) { PyErr_NoMemory(); return -1; }
    R->off = a;
    a = PyMem_Realloc(R->cnt, (size_t)c * sizeof(int32_t));
    if (!a) { PyErr_NoMemory(); return -1; }
    R->cnt = a;
    memset(R->off + R->ocap, 0, (size_t)(c - R->ocap) * sizeof(int32_t));
    memset(R->cnt + R->ocap, 0, (size_t)(c - R->ocap) * sizeof(int32_t));
    R->ocap = c;
    return 0;
}

static int rows_row(Rows *R, Py_ssize_t i, PyObject *k, PyObject *v)
{
    int32_t id = node_id(k);
    if (id == -2) { R->bad = 1; return 0; }
    if (id < 0 || rows_ocap(R, (Py_ssize_t)id + 1) < 0)
        return -1;
    R->kid[i] = id;
    int r = read_row(&R->A, k, v, R->feed, R->fsrc, &R->off[id], &R->cnt[id]);
    if (r < 0)
        return -1;
    if (r) { R->bad = 1; R->cnt[id] = 0; }
    return 0;
}

/* read every row of D afresh */
static int rows_build(Rows *R, PyObject *D)
{
    if (!R->leak)
        for (Py_ssize_t i = 0; i < R->nk; i++) { Py_CLEAR(R->key[i]); Py_CLEAR(R->lst[i]); }
    Py_ssize_t nk = PyDict_GET_SIZE(D);
    PyMem_Free(R->key); PyMem_Free(R->lst); PyMem_Free(R->kid);
    R->key = PyMem_Calloc((size_t)nk + 1, sizeof(PyObject *));
    R->lst = PyMem_Calloc((size_t)nk + 1, sizeof(PyObject *));
    R->kid = PyMem_Calloc((size_t)nk + 1, sizeof(int32_t));
    R->nk = 0;
    if (!R->key || !R->lst || !R->kid) { PyErr_NoMemory(); return -1; }
    if (R->ocap) { memset(R->cnt, 0, (size_t)R->ocap * sizeof(int32_t)); }
    R->A.n = 0;
    R->bad = 0;
    Py_ssize_t pos = 0, i = 0;
    PyObject *k, *v;
    while (PyDict_Next(D, &pos, &k, &v)) {
        if (i >= nk) { R->bad = 1; break; }          /* changed under us: cannot happen without Python code */
        Py_INCREF(k); Py_INCREF(v);
        R->key[i] = k; R->lst[i] = v;
        R->nk = i + 1;
        if (rows_row(R, i, k, v) < 0)
            return -1;
        i++;
    }
    R->built = R->A.n;
    return 0;
}

/* `d` (an arc's pin as a row holds it) is the pin `nm` (names' entry for the kept arc): the same object, or an exact
 * str with the same text -- what str's == compares: the length, the storage kind (always the narrowest that fits)
 * and the code points.  node_id() keys pins by text (`ids` is a dict), so re-reading the arc would give d nm's id,
 * and (src, d) in feed exactly when (src, nm) is (rule_dict: a forked run's graphs hold other str objects for many
 * pins than the ones names[] kept -- 13-29 k of a horner x8 graph's 62 k rows a scan, read again from scratch only
 * for that). */
static inline int same_pin(PyObject *d, PyObject *nm)
{
    if (d == nm)
        return 1;
    if (!PyUnicode_CheckExact(d))
        return 0;
    Py_ssize_t n = PyUnicode_GET_LENGTH(d);
    if (n != PyUnicode_GET_LENGTH(nm) || PyUnicode_KIND(d) != PyUnicode_KIND(nm))
        return 0;
    return memcmp(PyUnicode_DATA(d), PyUnicode_DATA(nm), (size_t)n * PyUnicode_KIND(d)) == 0;
}

/* row i's arcs as kept == the arcs of list v (same pins, same weights, in order)? */
static int row_same(Rows *R, Py_ssize_t i, PyObject *v)
{
    if (!PyList_CheckExact(v) && !PyTuple_CheckExact(v))
        return 0;
    int32_t id = R->kid[i];
    Py_ssize_t n = PySequence_Fast_GET_SIZE(v);
    if (id >= R->ocap || R->cnt[id] != n)
        return 0;
    int32_t a = R->off[id];
    for (Py_ssize_t j = 0; j < n; j++, a++) {
        PyObject *it = PySequence_Fast_GET_ITEM(v, j);
        if (!PyTuple_CheckExact(it) || PyTuple_GET_SIZE(it) != 2)
            return 0;
        PyObject *d = PyTuple_GET_ITEM(it, 0), *w = PyTuple_GET_ITEM(it, 1);
        if (!same_pin(d, PyList_GET_ITEM(names, R->A.dst[a])) || !PyLong_CheckExact(w))
            return 0;
        int ovf = 0;
        long long wv = PyLong_AsLongLongAndOverflow(w, &ovf);
        if (ovf || wv != R->A.w[a])
            return 0;
    }
    return 1;
}

/* make R match D: rows whose list object changed are re-read (kept as they are when the new list holds the same
 * arcs); another key set is a full re-read */
static int rows_sync_scan(Rows *R, PyObject *D, PyObject *feed, PyObject *fsrc);

static int rows_sync(Rows *R, PyObject *D, PyObject *feed, PyObject *fsrc)
{
#ifdef WATCH
    if (!R->bad && R->d == D && R->feed == feed && R->fsrc == fsrc && R->watched && !R->dirty)
        return 0;                                       /* D as the last sync left it (its watcher saw no change) */
#endif
    if (rows_sync_scan(R, D, feed, fsrc) < 0)
        return -1;
#ifdef WATCH
    R->dirty = 0;
    if (!R->watched && watcher >= 0 && R->d == D) {
        if (PyDict_Watch(watcher, D) == 0)
            R->watched = 1;
        else
            PyErr_Clear();
    }
#endif
    return 0;
}

static int rows_sync_scan(Rows *R, PyObject *D, PyObject *feed, PyObject *fsrc)
{
    int full = R->bad;
    if (R->feed != feed) {
        int eq = R->feed ? PyObject_RichCompareBool(R->feed, feed, Py_EQ) : 0;
        if (eq < 0)
            return -1;
        if (!eq)
            full = 1;
        Py_INCREF(feed);
        if (R->leak) R->feed = feed; else Py_XSETREF(R->feed, feed);
    }
    if (R->fsrc != fsrc) {
        int eq = R->fsrc ? PyObject_RichCompareBool(R->fsrc, fsrc, Py_EQ) : 0;
        if (eq < 0)
            return -1;
        if (!eq)
            full = 1;
        Py_INCREF(fsrc);
        if (R->leak) R->fsrc = fsrc; else Py_XSETREF(R->fsrc, fsrc);
    }
    if (R->d != D) {
        Py_INCREF(D);
        if (R->leak) R->d = D; else Py_XSETREF(R->d, D);
        R->watched = 0;
    }
    if (!full && PyDict_GET_SIZE(D) != R->nk)
        full = 1;
    if (!full) {
        Py_ssize_t pos = 0, i = 0;
        PyObject *k, *v;
        while (PyDict_Next(D, &pos, &k, &v)) {
            if (i >= R->nk || k != R->key[i]) { full = 1; break; }
            if (v != R->lst[i]) {
                int same = row_same(R, i, v);
                Py_INCREF(v);
                if (R->leak) R->lst[i] = v; else Py_SETREF(R->lst[i], v);
                if (!same) {
                    if (rows_row(R, i, k, v) < 0)
                        return -1;
                    if (R->bad) { full = 1; break; }
                }
            }
            i++;
        }
        if (!full && R->A.n > 4 * R->built + 65536)
            full = 1;                                   /* re-read rows have piled up: compact */
    }
    if (full)
        return rows_build(R, D);
    return 0;
}

static int rows_clone(Rows *dst, Rows *src)
{
    rows_free(dst);
    Py_ssize_t nk = src->nk;
    dst->key = PyMem_Calloc((size_t)nk + 1, sizeof(PyObject *));
    dst->lst = PyMem_Calloc((size_t)nk + 1, sizeof(PyObject *));
    dst->kid = PyMem_Calloc((size_t)nk + 1, sizeof(int32_t));
    dst->off = PyMem_Calloc((size_t)src->ocap + 1, sizeof(int32_t));
    dst->cnt = PyMem_Calloc((size_t)src->ocap + 1, sizeof(int32_t));
    if (!dst->key || !dst->lst || !dst->kid || !dst->off || !dst->cnt) { PyErr_NoMemory(); return -1; }
    for (Py_ssize_t i = 0; i < nk; i++) {
        dst->key[i] = src->key[i]; Py_INCREF(dst->key[i]);
        dst->lst[i] = src->lst[i]; Py_INCREF(dst->lst[i]);
    }
    memcpy(dst->kid, src->kid, (size_t)nk * sizeof(int32_t));
    memcpy(dst->off, src->off, (size_t)src->ocap * sizeof(int32_t));
    memcpy(dst->cnt, src->cnt, (size_t)src->ocap * sizeof(int32_t));
    dst->nk = nk;
    dst->ocap = src->ocap;
    if (arcs_reserve(&dst->A, src->A.n) < 0)
        return -1;
    memcpy(dst->A.dst, src->A.dst, (size_t)src->A.n * sizeof(int32_t));
    memcpy(dst->A.w, src->A.w, (size_t)src->A.n * sizeof(int64_t));
    memcpy(dst->A.fb, src->A.fb, (size_t)src->A.n * sizeof(uint8_t));
    dst->A.n = src->A.n;
    dst->built = src->built;
    dst->bad = src->bad;
    dst->feed = src->feed; Py_XINCREF(dst->feed);
    dst->fsrc = src->fsrc; Py_XINCREF(dst->fsrc);
    return 0;
}

/* the kept graph to start dict D's rows from: of those with as many keys, the one whose rows are D's own list objects
 * at the most of ~64 positions spread over D (the same key there), then the one whose rows have the same arcs there at
 * the most; ties go to the latest used (rule_dict: rows found by identity cost nothing to sync) */
static Rows *pick_base(PyObject *D)
{
    Py_ssize_t n = PyDict_GET_SIZE(D);
    Rows *cand[NROWS];
    long score[NROWS];
    int nc = 0;
    for (int i = 0; i < NROWS; i++)
        if (rows[i].d && !rows[i].bad && rows[i].nk == n) {
            cand[nc] = &rows[i];
            score[nc++] = 0;
        }
    if (nc == 0)
        return NULL;
    if (nc > 1) {
        Py_ssize_t stride = n / 64 + 1, pos = 0, i = 0;
        PyObject *k, *v;
        while (PyDict_Next(D, &pos, &k, &v) && i < n) {
            if (i % stride == 0)
                for (int c = 0; c < nc; c++) {
                    Rows *r = cand[c];
                    if (r->key[i] == k && (r->lst[i] == v || row_same(r, i, v)))
                        score[c] += r->lst[i] == v ? 1025 : 1;
                }
            i++;
        }
    }
    int b = 0;
    for (int c = 1; c < nc; c++)
        if (score[c] > score[b] || (score[c] == score[b] && cand[c]->used > cand[b]->used))
            b = c;
    return cand[b];
}

/* the Rows for dict D: the one made from D itself, else one started from the best-matching kept graph (pick_base) --
 * taken over when the parent process kept it, else copied into the least recently used slot -- else a fresh one */
static Rows *rows_for(PyObject *D, PyObject *feed, PyObject *fsrc)
{
    Rows *R = NULL;
    long me = (long)getpid();
    for (int i = 0; i < NROWS; i++)
        if (rows[i].d == D) { R = &rows[i]; break; }
    if (!R) {
        Rows *base = pick_base(D);
        if (base && base->pid != me) {
            R = base;                                    /* the parent's: rows_sync re-reads only what differs */
            R->leak = 1;
        }
        else {
            Rows *victim = NULL;
            for (int i = 0; i < NROWS; i++) {
                Rows *r = &rows[i];
                if (r == base)
                    continue;
                if (!r->d) { victim = r; break; }
                if (!victim || r->used < victim->used)
                    victim = r;
            }
            R = victim;
            if (base) {
                if (rows_clone(R, base) < 0)             /* rows_free(R) first: the parent's are let go */
                    return NULL;
            }
            else {
                rows_free(R);
                R->bad = 1;                              /* forces the full read */
            }
            R->leak = 0;
        }
        R->pid = me;
        R->dirty = 1;
        R->watched = 0;
    }
    R->used = ++tick;
    if (rows_sync(R, D, feed, fsrc) < 0)
        return NULL;
    return R;
}

/* prime(D): keep dict D's rows now (rows_for, as a walk on D would), with the feed / fsrc of the latest used kept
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

/* ------------------------------------------------------------------ the storage nodes and their inputs (binc) */
typedef struct {
    PyObject *f_c_stops, *f_c_and;          /* stops (identity), a frozenset copy of and_nodes */
    Py_ssize_t f_c_nstops;
    IV f_stop_ids;                        /* stops in their iteration order (skew.py: pos) */
    IV f_and_ids;
    uint8_t *f_isstop, *f_isand;            /* per pin */
    PyObject *f_b_binc, *f_b_feed, *f_b_fsrc;
    PyObject **f_b_lst;                   /* binc.get(stop) per stop index (strong, NULL = absent) */
    int32_t *f_b_off, *f_b_cnt;
    Arcs f_BA;
    int f_b_bad, f_b_valid;
    Py_ssize_t f_b_built;
    int f_b_watched, f_b_dirty;           /* binc is watched; binc changed since the last sync (rule6w) */
    uint64_t used;                        /* the call that last took this slot (rule_dict) */
} SB;
/* rule_dict: slots s and s + NSB0 serve the callers' slot s (0 skew.walk, 1 walk_floor) -- two bincs each */
#define NSB0 2
#define NSB (2 * NSB0)
static SB sbs[NSB];
static SB *sb = &sbs[0];                /* the call's slot */
static uint64_t sbtick;
#define c_stops (sb->f_c_stops)
#define c_and (sb->f_c_and)
#define c_nstops (sb->f_c_nstops)
#define stop_ids (sb->f_stop_ids)
#define and_ids (sb->f_and_ids)
#define isstop (sb->f_isstop)
#define isand (sb->f_isand)
#define b_binc (sb->f_b_binc)
#define b_feed (sb->f_b_feed)
#define b_fsrc (sb->f_b_fsrc)
#define b_lst (sb->f_b_lst)
#define b_off (sb->f_b_off)
#define b_cnt (sb->f_b_cnt)
#define BA (sb->f_BA)
#define b_bad (sb->f_b_bad)
#define b_valid (sb->f_b_valid)
#define b_built (sb->f_b_built)

static int sb_grow(Py_ssize_t from, Py_ssize_t to)
{
    for (int i = 0; i < NSB; i++) {
        uint8_t *a = PyMem_Realloc(sbs[i].f_isstop, (size_t)to), *b = a ? PyMem_Realloc(sbs[i].f_isand, (size_t)to) : NULL;
        if (a)
            sbs[i].f_isstop = a;
        if (!a || !b) { PyErr_NoMemory(); return -1; }
        sbs[i].f_isand = b;
        memset(a + from, 0, (size_t)(to - from));
        memset(b + from, 0, (size_t)(to - from));
    }
    return 0;
}

static int stops_sync(PyObject *stops, PyObject *andn, int *changed)
{
    *changed = 0;
    if (stops != c_stops || PyObject_Size(stops) != c_nstops) {
        Py_ssize_t ns = PyObject_Size(stops);
        if (ns < 0)
            return -1;
        for (Py_ssize_t i = 0; i < stop_ids.n; i++)
            isstop[stop_ids.a[i]] = 0;
        stop_ids.n = 0;
        PyObject *it = PyObject_GetIter(stops), *o;
        if (!it)
            return -1;
        while ((o = PyIter_Next(it))) {
            int32_t id = node_id(o);
            Py_DECREF(o);
            if (id == -2) { Py_DECREF(it); Py_CLEAR(c_stops); return 1; }
            if (id < 0 || iv_push(&stop_ids, id) < 0) { Py_DECREF(it); return -1; }
            isstop[id] = 1;
        }
        Py_DECREF(it);
        if (PyErr_Occurred())
            return -1;
        Py_INCREF(stops); Py_XSETREF(c_stops, stops);
        c_nstops = ns;
        *changed = 1;
    }
    int eq = c_and ? PyObject_RichCompareBool(c_and, andn, Py_EQ) : 0;
    if (eq < 0)
        return -1;
    if (!eq) {
        for (Py_ssize_t i = 0; i < and_ids.n; i++)
            isand[and_ids.a[i]] = 0;
        and_ids.n = 0;
        PyObject *fz = PyFrozenSet_New(andn);
        if (!fz)
            return -1;
        Py_XSETREF(c_and, fz);
        PyObject *it = PyObject_GetIter(fz), *o;
        if (!it)
            return -1;
        while ((o = PyIter_Next(it))) {
            int32_t id = node_id(o);
            Py_DECREF(o);
            if (id == -2) { Py_DECREF(it); Py_CLEAR(c_and); return 1; }
            if (id < 0 || iv_push(&and_ids, id) < 0) { Py_DECREF(it); return -1; }
            isand[id] = 1;
        }
        Py_DECREF(it);
        if (PyErr_Occurred())
            return -1;
    }
    return 0;
}

static int binc_sync(PyObject *binc, PyObject *feed, PyObject *fsrc, int stops_changed)
{
    int full = stops_changed || b_bad || !b_valid || BA.n > 4 * b_built + 65536;
    if (b_feed != feed) {
        int eq = b_feed ? PyObject_RichCompareBool(b_feed, feed, Py_EQ) : 0;
        if (eq < 0)
            return -1;
        if (!eq)
            full = 1;
        Py_INCREF(feed); Py_XSETREF(b_feed, feed);
    }
    if (b_fsrc != fsrc) {
        int eq = b_fsrc ? PyObject_RichCompareBool(b_fsrc, fsrc, Py_EQ) : 0;
        if (eq < 0)
            return -1;
        if (!eq)
            full = 1;
        Py_INCREF(fsrc); Py_XSETREF(b_fsrc, fsrc);
    }
    if (b_binc != binc) {
        Py_INCREF(binc); Py_XSETREF(b_binc, binc);
        sb->f_b_watched = 0;
    }
#ifdef WATCH
    if (!full && sb->f_b_watched && !sb->f_b_dirty)
        return 0;                                       /* binc as the last sync left it (its watcher saw no change) */
#endif
    Py_ssize_t ns = stop_ids.n;
    if (full) {
        for (Py_ssize_t i = 0; b_lst && i < b_valid; i++)
            Py_CLEAR(b_lst[i]);
        PyMem_Free(b_lst); PyMem_Free(b_off); PyMem_Free(b_cnt);
        b_lst = PyMem_Calloc((size_t)ns + 1, sizeof(PyObject *));
        b_off = PyMem_Calloc((size_t)ns + 1, sizeof(int32_t));
        b_cnt = PyMem_Calloc((size_t)ns + 1, sizeof(int32_t));
        b_valid = 0;
        if (!b_lst || !b_off || !b_cnt) { PyErr_NoMemory(); return -1; }
        BA.n = 0;
        b_bad = 0;
    }
    for (Py_ssize_t i = 0; i < ns; i++) {
        PyObject *name = PyList_GET_ITEM(names, stop_ids.a[i]);
        PyObject *L = PyDict_GetItemWithError(binc, name);
        if (!L && PyErr_Occurred())
            return -1;
        if (!full && L == b_lst[i])
            continue;
        Py_XINCREF(L); Py_XSETREF(b_lst[i], L);
        b_cnt[i] = 0;
        if (L) {
            int r = read_row(&BA, name, L, feed, fsrc, &b_off[i], &b_cnt[i]);
            if (r < 0)
                return -1;
            if (r) { b_bad = 1; b_cnt[i] = 0; }
        }
    }
    b_valid = (int)ns;
    if (full)
        b_built = BA.n;
#ifdef WATCH
    sb->f_b_dirty = 0;
    if (!sb->f_b_watched && watcher >= 0) {
        if (PyDict_Check(binc) && PyDict_Watch(watcher, binc) == 0)
            sb->f_b_watched = 1;
        else
            PyErr_Clear();
    }
#endif
    return 0;
}

/* ------------------------------------------------------------------ `term`: which pins start with it */
static PyObject *c_term;
static Py_ssize_t c_tn;

static int term_flags(PyObject *term)
{
    Py_ssize_t from = 0;
    if (c_term) {
        int eq = PyObject_RichCompareBool(c_term, term, Py_EQ);
        if (eq < 0)
            return -1;
        if (eq)
            from = c_tn;
    }
    for (Py_ssize_t i = from; i < nn; i++) {
        Py_ssize_t m = PyUnicode_Tailmatch(PyList_GET_ITEM(names, i), term, 0, PY_SSIZE_T_MAX, -1);
        if (m < 0)
            return -1;
        tflag[i] = (uint8_t)m;
    }
    Py_INCREF(term);
    Py_XSETREF(c_term, term);
    c_tn = nn;
    return 0;
}

/* ------------------------------------------------------------------ the walk */
static PyObject *mk_pred(int32_t id)
{
    if (pnd[id] == -2)
        Py_RETURN_NONE;
    int32_t lv = plv[id], pp = pnd[id];
    if (lv >= 0 && lv < NPT) {
        if (!ptc[lv]) {
            ptc[lv] = PyMem_Calloc((size_t)ncap, sizeof(PyObject *));
            if (!ptc[lv]) { PyErr_NoMemory(); return NULL; }
        }
        PyObject *t = ptc[lv][pp];
        if (!t) {
            t = Py_BuildValue("(iO)", lv, PyList_GET_ITEM(names, pp));
            if (!t)
                return NULL;
            ptc[lv][pp] = t;
        }
        Py_INCREF(t);
        return t;
    }
    PyObject *l = PyLong_FromLong(plv[id]);
    if (!l)
        return NULL;
    PyObject *p = PyTuple_New(2);
    if (!p) { Py_DECREF(l); return NULL; }
    PyObject *nm = PyList_GET_ITEM(names, pnd[id]);
    Py_INCREF(nm);
    PyTuple_SET_ITEM(p, 0, l);
    PyTuple_SET_ITEM(p, 1, nm);
    return p;
}

static uint32_t next_stamp(void)
{
    if (T >= 0xFFFFFFF0u) {
        memset(ts, 0, (size_t)ncap * sizeof(uint32_t));
        memset(ds, 0, (size_t)ncap * sizeof(uint32_t));
        memset(sd, 0, (size_t)ncap * sizeof(uint32_t));
        T = 0;
    }
    return ++T;
}

static PyObject *w_walk(PyObject *self, PyObject *args)
{
    PyObject *E, *stops, *binc, *feed, *fsrc, *andn, *launch, *term, *floor, *fhit, *resume, *reqo = Py_None;
    int longest, K, slot = 0;
    Py_ssize_t capn;
    if (!PyArg_ParseTuple(args, "OOOOOOOpOOOOin|Oi", &E, &stops, &binc, &feed, &fsrc, &andn, &launch, &longest, &term,
                          &floor, &fhit, &resume, &K, &capn, &reqo, &slot))
        return NULL;
    if (slot < 0 || slot >= NSB0) {
        PyErr_SetString(PyExc_ValueError, "_walkc.walk: slot out of range");
        return NULL;
    }
    {
        SB *a = &sbs[slot], *b = &sbs[slot + NSB0];
        sb = a->f_b_binc == binc ? a : b->f_b_binc == binc ? b : a->used <= b->used ? a : b;
        sb->used = ++sbtick;
    }
    int use_req = !longest && reqo != Py_None && PyObject_IsTrue(reqo);
    if (use_req < 0)
        return NULL;
    if (use_req && !PyDict_Check(reqo))
        Py_RETURN_NONE;
    if (!PyDict_Check(E) || !PyDict_Check(binc))
        Py_RETURN_NONE;
    int use_floor = floor != Py_None && PyObject_IsTrue(floor);
    if (use_floor < 0)
        return NULL;
    if (use_floor) {
        if (!PyDict_Check(floor) || !PyDict_Check(fhit))
            Py_RETURN_NONE;
        Py_ssize_t pos = 0;
        PyObject *k, *v;
        while (PyDict_Next(floor, &pos, &k, &v)) {
            if (!PyTuple_CheckExact(v) || PyTuple_GET_SIZE(v) < 2 || !PyLong_CheckExact(PyTuple_GET_ITEM(v, 0)))
                Py_RETURN_NONE;
            int ovf = 0;
            long long t = PyLong_AsLongLongAndOverflow(PyTuple_GET_ITEM(v, 0), &ovf);
            if (ovf || t >= WMAX || t <= -WMAX)
                Py_RETURN_NONE;
        }
    }
    int use_term = term != Py_None && PyObject_IsTrue(term);
    if (use_term < 0)
        return NULL;
    if (use_term && !PyUnicode_CheckExact(term))
        Py_RETURN_NONE;

    int changed, r = stops_sync(stops, andn, &changed);
    if (r < 0)
        return NULL;
    if (r)
        Py_RETURN_NONE;
    Rows *R = rows_for(E, feed, fsrc);
    if (!R)
        return NULL;
    if (R->bad)
        Py_RETURN_NONE;
    if (binc_sync(binc, feed, fsrc, changed) < 0)
        return NULL;
    if (b_bad)
        Py_RETURN_NONE;
    int32_t L = node_id(launch);
    if (L == -2)
        Py_RETURN_NONE;
    if (L < 0)
        return NULL;
    if (use_req) {
        RQ++;
        if (!RQ) {                                       /* the stamp wrapped: clear it */
            memset(rqs, 0, (size_t)ncap * sizeof(uint32_t));
            RQ = 1;
        }
        Py_ssize_t pos = 0;
        PyObject *k, *v;
        while (PyDict_Next(reqo, &pos, &k, &v)) {
            int32_t ko = node_id(k), vo = ko < 0 ? ko : node_id(v);
            if (ko == -2 || vo == -2)
                Py_RETURN_NONE;
            if (ko < 0 || vo < 0)
                return NULL;
            rqs[ko] = RQ;
            rqv[ko] = vo;
        }
    }
    if (use_term && term_flags(term) < 0)
        return NULL;

    PyObject *out = NULL, *pout = NULL;
    Py_ssize_t start = 0;
    if (resume != Py_None) {
        if (!PyTuple_Check(resume) || PyTuple_GET_SIZE(resume) != 2)
            Py_RETURN_NONE;
        out = PySequence_List(PyTuple_GET_ITEM(resume, 0));
        pout = out ? PySequence_List(PyTuple_GET_ITEM(resume, 1)) : NULL;
        if (!pout)
            goto fail;
        start = PyList_GET_SIZE(out) - 1;
        if (start < 0)
            goto none;
    }
    else {
        out = PyList_New(0);
        pout = PyList_New(0);
        if (!out || !pout)
            goto fail;
        seeds.n = 0;
        if (iv_push(&seeds, L) < 0)
            goto fail;
        sval[L] = 0;
        splv[L] = 0;
        spnd[L] = -2;                                    /* the launch's predecessor: None */
    }
    for (Py_ssize_t lvl = start; lvl <= K; lvl++) {
        uint32_t S = next_stamp();
        if (resume != Py_None && lvl == start) {
            PyObject *tab = PyList_GET_ITEM(out, lvl);
            if (!PyDict_Check(tab))
                goto none;
            Py_ssize_t pos = 0;
            PyObject *k, *v;
            while (PyDict_Next(tab, &pos, &k, &v)) {
                int32_t id = node_id(k);
                if (id == -2)
                    goto none;
                if (id < 0)
                    goto fail;
                if (!PyLong_CheckExact(v))
                    goto none;
                int ovf = 0;
                long long x = PyLong_AsLongLongAndOverflow(v, &ovf);
                if (ovf || x >= WMAX || x <= -WMAX)
                    goto none;
                ts[id] = S;
                val[id] = x;
            }
            if (use_term && term_flags(term) < 0)        /* pins first seen in this table */
                goto fail;
        }
        else {
            /* tab, pred = dict(seeds), dict(seed_pred); seeded = set(seeds); frontier = list(seeds) */
            order.n = 0;
            frontier.n = 0;
            for (Py_ssize_t i = 0; i < seeds.n; i++) {
                int32_t s = seeds.a[i];
                ts[s] = S; sd[s] = S;
                val[s] = sval[s]; plv[s] = splv[s]; pnd[s] = spnd[s];
                if (iv_push(&order, s) < 0 || iv_push(&frontier, s) < 0)
                    goto fail;
            }
            Py_ssize_t passes = 0;
            const int32_t *off = R->off, *cnt = R->cnt;
            const int32_t *adst = R->A.dst;
            const int64_t *aw = R->A.w;
            const uint8_t *afb = R->A.fb;
            const Py_ssize_t ocap = R->ocap;
            while (frontier.n) {
                if (++passes > capn)
                    goto none;                           /* skew.py raises CombinationalCycle itself */
                nxt.n = 0;
                for (Py_ssize_t f = 0; f < frontier.n; f++) {
                    int32_t pn = frontier.a[f];
                    int64_t tv = val[pn];
                    if (ds[pn] == S && dval[pn] == tv)
                        continue;
                    ds[pn] = S;
                    dval[pn] = tv;
                    if (pn >= ocap)
                        continue;
                    int32_t a0 = off[pn], a1 = off[pn] + cnt[pn];
                    for (int32_t a = a0; a < a1; a++) {
                        if (afb[a])
                            continue;
                        int32_t d = adst[a];
                        if (sd[d] == S)
                            continue;
                        int64_t v = tv + aw[a];
                        if (ts[d] != S) {
                            ts[d] = S;
                            if (iv_push(&order, d) < 0)
                                goto fail;
                        }
                        else if (!(longest ? v > val[d] : v < val[d]))
                            continue;
                        val[d] = v;
                        plv[d] = (int32_t)lvl;
                        pnd[d] = pn;
                        if (!isstop[d] && !(use_term && tflag[d]))
                            if (iv_push(&nxt, d) < 0)
                                goto fail;
                    }
                }
                IV t = frontier; frontier = nxt; nxt = t;
            }
            PyObject *tab = PyDict_New(), *pred = PyDict_New();
            if (!tab || !pred || PyList_Append(out, tab) < 0 || PyList_Append(pout, pred) < 0) {
                Py_XDECREF(tab); Py_XDECREF(pred);
                goto fail;
            }
            Py_DECREF(tab); Py_DECREF(pred);
            for (Py_ssize_t i = 0; i < order.n; i++) {
                int32_t id = order.a[i];
                PyObject *nm = PyList_GET_ITEM(names, id);
                PyObject *x = PyLong_FromLongLong(val[id]);
                if (!x)
                    goto fail;
                int e = PyDict_SetItem(tab, nm, x);
                Py_DECREF(x);
                if (e < 0)
                    goto fail;
                PyObject *p = mk_pred(id);
                if (!p)
                    goto fail;
                e = PyDict_SetItem(pred, nm, p);
                Py_DECREF(p);
                if (e < 0)
                    goto fail;
            }
        }
        /* the crossing seeds: every storage node in `stops`' order (skew.py visits those with an input in the
         * table, sorted by that order; the others seed nothing) */
        seeds.n = 0;
        for (Py_ssize_t i = 0; i < stop_ids.n; i++) {
            int32_t o = stop_ids.a[i];
            if (o == L || (use_term && tflag[o]))
                continue;
            int32_t a0 = b_off[i], a1 = b_off[i] + b_cnt[i];
            int have = 0, bip = -1;
            int64_t best = 0;
            if (!longest && isand[o]) {
                for (int32_t a = a0; a < a1; a++) {
                    int32_t ip = BA.dst[a];
                    if (BA.fb[a] || ts[ip] != S)
                        continue;
                    int64_t v = val[ip] + BA.w[a];
                    if (!have || v > best) { best = v; bip = ip; have = 1; }
                }
                if (have) {
                    if (iv_push(&seeds, o) < 0)
                        goto fail;
                    sval[o] = best; splv[o] = (int32_t)lvl; spnd[o] = bip;
                    if (use_floor) {
                        PyObject *nm = PyList_GET_ITEM(names, o);
                        PyObject *fl = PyDict_GetItemWithError(floor, nm);
                        if (!fl && PyErr_Occurred())
                            goto fail;
                        if (fl) {
                            int64_t t = PyLong_AsLongLong(PyTuple_GET_ITEM(fl, 0));
                            if (t > best) {
                                sval[o] = t;
                                PyObject *key = Py_BuildValue("(nO)", lvl + 1, nm);
                                if (!key)
                                    goto fail;
                                int e = PyDict_SetItem(fhit, key, PyTuple_GET_ITEM(fl, 1));
                                Py_DECREF(key);
                                if (e < 0)
                                    goto fail;
                            }
                        }
                    }
                }
                continue;
            }
            int32_t only = (use_req && rqs[o] == RQ) ? rqv[o] : -1;
            for (int32_t a = a0; a < a1; a++) {
                int32_t ip = BA.dst[a];
                if (BA.fb[a] || ts[ip] != S || (only >= 0 && ip != only))
                    continue;
                int64_t v = val[ip] + BA.w[a];
                if (!have || (longest ? v > best : v < best)) { best = v; bip = ip; have = 1; }
            }
            if (have) {
                if (iv_push(&seeds, o) < 0)
                    goto fail;
                sval[o] = best; splv[o] = (int32_t)lvl; spnd[o] = bip;
            }
        }
        if (!seeds.n)
            break;
    }
    return Py_BuildValue("(NN)", out, pout);
none:
    Py_XDECREF(out); Py_XDECREF(pout);
    Py_RETURN_NONE;
fail:
    Py_XDECREF(out); Py_XDECREF(pout);
    return NULL;
}

/* ------------------------------------------------------------------ tighten.walk() (rulefast8) */
/* twalk(edges, start, stops, longest, confine) -> cells/verify/tighten.py walk()'s table, exactly: the same FIFO
 * label-correcting loop over the same rows in the same order, so the same arrivals, inserted in the same order (the
 * table is a dict, and its order is read); or None when this code cannot represent the input (a row that is not a list
 * or tuple of (str, int) pairs, an int out of range, a confine that is not None / a str / a tuple of str, a
 * dict whose get() is not dict.get) or the loop does not settle within tighten's 100000 passes: tighten.py then runs
 * its Python loop, which gives the table or raises itself.
 * A row is read from `edges` at each expansion, as the Python loop does (edges.get(pin, ())), and its arcs are kept per
 * pin, up to TSLOT rows a pin (the walk's graphs -- edges, early_edges, fall_edges, a fork's copies -- hold different
 * tuples for one pin).  A kept row is used only when the list holds the very same tuple objects, element for element;
 * the kept rows hold a reference to each tuple, and tuples (and the str / int in them) are immutable, so a kept row
 * equals the list's row whenever it is used, whatever was assigned or edited in place.  `confine`'s inside() test
 * (pin_split(pin)[0] == prefix or startswith(prefix + ".")) is made once per pin per call, as tighten.py's `ins`;
 * pin_split is pin.rpartition("/")[0], made here from the last '/'. */
#define TSLOT 4
#define VMAX ((int64_t)1 << 62)
typedef struct { PyObject **tup; int32_t *dst; int64_t *w; Py_ssize_t n; long pid; } TRow;
static TRow *trow;                      /* trow[id * TSLOT + s] */
static uint8_t *tnext;                  /* the slot a pin's next new row replaces */
static int64_t *tval, *tdv;
static uint32_t *tbs, *tds, *tis, *tss; /* stamps: in the table / expanded at tdv / inside known / stop known */
static uint8_t *tiv, *tsv;              /* inside / stop, when known */
static int32_t *tsl;                    /* 1 + index of the last '/' (0 when none), 0 unknown -> stored as k + 1 */
static uint8_t *tslk;                   /* tsl known */
static Py_ssize_t tcap;
static uint32_t TT;
static IV tord, tfr, tnx;
static long tpid;
static PyTypeObject *tget_ok;           /* the last dict type whose get() was checked to be dict.get */

static int tgrow(Py_ssize_t need)
{
    if (need <= tcap)
        return 0;
    Py_ssize_t c = tcap ? tcap : 1024;
    while (c < need)
        c *= 2;
#define RE(p, t, k) do { void *q = PyMem_Realloc(p, (size_t)c * (k) * sizeof(t)); if (!q) { PyErr_NoMemory(); return -1; } \
                      p = q; memset((char *)p + tcap * (k) * sizeof(t), 0, (size_t)(c - tcap) * (k) * sizeof(t)); } while (0)
    RE(trow, TRow, TSLOT); RE(tnext, uint8_t, 1); RE(tval, int64_t, 1); RE(tdv, int64_t, 1);
    RE(tbs, uint32_t, 1); RE(tds, uint32_t, 1); RE(tis, uint32_t, 1); RE(tss, uint32_t, 1);
    RE(tiv, uint8_t, 1); RE(tsv, uint8_t, 1); RE(tsl, int32_t, 1); RE(tslk, uint8_t, 1);
#undef RE
    tcap = c;
    return 0;
}

static uint32_t tw_stamp(void)
{
    if (TT >= 0xFFFFFFF0u) {
        memset(tbs, 0, (size_t)tcap * sizeof(uint32_t));
        memset(tds, 0, (size_t)tcap * sizeof(uint32_t));
        memset(tis, 0, (size_t)tcap * sizeof(uint32_t));
        memset(tss, 0, (size_t)tcap * sizeof(uint32_t));
        TT = 0;
    }
    return ++TT;
}

static void trow_drop(TRow *R)
{
    if (R->tup && R->pid == tpid) {         /* a row the parent kept: its references are let go with the fork */
        for (Py_ssize_t i = 0; i < R->n; i++)
            Py_DECREF(R->tup[i]);
        PyMem_Free(R->tup); PyMem_Free(R->dst); PyMem_Free(R->w);
    }
    R->tup = NULL; R->dst = NULL; R->w = NULL; R->n = 0;
}

/* the kept row of pin p equal to `seq` (n > 0 items), reading it when none is; *out NULL: not representable.
 * -1 error */
static int trow_get(int32_t p, PyObject *seq, Py_ssize_t n, TRow **out)
{
    PyObject **it = PySequence_Fast_ITEMS(seq);
    TRow *S = &trow[(Py_ssize_t)p * TSLOT];
    for (int s = 0; s < TSLOT; s++) {
        TRow *R = &S[s];
        if (R->n != n || R->tup[0] != it[0])
            continue;
        Py_ssize_t i = 1;
        while (i < n && R->tup[i] == it[i])
            i++;
        if (i == n) { *out = R; return 0; }
    }
    *out = NULL;
    PyObject **tup = PyMem_Malloc((size_t)n * sizeof(PyObject *));
    int32_t *dst = PyMem_Malloc((size_t)n * sizeof(int32_t));
    int64_t *w = PyMem_Malloc((size_t)n * sizeof(int64_t));
    if (!tup || !dst || !w) { PyMem_Free(tup); PyMem_Free(dst); PyMem_Free(w); PyErr_NoMemory(); return -1; }
    Py_ssize_t got = 0;                     /* tuples held so far (node_id() allocates: hold each before going on) */
    for (Py_ssize_t i = 0; i < n; i++) {
        if (PySequence_Fast_GET_SIZE(seq) != n)
            goto norep;
        PyObject *t = PySequence_Fast_ITEMS(seq)[i];
        if (!PyTuple_CheckExact(t) || PyTuple_GET_SIZE(t) != 2)
            goto norep;
        PyObject *d = PyTuple_GET_ITEM(t, 0), *wo = PyTuple_GET_ITEM(t, 1);
        if (!PyLong_CheckExact(wo))
            goto norep;
        int ovf = 0;
        long long wv = PyLong_AsLongLongAndOverflow(wo, &ovf);
        if (ovf || wv >= WMAX || wv <= -WMAX)
            goto norep;
        int32_t did = node_id(d);
        if (did == -2)
            goto norep;
        if (did < 0)
            goto err;
        dst[i] = did; w[i] = wv; tup[i] = t;
        Py_INCREF(t);
        got++;
    }
    if (tgrow(nn) < 0)                      /* node_id() may have added pins */
        goto err;
    S = &trow[(Py_ssize_t)p * TSLOT];       /* tgrow() may have moved the rows */
    TRow *R = &S[tnext[p]];
    tnext[p] = (uint8_t)((tnext[p] + 1) % TSLOT);
    trow_drop(R);
    R->tup = tup; R->dst = dst; R->w = w; R->n = n; R->pid = tpid;
    *out = R;
    return 0;
norep:
    for (Py_ssize_t i = 0; i < got; i++)
        Py_DECREF(tup[i]);
    PyMem_Free(tup); PyMem_Free(dst); PyMem_Free(w);
    return 0;
err:
    for (Py_ssize_t i = 0; i < got; i++)
        Py_DECREF(tup[i]);
    PyMem_Free(tup); PyMem_Free(dst); PyMem_Free(w);
    return -1;
}

/* inside(pin p) for prefixes pf[0..npf): pin_split(pin)[0] == prefix or .startswith(prefix + "."); -1 error */
static int t_inside(int32_t p, PyObject **pf, Py_ssize_t npf)
{
    PyObject *nm = PyList_GET_ITEM(names, p);
    if (!tslk[p]) {
        Py_ssize_t L = PyUnicode_GET_LENGTH(nm);
        Py_ssize_t k = L ? PyUnicode_FindChar(nm, '/', 0, L, -1) : -1;
        if (k == -2)
            return -1;
        tsl[p] = (int32_t)(k < 0 ? 0 : k);
        tslk[p] = 1;
    }
    Py_ssize_t k = tsl[p];                  /* the instance is nm[0:k] */
    for (Py_ssize_t j = 0; j < npf; j++) {
        Py_ssize_t lp = PyUnicode_GET_LENGTH(pf[j]);
        if (k < lp)
            continue;
        if (k > lp && PyUnicode_READ_CHAR(nm, lp) != '.')
            continue;
        Py_ssize_t m = PyUnicode_Tailmatch(nm, pf[j], 0, lp, -1);
        if (m < 0)
            return -1;
        if (m)
            return 1;
    }
    return 0;
}

static PyObject *w_twalk(PyObject *self, PyObject *args)
{
    PyObject *E, *start, *stops, *confine;
    int longest;
    if (!PyArg_ParseTuple(args, "OOOpO", &E, &start, &stops, &longest, &confine))
        return NULL;
    if (!PyDict_Check(E) || !PyUnicode_CheckExact(start))
        Py_RETURN_NONE;
    if (Py_TYPE(E) != &PyDict_Type && Py_TYPE(E) != tget_ok) {
        PyObject *g1 = PyObject_GetAttrString((PyObject *)Py_TYPE(E), "get");
        PyObject *g0 = g1 ? PyObject_GetAttrString((PyObject *)&PyDict_Type, "get") : NULL;
        int same = g1 && g0 && g1 == g0;
        Py_XDECREF(g1); Py_XDECREF(g0);
        if (PyErr_Occurred())
            return NULL;
        if (!same)
            Py_RETURN_NONE;
        tget_ok = Py_TYPE(E);
    }
    PyObject *one[1], **pf = NULL;
    Py_ssize_t npf = 0;
    int conf = confine != Py_None;
    if (conf) {
        if (PyUnicode_CheckExact(confine)) {
            one[0] = confine; pf = one; npf = 1;
        } else if (PyTuple_CheckExact(confine)) {
            pf = PySequence_Fast_ITEMS(confine); npf = PySequence_Fast_GET_SIZE(confine);
            for (Py_ssize_t j = 0; j < npf; j++)
                if (!PyUnicode_CheckExact(pf[j]))
                    Py_RETURN_NONE;
        } else
            Py_RETURN_NONE;
    }
    tpid = (long)getpid();
    int32_t sid = node_id(start);
    if (sid < 0)
        return NULL;
    if (tgrow(nn) < 0)
        return NULL;
    uint32_t S = tw_stamp();
    tord.n = tfr.n = tnx.n = 0;
    if (iv_push(&tord, sid) < 0 || iv_push(&tfr, sid) < 0)
        return NULL;
    tbs[sid] = S; tval[sid] = 0;
    long guard = 0;
    while (tfr.n) {
        if (++guard > 100000)
            Py_RETURN_NONE;                 /* tighten.py raises its own error */
        tnx.n = 0;
        for (Py_ssize_t f = 0; f < tfr.n; f++) {
            int32_t p = tfr.a[f];
            int64_t t = tval[p];
            if (tds[p] == S && tdv[p] == t)
                continue;
            tds[p] = S; tdv[p] = t;
            PyObject *seq = PyDict_GetItemWithError(E, PyList_GET_ITEM(names, p));
            if (!seq) {
                if (PyErr_Occurred())
                    return NULL;
                continue;
            }
            if (!PyList_CheckExact(seq) && !PyTuple_CheckExact(seq))
                Py_RETURN_NONE;
            Py_ssize_t n = PySequence_Fast_GET_SIZE(seq);
            if (!n)
                continue;
            Py_INCREF(seq);
            TRow *R;
            int rr = trow_get(p, seq, n, &R);
            Py_DECREF(seq);
            if (rr < 0)
                return NULL;
            if (!R)
                Py_RETURN_NONE;
            for (Py_ssize_t a = 0; a < R->n; a++) {
                int32_t d = R->dst[a];
                if (conf) {
                    if (tis[d] != S) {
                        int in = t_inside(d, pf, npf);
                        if (in < 0)
                            return NULL;
                        tis[d] = S; tiv[d] = (uint8_t)in;
                    }
                    if (!tiv[d])
                        continue;
                }
                int64_t v = t + R->w[a];
                if (v >= VMAX || v <= -VMAX)
                    Py_RETURN_NONE;
                if (tbs[d] != S) {
                    tbs[d] = S; tval[d] = v;
                    if (iv_push(&tord, d) < 0)
                        return NULL;
                } else if (longest ? v > tval[d] : v < tval[d])
                    tval[d] = v;
                else
                    continue;
                if (tss[d] != S) {
                    int c = PySequence_Contains(stops, PyList_GET_ITEM(names, d));
                    if (c < 0)
                        return NULL;
                    tss[d] = S; tsv[d] = (uint8_t)c;
                }
                if (!tsv[d] && iv_push(&tnx, d) < 0)
                    return NULL;
            }
        }
        IV x = tfr; tfr = tnx; tnx = x;
    }
    PyObject *out = PyDict_New();
    if (!out)
        return NULL;
    for (Py_ssize_t i = 0; i < tord.n; i++) {
        int32_t p = tord.a[i];
        PyObject *v = PyLong_FromLongLong(tval[p]);
        if (!v || PyDict_SetItem(out, PyList_GET_ITEM(names, p), v) < 0) {
            Py_XDECREF(v); Py_DECREF(out);
            return NULL;
        }
        Py_DECREF(v);
    }
    return out;
}

/* ------------------------------------------------------------------ skew.path_to() on a level list (rulefast8) */
/* path_lv(levels, level, node, top) -> skew.path_to(levels, level, node)'s result (the chain, launch first, or None on a
 * predecessor cycle), reading levels[k].get(pin) hop by hop exactly as it does; NotImplemented when a hop needs what
 * this does not do -- a level deeper than `top` (the caller has made levels 0..top readable: research/tools/ca_fast.py
 * fine_path_to), a level out of range, a table that is not a dict, a predecessor that is not an (int, pin) pair -- and
 * the caller then runs the Python loop from the start (nothing here has a side effect). */
static PyObject *w_path_lv(PyObject *self, PyObject *args)
{
    PyObject *L, *level, *node;
    Py_ssize_t top;
    if (!PyArg_ParseTuple(args, "OOOn", &L, &level, &node, &top))
        return NULL;
    if (!PyList_Check(L) || !PyLong_CheckExact(level))
        Py_RETURN_NOTIMPLEMENTED;
    PyObject *first = PyTuple_Pack(2, level, node);
    if (!first)
        return NULL;
    PyObject *chain = PyList_New(0), *seen = PySet_New(NULL);
    if (!chain || !seen || PyList_Append(chain, first) < 0 || PySet_Add(seen, first) < 0)
        goto fail;
    Py_DECREF(first);
    first = NULL;
    PyObject *k = level, *pin = node;
    for (;;) {
        int ovf = 0;
        long long kv = PyLong_AsLongLongAndOverflow(k, &ovf);
        if (ovf || (kv == -1 && PyErr_Occurred())) {
            PyErr_Clear();
            goto notimpl;
        }
        Py_ssize_t n = PyList_GET_SIZE(L);
        long long kk = kv >= 0 ? kv : n + kv;
        if (kk > top || kk < 0 || kk >= n)
            goto notimpl;
        PyObject *tab = PyList_GET_ITEM(L, (Py_ssize_t)kk);
        if (!PyDict_CheckExact(tab))
            goto notimpl;
        PyObject *p = PyDict_GetItemWithError(tab, pin);
        if (!p) {
            if (PyErr_Occurred())
                goto fail;
            break;
        }
        if (p == Py_None)
            break;
        int c = PySet_Contains(seen, p);
        if (c < 0)
            goto fail;
        if (c) {
            Py_DECREF(chain); Py_DECREF(seen);
            Py_RETURN_NONE;
        }
        if (!PyTuple_CheckExact(p) || PyTuple_GET_SIZE(p) != 2 || !PyLong_CheckExact(PyTuple_GET_ITEM(p, 0)))
            goto notimpl;
        if (PySet_Add(seen, p) < 0 || PyList_Append(chain, p) < 0)
            goto fail;
        k = PyTuple_GET_ITEM(p, 0);         /* held by the chain */
        pin = PyTuple_GET_ITEM(p, 1);
    }
    Py_DECREF(seen);
    if (PyList_Reverse(chain) < 0) {
        Py_DECREF(chain);
        return NULL;
    }
    return chain;
notimpl:
    Py_XDECREF(chain); Py_XDECREF(seen);
    Py_RETURN_NOTIMPLEMENTED;
fail:
    Py_XDECREF(first); Py_XDECREF(chain); Py_XDECREF(seen);
    return NULL;
}

static PyMethodDef methods[] = {
    {"walk", w_walk, METH_VARARGS, "skew.walk()'s loop; None when the Python loop must run instead"},
    {"twalk", w_twalk, METH_VARARGS, "tighten.walk()'s loop; None when the Python loop must run instead"},
    {"path_lv", w_path_lv, METH_VARARGS, "skew.path_to() on a level list; NotImplemented when the Python loop must run"},
    {"prime", w_prime, METH_VARARGS, "keep dict D's rows now (the parent, before it forks: rule_dict)"},
    {NULL, NULL, 0, NULL}
};

static struct PyModuleDef mod = {PyModuleDef_HEAD_INIT, "_walkc", NULL, -1, methods};

#ifdef WATCH
/* any change to a watched dict (a row assigned, added or removed; cleared; updated) marks the slots that keep it */
static int watch_cb(PyDict_WatchEvent ev, PyObject *d, PyObject *k, PyObject *nv)
{
    (void)ev; (void)k; (void)nv;
    for (int i = 0; i < NROWS; i++)
        if (rows[i].d == d)
            rows[i].dirty = 1;
    for (int i = 0; i < NSB; i++)
        if (sbs[i].f_b_binc == d)
            sbs[i].f_b_dirty = 1;
    return 0;
}
#endif

PyMODINIT_FUNC PyInit__walkc(void)
{
    ids = PyDict_New();
    names = PyList_New(0);
    if (!ids || !names)
        return NULL;
#ifdef WATCH
    watcher = PyDict_AddWatcher(watch_cb);
    if (watcher < 0)
        PyErr_Clear();                                  /* no watcher left: every call scans, as before */
#endif
    return PyModule_Create(&mod);
}
