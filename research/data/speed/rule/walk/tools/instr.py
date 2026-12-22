# instr.py FILE: add per-call statistics (RW_STATS=prefix -> prefix.<pid>) to _walkc.c's walk() and twalk(). Profiling only.
import sys
p = sys.argv[1]; s = open(p).read()
def rep(a, b, n=1):
    global s
    c = s.count(a)
    assert c == n, (a, c)
    s = s.replace(a, b)
rep('#include <unistd.h>\n', '''#include <unistd.h>
#include <time.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
static int rw_fd = -1, rw_on = -1; static long rw_pid = 0;
static int32_t *rw_cnt; static Py_ssize_t rw_cap;
static void rw_emit(const char *line) {
    if (rw_on < 0) rw_on = getenv("RW_STATS") != NULL;
    if (!rw_on) return;
    long p = (long)getpid();
    if (rw_fd < 0 || p != rw_pid) {
        char fn[4096]; snprintf(fn, sizeof fn, "%s.%ld", getenv("RW_STATS"), p);
        rw_fd = open(fn, O_WRONLY | O_CREAT | O_APPEND, 0644); rw_pid = p;
    }
    if (rw_fd >= 0) { ssize_t r = write(rw_fd, line, strlen(line)); (void)r; }
}
static inline int64_t rw_ns(void) { struct timespec t; clock_gettime(CLOCK_THREAD_CPUTIME_ID, &t); return (int64_t)t.tv_sec * 1000000000LL + t.tv_nsec; }
static void rw_grow(Py_ssize_t n) {
    if (n <= rw_cap) return;
    Py_ssize_t c = rw_cap ? rw_cap : 1024; while (c < n) c *= 2;
    rw_cnt = realloc(rw_cnt, (size_t)c * sizeof(int32_t)); memset(rw_cnt + rw_cap, 0, (size_t)(c - rw_cap) * sizeof(int32_t)); rw_cap = c;
}
''')
# ---- twalk
rep('''    if (!PyArg_ParseTuple(args, "OOOpO", &E, &start, &stops, &longest, &confine))
        return NULL;''', '''    if (!PyArg_ParseTuple(args, "OOOpO", &E, &start, &stops, &longest, &confine))
        return NULL;
    int64_t rw_t0 = rw_ns(); long rw_exp = 0, rw_rel = 0, rw_imp = 0, rw_pass = 0;''')
rep('''            tds[p] = S; tdv[p] = t;
''', '''            tds[p] = S; tdv[p] = t;
            rw_exp++; rw_grow(nn); rw_cnt[p]++;
''')
rep('''            for (Py_ssize_t a = 0; a < R->n; a++) {
                int32_t d = R->dst[a];
                if (conf) {''', '''            for (Py_ssize_t a = 0; a < R->n; a++) {
                int32_t d = R->dst[a];
                rw_rel++;
                if (conf) {''')
rep('''                } else if (longest ? v > tval[d] : v < tval[d])
                    tval[d] = v;''', '''                } else if (longest ? v > tval[d] : v < tval[d]) {
                    tval[d] = v; rw_imp++; }''')
rep('''        tnx.n = 0;
        for (Py_ssize_t f = 0; f < tfr.n; f++) {''', '''        tnx.n = 0; rw_pass++;
        for (Py_ssize_t f = 0; f < tfr.n; f++) {''')
rep('''    PyObject *out = PyDict_New();
    if (!out)
        return NULL;
    for (Py_ssize_t i = 0; i < tord.n; i++) {''', '''    {
        long mx = 0, multi = 0, nexp = 0; rw_grow(nn);
        for (Py_ssize_t i = 0; i < tord.n; i++) { int32_t q = tord.a[i]; if (rw_cnt[q] > mx) mx = rw_cnt[q]; if (rw_cnt[q] > 1) multi++; if (rw_cnt[q]) nexp++; rw_cnt[q] = 0; }
        char ln[512]; snprintf(ln, sizeof ln, "T %d %d %ld %ld %ld %ld %ld %ld %ld %ld %lld %s\\n", longest, conf, (long)tord.n, nexp, rw_exp, rw_rel, rw_imp, rw_pass, mx, multi, (long long)(rw_ns() - rw_t0), PyUnicode_AsUTF8(start));
        rw_emit(ln);
    }
    PyObject *out = PyDict_New();
    if (!out)
        return NULL;
    for (Py_ssize_t i = 0; i < tord.n; i++) {''')
