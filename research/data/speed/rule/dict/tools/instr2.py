# instr2.py TREE: profiling-only instrumentation of TREE's cells/verify/_walkc.c (skew.walk's per-level dict build split
# into its three parts, with thread CPU, user/sys and minor faults per part) and research/tools/ca_fast.py (per-fork
# rusage from wait3, parent GC time).  Lines go to $RD_STATS.<pid>.  Outputs of the rule are unchanged (same dict
# insertion order; only timers and counters added).
import sys
T = sys.argv[1]
p = T + "/cells/verify/_walkc.c"; s = open(p).read()
def rep(a, b, n=1):
    global s
    c = s.count(a)
    assert c == n, (a[:80], c)
    s = s.replace(a, b)
rep('#include <unistd.h>\n', '''#include <unistd.h>
#include <time.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/resource.h>
static int rd_fd = -1, rd_on = -1; static long rd_pid = 0, rd_ncall = 0;
static void rd_emit(const char *line) {
    if (rd_on < 0) rd_on = getenv("RD_STATS") != NULL;
    if (!rd_on) return;
    long p = (long)getpid();
    if (rd_fd < 0 || p != rd_pid) {
        char fn[4096]; snprintf(fn, sizeof fn, "%s.%ld", getenv("RD_STATS"), p);
        rd_fd = open(fn, O_WRONLY | O_CREAT | O_APPEND, 0644); rd_pid = p; rd_ncall = 0;
    }
    if (rd_fd >= 0) { ssize_t r = write(rd_fd, line, strlen(line)); (void)r; }
}
typedef struct { int64_t ns, ut, st, flt; } RU;
static void rd_ru(RU *r) { struct timespec t; clock_gettime(CLOCK_THREAD_CPUTIME_ID, &t); r->ns = (int64_t)t.tv_sec * 1000000000LL + t.tv_nsec;
    struct rusage u; getrusage(RUSAGE_THREAD, &u); r->ut = u.ru_utime.tv_sec * 1000000LL + u.ru_utime.tv_usec;
    r->st = u.ru_stime.tv_sec * 1000000LL + u.ru_stime.tv_usec; r->flt = u.ru_minflt; }
static void rd_add(RU *acc, RU *a, RU *b) { acc->ns += b->ns - a->ns; acc->ut += b->ut - a->ut; acc->st += b->st - a->st; acc->flt += b->flt - a->flt; }
static long rd_small, rd_pmiss;
''')
rep('''        return NULL;
    if (slot < 0 || slot >= NSB) {''', '''        return NULL;
    RU rd_t0, rd_a, rd_b, rd_P1 = {0}, rd_P2 = {0}, rd_P3 = {0}, rd_L = {0}, rd_SY = {0}, rd_RS = {0}, rd_SD = {0}, rd_RF = {0}, rd_c; long rd_lv = 0, rd_reach = 0; rd_small = rd_pmiss = 0;
    rd_ru(&rd_t0);
    if (slot < 0 || slot >= NSB) {''')
rep('''            /* tab, pred = dict(seeds), dict(seed_pred); seeded = set(seeds); frontier = list(seeds) */
            order.n = 0;''', '''            /* tab, pred = dict(seeds), dict(seed_pred); seeded = set(seeds); frontier = list(seeds) */
            rd_ru(&rd_a); rd_lv++;
            order.n = 0;''')
# replace the dict build with a 3-part build (same insertion order into each dict)
old = '''            Py_DECREF(tab); Py_DECREF(pred);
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
            }'''
new = '''            Py_DECREF(tab); Py_DECREF(pred);
            rd_ru(&rd_b); rd_add(&rd_L, &rd_a, &rd_b); rd_a = rd_b; rd_reach += order.n;
            PyObject **rd_x = PyMem_Malloc((size_t)(order.n + 1) * sizeof(PyObject *));
            if (!rd_x) goto fail;
            for (Py_ssize_t i = 0; i < order.n; i++) {
                int64_t vv = val[order.a[i]]; if (vv >= -5 && vv <= 256) rd_small++;
                rd_x[i] = PyLong_FromLongLong(vv);
                if (!rd_x[i]) goto fail;
            }
            rd_ru(&rd_b); rd_add(&rd_P1, &rd_a, &rd_b); rd_a = rd_b;
            for (Py_ssize_t i = 0; i < order.n; i++) {
                int32_t id = order.a[i];
                PyObject *nm = PyList_GET_ITEM(names, id);
                int e = PyDict_SetItem(tab, nm, rd_x[i]);
                Py_DECREF(rd_x[i]);
                if (e < 0)
                    goto fail;
            }
            PyMem_Free(rd_x);
            rd_ru(&rd_b); rd_add(&rd_P2, &rd_a, &rd_b); rd_a = rd_b;
            for (Py_ssize_t i = 0; i < order.n; i++) {
                int32_t id = order.a[i];
                PyObject *nm = PyList_GET_ITEM(names, id);
                if (pnd[id] != -2 && plv[id] >= 0 && plv[id] < NPT && (!ptc[plv[id]] || !ptc[plv[id]][pnd[id]])) rd_pmiss++;
                PyObject *p = mk_pred(id);
                if (!p)
                    goto fail;
                int e = PyDict_SetItem(pred, nm, p);
                Py_DECREF(p);
                if (e < 0)
                    goto fail;
            }
            rd_ru(&rd_b); rd_add(&rd_P3, &rd_a, &rd_b); rd_a = rd_b;'''
