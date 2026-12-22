# mk_chk.py FILE: SELF-CHECK build of rule_walk (after mk_dag.py + mk_dag2.py): every longest twalk / level the new code
# makes is made again by the old loop, which gives the outputs; the two are compared pin by pin (order, arrival,
# predecessor) and RW_STATS=prefix gets one line per call (prefix.<pid>).  Measurement only, never delivered.
import sys
p = sys.argv[1]; s = open(p).read()
def rep(a, b, n=1):
    global s
    assert s.count(a) == n, (a, s.count(a))
    s = s.replace(a, b)
rep('#include <unistd.h>\n', '''#include <unistd.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
static int rw_fd = -1, rw_on = -1; static long rw_pid = 0;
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
#include <time.h>
static inline int64_t rw_ns(void) { struct timespec t; clock_gettime(CLOCK_THREAD_CPUTIME_ID, &t); return (int64_t)t.tv_sec * 1000000000LL + t.tv_nsec; }
static int rw_why;                       /* level_dag / twalk_dag: 1 cycle, 2 tie */
static int32_t *sv_ord, *sv_plv, *sv_pnd; static int64_t *sv_val; static Py_ssize_t sv_n, sv_cap;
static void sv_save(const int32_t *ord, Py_ssize_t n, const int64_t *v, const int32_t *pl, const int32_t *pd) {
    if (n > sv_cap) { sv_cap = 2 * n; sv_ord = realloc(sv_ord, sv_cap * 4); sv_plv = realloc(sv_plv, sv_cap * 4);
                      sv_pnd = realloc(sv_pnd, sv_cap * 4); sv_val = realloc(sv_val, sv_cap * 8); }
    sv_n = n;
    for (Py_ssize_t i = 0; i < n; i++) { int32_t q = ord[i]; sv_ord[i] = q; sv_val[i] = v[q];
                                         sv_plv[i] = pl ? pl[q] : 0; sv_pnd[i] = pd ? pd[q] : 0; }
}
static long sv_cmp(const int32_t *ord, Py_ssize_t n, const int64_t *v, const int32_t *pl, const int32_t *pd) {
    if (n != sv_n) return 1000000 + (n > sv_n ? n - sv_n : sv_n - n);
    long bad = 0;
    for (Py_ssize_t i = 0; i < n; i++) { int32_t q = ord[i];
        bad += q != sv_ord[i] || v[q] != sv_val[i] || (pl && pl[q] != sv_plv[i]) || (pd && pd[q] != sv_pnd[i]); }
    return bad;
}
''')
# level_dag's reasons
rep('''    if (frontier.n != order.n)
        return 0;                                       /* a cycle */''', '''    if (frontier.n != order.n) {
        rw_why = 1; return 0;                           /* a cycle */
    }''')
rep('''                if (wtie[d])
                    return 0;                           /* a tie: the loop decides it */''', '''                if (wtie[d]) {
                    rw_why = 2; return 0;
                }''')
rep('''    if (tfr.n != tord.n)
        return 0;                           /* a cycle */''', '''    if (tfr.n != tord.n) {
        rw_why = 1; return 0;
    }''')
rep('''        if (!c)
            return 0;                       /* the loop would expand start again */
        tval[sid] = sback;''', '''        if (!c) {
            rw_why = 3; return 0;
        }
        tval[sid] = sback; rw_why = 4;''')
rep('''    if (tord.n > 100000)
        return 0;''', '''    rw_why = 0;
    if (tord.n > 100000) {
        rw_why = 5; return 0;
    }''')
# twalk: the new table is saved, then the loop runs and gives the output
rep('''        if (r == 1)
            goto table;
        S = tw_stamp();                     /* the loop, from scratch */''', '''        if (r == 1) { sv_save(tord.a, tord.n, tval, NULL, NULL); chk = 1; why = rw_why; }
        else why = rw_why;
        S = tw_stamp();                     /* the loop, from scratch */''')
rep('''    uint32_t S = tw_stamp();
    if (longest) {                          /* rule_walk: see twalk_dag() */''', '''    uint32_t S = tw_stamp();
    int chk = 0, why = 0;
    int64_t ck0 = rw_ns(), ckd = 0;
    if (longest) {                          /* rule_walk: see twalk_dag() */''')
rep('''        int r = twalk_dag(E, stops, sid, longest, conf, pf, npf, S);
''', '''        int r = twalk_dag(E, stops, sid, longest, conf, pf, npf, S);
        ckd = rw_ns() - ck0; ck0 = rw_ns();
''')
rep('''table:;
    PyObject *out = PyDict_New();''', '''table:;
    if (longest) { char ln[160]; snprintf(ln, sizeof ln, "T %d %d %ld %ld %ld %ld\\n", chk, why, (long)tord.n, chk ? sv_cmp(tord.a, tord.n, tval, NULL, NULL) : 0L, (long)ckd, (long)(rw_ns() - ck0)); rw_emit(ln); }
    PyObject *out = PyDict_New();''')
# walk: each level the new code makes is saved, then the loop makes it
rep('''            if (longest && !made) {                     /* rule_walk: see level_dag() */
                made = level_dag(R, S, (int32_t)lvl, use_term);
                if (made < 0)
                    goto fail;
                if (!made) {
                    made = -1;                          /* the loop, from the seeds, on a fresh stamp */
                    S = next_stamp();
                    goto again;
                }
                frontier.n = 0;
            }''', '''            if (longest && !made) {                     /* rule_walk: see level_dag() */
                int64_t z0 = rw_ns();
                made = level_dag(R, S, (int32_t)lvl, use_term);
                lckd = rw_ns() - z0;
                if (made < 0)
                    goto fail;
                if (made == 1) { sv_save(order.a, order.n, val, plv, pnd); lchk = 1; lwhy = 0; } else { lchk = 0; lwhy = rw_why; }
                made = -1;                              /* the loop, from the seeds, on a fresh stamp */
                S = next_stamp();
                goto again;
            }''')
rep('''            int made = 0;
          again:''', '''            int made = 0, lchk = 0, lwhy = 0;
            int64_t lckd = 0, lck0 = 0;
          again:''')
rep('''            Py_ssize_t passes = 0;''', '''            lck0 = rw_ns();
            Py_ssize_t passes = 0;''')
rep('''            PyObject *tab = PyDict_New(), *pred = PyDict_New();
            if (!tab || !pred || PyList_Append(out, tab) < 0''', '''            if (longest) { char ln[160]; snprintf(ln, sizeof ln, "L %d %d %ld %ld %ld %ld\\n", lchk, lwhy, (long)order.n, lchk ? sv_cmp(order.a, order.n, val, plv, pnd) : 0L, (long)lckd, (long)(rw_ns() - lck0)); rw_emit(ln); }
            PyObject *tab = PyDict_New(), *pred = PyDict_New();
            if (!tab || !pred || PyList_Append(out, tab) < 0''')
open(p, 'w').write(s)