# ---- walk
rep('''        return NULL;
    if (slot < 0 || slot >= NSB) {''', '''        return NULL;
    int64_t rw_t0 = rw_ns(), rw_tl = 0, rw_td = 0, rw_tsd = 0, rw_ta; long rw_exp = 0, rw_rel = 0, rw_imp = 0, rw_pass = 0, rw_reach = 0, rw_mx = 0, rw_multi = 0, rw_nexp = 0, rw_lv = 0;
    if (slot < 0 || slot >= NSB) {''')
rep('''            /* tab, pred = dict(seeds), dict(seed_pred); seeded = set(seeds); frontier = list(seeds) */
            order.n = 0;''', '''            /* tab, pred = dict(seeds), dict(seed_pred); seeded = set(seeds); frontier = list(seeds) */
            rw_ta = rw_ns(); rw_lv++;
            order.n = 0;''')
rep('''                    ds[pn] = S;
                    dval[pn] = tv;
                    if (pn >= ocap)''', '''                    ds[pn] = S;
                    dval[pn] = tv;
                    rw_exp++; rw_grow(nn); rw_cnt[pn]++;
                    if (pn >= ocap)''')
rep('''                        if (afb[a])
                            continue;
                        int32_t d = adst[a];''', '''                        rw_rel++;
                        if (afb[a])
                            continue;
                        int32_t d = adst[a];''')
rep('''                        else if (!(longest ? v > val[d] : v < val[d]))
                            continue;
                        val[d] = v;''', '''                        else if (!(longest ? v > val[d] : v < val[d]))
                            continue;
                        else rw_imp++;
                        val[d] = v;''')
rep('''                nxt.n = 0;
                for (Py_ssize_t f = 0; f < frontier.n; f++) {''', '''                nxt.n = 0; rw_pass++;
                for (Py_ssize_t f = 0; f < frontier.n; f++) {''')
rep('''                IV t = frontier; frontier = nxt; nxt = t;
            }
            PyObject *tab = PyDict_New(), *pred = PyDict_New();''', '''                IV t = frontier; frontier = nxt; nxt = t;
            }
            { int64_t z = rw_ns(); rw_tl += z - rw_ta; rw_ta = z; rw_reach += order.n; rw_grow(nn);
              for (Py_ssize_t i = 0; i < order.n; i++) { int32_t q = order.a[i]; if (rw_cnt[q] > rw_mx) rw_mx = rw_cnt[q]; if (rw_cnt[q] > 1) rw_multi++; if (rw_cnt[q]) rw_nexp++; rw_cnt[q] = 0; } }
            PyObject *tab = PyDict_New(), *pred = PyDict_New();''')
rep('''        /* the crossing seeds: every storage node in `stops`' order (skew.py visits those with an input in the
         * table, sorted by that order; the others seed nothing) */
        seeds.n = 0;''', '''        /* the crossing seeds: every storage node in `stops`' order (skew.py visits those with an input in the
         * table, sorted by that order; the others seed nothing) */
        { int64_t z = rw_ns(); rw_td += z - rw_ta; rw_ta = z; }
        seeds.n = 0;''')
rep('''        if (!seeds.n)
            break;
    }
    return Py_BuildValue("(NN)", out, pout);''', '''        rw_tsd += rw_ns() - rw_ta;
        if (!seeds.n)
            break;
    }
    { char ln[512]; snprintf(ln, sizeof ln, "W %d %d %ld %ld %ld %ld %ld %ld %ld %ld %ld %lld %lld %lld %lld %s %d\\n", longest, resume != Py_None, rw_lv, rw_reach, rw_nexp, rw_exp, rw_rel, rw_imp, rw_pass, rw_mx, rw_multi,
        (long long)rw_tl, (long long)rw_td, (long long)rw_tsd, (long long)(rw_ns() - rw_t0), PyUnicode_Check(launch) ? PyUnicode_AsUTF8(launch) : "?", slot);
      rw_emit(ln); }
    return Py_BuildValue("(NN)", out, pout);''')
open(p, 'w').write(s)