rep(old, new)
rep('''        if (!seeds.n)
            break;
    }
    return Py_BuildValue("(NN)", out, pout);''', '''        if (!seeds.n)
            break;
    }
    { RU z; rd_ru(&z); char ln[1024]; rd_ncall++;
      snprintf(ln, sizeof ln, "W %ld %d %d %d %ld %ld %ld %ld %ld | L %lld %lld %lld %lld | P1 %lld %lld %lld %lld | P2 %lld %lld %lld %lld | P3 %lld %lld %lld %lld | tot %lld %lld %lld %lld | SY %lld %lld %lld %lld | RF %lld %lld %lld %lld | RS %lld %lld %lld %lld | SD %lld %lld %lld %lld\\n",
        rd_ncall, longest, resume != Py_None, slot, rd_lv, rd_reach, rd_small, rd_pmiss, (long)nn,
        (long long)rd_L.ns, (long long)rd_L.ut, (long long)rd_L.st, (long long)rd_L.flt,
        (long long)rd_P1.ns, (long long)rd_P1.ut, (long long)rd_P1.st, (long long)rd_P1.flt,
        (long long)rd_P2.ns, (long long)rd_P2.ut, (long long)rd_P2.st, (long long)rd_P2.flt,
        (long long)rd_P3.ns, (long long)rd_P3.ut, (long long)rd_P3.st, (long long)rd_P3.flt,
        (long long)(z.ns - rd_t0.ns), (long long)(z.ut - rd_t0.ut), (long long)(z.st - rd_t0.st), (long long)(z.flt - rd_t0.flt),
        (long long)rd_SY.ns, (long long)rd_SY.ut, (long long)rd_SY.st, (long long)rd_SY.flt,
        (long long)rd_RF.ns, (long long)rd_RF.ut, (long long)rd_RF.st, (long long)rd_RF.flt,
        (long long)rd_RS.ns, (long long)rd_RS.ut, (long long)rd_RS.st, (long long)rd_RS.flt,
        (long long)rd_SD.ns, (long long)rd_SD.ut, (long long)rd_SD.st, (long long)rd_SD.flt);
      rd_emit(ln); }
    return Py_BuildValue("(NN)", out, pout);''')
rep('''    Rows *R = rows_for(E, feed, fsrc);
    if (!R)
        return NULL;''', '''    rd_ru(&rd_c);
    Rows *R = rows_for(E, feed, fsrc);
    if (!R)
        return NULL;
    { RU z; rd_ru(&z); rd_add(&rd_RF, &rd_c, &z); }''')
rep('''    PyObject *out = NULL, *pout = NULL;
    Py_ssize_t start = 0;''', '''    PyObject *out = NULL, *pout = NULL;
    Py_ssize_t start = 0;
    { RU z; rd_ru(&z); rd_add(&rd_SY, &rd_t0, &z); }''')
rep('''        uint32_t S = next_stamp();
        if (resume != Py_None && lvl == start) {''', '''        uint32_t S = next_stamp();
        rd_ru(&rd_a);
        if (resume != Py_None && lvl == start) {''')
rep('''            if (use_term && term_flags(term) < 0)        /* pins first seen in this table */
                goto fail;
        }''', '''            if (use_term && term_flags(term) < 0)        /* pins first seen in this table */
                goto fail;
            { RU z; rd_ru(&z); rd_add(&rd_RS, &rd_a, &z); }
        }''')
rep('''        seeds.n = 0;
        for (Py_ssize_t i = 0; i < stop_ids.n; i++) {''', '''        seeds.n = 0;
        rd_ru(&rd_a);
        for (Py_ssize_t i = 0; i < stop_ids.n; i++) {''')
rep('''        if (!seeds.n)
            break;
    }
    { RU z;''', '''        { RU z; rd_ru(&z); rd_add(&rd_SD, &rd_a, &z); }
        if (!seeds.n)
            break;
    }
    { RU z;''')
open(p, "w").write(s)
# ca_fast: per-fork rusage, parent GC time
p = T + "/research/tools/ca_fast.py"; s = open(p).read()
rep('''            pid, status, ru = os.wait3(0)
            if pid not in running:
                continue''', '''            pid, status, ru = os.wait3(0)
            if os.environ.get("RD_STATS"):
                with open(os.environ["RD_STATS"] + ".forks", "a") as f:
                    f.write("F %d %.3f %.3f %d %d %d %d\\n" % (pid, ru.ru_utime, ru.ru_stime, ru.ru_minflt, ru.ru_majflt,
                                                           ru.ru_nvcsw, ru.ru_nivcsw))
            if pid not in running:
                continue''')
rep('''class Pool:''', '''if os.environ.get("RD_STATS"):
    import gc as _gc, time as _time, atexit as _ax
    _GCT = {"t": 0.0, "n": 0, "c": 0, "t0": 0.0, "pid": os.getpid()}
    def _gccb(phase, info):
        if phase == "start":
            _GCT["t0"] = _time.thread_time()
        else:
            _GCT["t"] += _time.thread_time() - _GCT["t0"]; _GCT["n"] += 1; _GCT["c"] += info.get("collected", 0)
    _gc.callbacks.append(_gccb)
    def _gcdump():
        if os.getpid() == _GCT["pid"]:
            with open(os.environ["RD_STATS"] + ".gc", "a") as f:
                f.write("GC pid %d collections %d thread_cpu %.3f s collected %d\\n" % (os.getpid(), _GCT["n"], _GCT["t"], _GCT["c"]))
    _ax.register(_gcdump)


class Pool:''')
open(p, "w").write(s)
print("ok")
