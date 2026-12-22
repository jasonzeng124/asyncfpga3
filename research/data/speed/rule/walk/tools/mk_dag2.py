# mk_dag2.py FILE: skew.walk's longest levels without re-expansions (rule_walk part 2). Run after mk_dag.py.
import sys
p = sys.argv[1]; s = open(p).read()
def rep(a, b):
    global s
    assert s.count(a) == 1, a
    s = s.replace(a, b)
rep('''static uint8_t *tflag;
''', '''static uint8_t *tflag;
static int32_t *wdeg;                   /* rule_walk: incoming arcs not yet relaxed (level_dag) */
static uint32_t *whv;                   /* rule_walk: holds an arrival at this level (stamp) */
static uint8_t *wtie;                   /* rule_walk: a second input gives the same arrival */
''')
rep('''    RE(tflag, uint8_t); RE(rqs, uint32_t); RE(rqv, int32_t);
''', '''    RE(tflag, uint8_t); RE(rqs, uint32_t); RE(rqv, int32_t);
    RE(wdeg, int32_t); RE(whv, uint32_t); RE(wtie, uint8_t);
''')
rep('''        memset(sd, 0, (size_t)ncap * sizeof(uint32_t));
        T = 0;''', '''        memset(sd, 0, (size_t)ncap * sizeof(uint32_t));
        memset(whv, 0, (size_t)ncap * sizeof(uint32_t));
        T = 0;''')
rep('''static PyObject *w_walk(PyObject *self, PyObject *args)
{''', '''/* rule_walk (2026-12-22): one level of a LONGEST walk without its re-expansions (twalk_dag() below says why the loop's
 * table is in breadth-first order -- here from the seeds, in their order -- and holds the longest path lengths when the
 * level's reached graph is acyclic).  The predecessors are what the loop's order of work decides: the loop keeps, for
 * each pin, the relaxation that FIRST gave it its final arrival, so a pin with two different inputs giving that arrival
 * keeps whichever of them the loop expanded first at its final value (a tie-break this code does not reproduce).  So
 * this makes the level only when every pin reached at it (the seeds aside) has ONE input giving its final arrival --
 * the loop's predecessor, whatever the order of work -- and the reached graph is acyclic; otherwise it returns 0 and
 * the loop makes the level from its seeds, as before.  On an acyclic level the loop settles within `cap` passes (a
 * path has at most one expanded pin with a row per hop, and there are cap - 1 rows), so it would not have returned None.
 * In: order holds the seeds (stamped S in ts and sd, their val / plv / pnd set).  -> 1 made (order, val, plv, pnd as
 * the loop leaves them); 0 the loop must; -1 error. */
static int level_dag(const Rows *R, uint32_t S, int32_t lvl, int use_term)
{
    const int32_t *off = R->off, *cnt = R->cnt;
    const int32_t *adst = R->A.dst;
    const int64_t *aw = R->A.w;
    const uint8_t *afb = R->A.fb;
    const Py_ssize_t ocap = R->ocap, nseed = order.n;
    for (Py_ssize_t i = 0; i < order.n; i++) {          /* breadth first: the table's order, and the arcs counted */
        int32_t pn = order.a[i];
        if (i >= nseed && (isstop[pn] || (use_term && tflag[pn])))
            continue;                                   /* reached, never left (a seed is always left) */
        if (pn >= ocap)
            continue;
        for (int32_t a = off[pn], a1 = off[pn] + cnt[pn]; a < a1; a++) {
            if (afb[a])
                continue;
            int32_t d = adst[a];
            if (sd[d] == S)
                continue;
            if (ts[d] != S) {
                ts[d] = S; wdeg[d] = 0;
                if (iv_push(&order, d) < 0)
                    return -1;
            }
            wdeg[d]++;
        }
    }
    frontier.n = 0;                                     /* Kahn's queue: the seeds have no counted arc in */
    for (Py_ssize_t i = 0; i < nseed; i++)
        if (iv_push(&frontier, order.a[i]) < 0)
            return -1;
    for (Py_ssize_t h = 0; h < frontier.n; h++) {
        int32_t u = frontier.a[h];
        if ((h >= nseed && (isstop[u] || (use_term && tflag[u]))) || u >= ocap)
            continue;
        int64_t tv = val[u];
        for (int32_t a = off[u], a1 = off[u] + cnt[u]; a < a1; a++) {
            if (afb[a])
                continue;
            int32_t d = adst[a];
            if (sd[d] == S)
                continue;
            int64_t v = tv + aw[a];
            if (whv[d] != S) {
                whv[d] = S; val[d] = v; pnd[d] = u; wtie[d] = 0;
            } else if (v > val[d]) {
                val[d] = v; pnd[d] = u; wtie[d] = 0;
            } else if (v == val[d] && pnd[d] != u)
                wtie[d] = 1;
            if (--wdeg[d] == 0) {                       /* d's arrival and its inputs are final */
                if (wtie[d])
                    return 0;                           /* a tie: the loop decides it */
                if (iv_push(&frontier, d) < 0)
                    return -1;
            }
        }
    }
    if (frontier.n != order.n)
        return 0;                                       /* a cycle */
    for (Py_ssize_t i = nseed; i < order.n; i++)
        plv[order.a[i]] = lvl;
    return 1;
}

static PyObject *w_walk(PyObject *self, PyObject *args)
{''')
rep('''            /* tab, pred = dict(seeds), dict(seed_pred); seeded = set(seeds); frontier = list(seeds) */
            order.n = 0;
            frontier.n = 0;
            for (Py_ssize_t i = 0; i < seeds.n; i++) {
                int32_t s = seeds.a[i];
                ts[s] = S; sd[s] = S;
                val[s] = sval[s]; plv[s] = splv[s]; pnd[s] = spnd[s];
                if (iv_push(&order, s) < 0 || iv_push(&frontier, s) < 0)
                    goto fail;
            }
            Py_ssize_t passes = 0;''', '''            /* tab, pred = dict(seeds), dict(seed_pred); seeded = set(seeds); frontier = list(seeds) */
            int made = 0;
          again:
            order.n = 0;
            frontier.n = 0;
            for (Py_ssize_t i = 0; i < seeds.n; i++) {
                int32_t s = seeds.a[i];
                ts[s] = S; sd[s] = S;
                val[s] = sval[s]; plv[s] = splv[s]; pnd[s] = spnd[s];
                if (iv_push(&order, s) < 0 || iv_push(&frontier, s) < 0)
                    goto fail;
            }
            if (longest && !made) {                     /* rule_walk: see level_dag() */
                made = level_dag(R, S, (int32_t)lvl, use_term);
                if (made < 0)
                    goto fail;
                if (!made) {
                    made = -1;                          /* the loop, from the seeds, on a fresh stamp */
                    S = next_stamp();
                    goto again;
                }
                frontier.n = 0;
            }
            Py_ssize_t passes = 0;''')
open(p, 'w').write(s)
