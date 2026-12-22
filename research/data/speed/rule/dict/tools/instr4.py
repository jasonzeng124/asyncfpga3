# instr4.py TREE (profiling only, after instr2.py): one line per rows_for() call in _walkc.c -- which path it took
# (found / watched skip / took the parent's / cloned / fresh), the scan, rows re-read, lists replaced, full rebuild
# and why, and thread ns of pick_base / clone / sync.  Lines "RF ..." go to $RD_STATS.<pid>.
import sys
T = sys.argv[1]
p = T + "/cells/verify/_walkc.c"; s = open(p).read()
def rep(a, b, n=1):
    global s
    c = s.count(a)
    assert c == n, (a[:90], c)
    s = s.replace(a, b)
rep('''static long rd_small, rd_pmiss;''', '''static long rd_small, rd_pmiss;
static long rf_scan, rf_full, rf_why, rf_reread, rf_repl, rf_sameobj, rf_pos;
static int64_t rf_tns(void) { struct timespec t; clock_gettime(CLOCK_THREAD_CPUTIME_ID, &t); return (int64_t)t.tv_sec * 1000000000LL + t.tv_nsec; }''')
rep('''static int rows_sync_scan(Rows *R, PyObject *D, PyObject *feed, PyObject *fsrc)
{
    int full = R->bad;''', '''static int rows_sync_scan(Rows *R, PyObject *D, PyObject *feed, PyObject *fsrc)
{
    rf_scan++;
    int full = R->bad; if (full) rf_why |= 1;''')
rep('''        int eq = R->feed ? PyObject_RichCompareBool(R->feed, feed, Py_EQ) : 0;
        if (eq < 0)
            return -1;
        if (!eq)
            full = 1;''', '''        int eq = R->feed ? PyObject_RichCompareBool(R->feed, feed, Py_EQ) : 0;
        if (eq < 0)
            return -1;
        if (!eq) { full = 1; rf_why |= 2; }''')
rep('''        int eq = R->fsrc ? PyObject_RichCompareBool(R->fsrc, fsrc, Py_EQ) : 0;
        if (eq < 0)
            return -1;
        if (!eq)
            full = 1;''', '''        int eq = R->fsrc ? PyObject_RichCompareBool(R->fsrc, fsrc, Py_EQ) : 0;
        if (eq < 0)
            return -1;
        if (!eq) { full = 1; rf_why |= 4; }''')
rep('''    if (!full && PyDict_GET_SIZE(D) != R->nk)
        full = 1;''', '''    if (!full && PyDict_GET_SIZE(D) != R->nk) { full = 1; rf_why |= 8; }''')
rep('''            if (i >= R->nk || k != R->key[i]) { full = 1; break; }
            if (v != R->lst[i]) {
                int same = row_same(R, i, v);''', '''            if (i >= R->nk || k != R->key[i]) { full = 1; rf_why |= 16; rf_pos = i; break; }
            if (v == R->lst[i]) rf_sameobj++;
            if (v != R->lst[i]) {
                int same = row_same(R, i, v);
                if (same) rf_repl++; else rf_reread++;''')
rep('''        if (!full && R->A.n > 4 * R->built + 65536)
            full = 1;                                   /* re-read rows have piled up: compact */''', '''        if (!full && R->A.n > 4 * R->built + 65536) {
            full = 1; rf_why |= 32; }                   /* re-read rows have piled up: compact */''')
rep('''    if (full)
        return rows_build(R, D);
    return 0;
}''', '''    if (full) { rf_full++;
        return rows_build(R, D); }
    return 0;
}''')
rep('''static Rows *rows_for(PyObject *D, PyObject *feed, PyObject *fsrc)
{
    Rows *R = NULL;
    long me = (long)getpid();
    for (int i = 0; i < NROWS; i++)
        if (rows[i].d == D) { R = &rows[i]; break; }
    if (!R) {
        Rows *base = pick_base(D);''', '''static Rows *rows_for(PyObject *D, PyObject *feed, PyObject *fsrc)
{
    Rows *R = NULL;
    long me = (long)getpid();
    int64_t rf_t0 = rf_tns(), rf_tp = 0, rf_tc = 0; int rf_path = 0; /* 1 found, 2 took parent's, 3 cloned own, 4 fresh */
    rf_scan = rf_full = rf_why = rf_reread = rf_repl = rf_sameobj = 0; rf_pos = -1;
    for (int i = 0; i < NROWS; i++)
        if (rows[i].d == D) { R = &rows[i]; break; }
    if (R) rf_path = 1;
    if (!R) {
        Rows *base = pick_base(D);
        rf_tp = rf_tns() - rf_t0;''')
rep('''            R = base;                                    /* the parent's: rows_sync re-reads only what differs */
            R->leak = 1;''', '''            R = base;                                    /* the parent's: rows_sync re-reads only what differs */
            R->leak = 1; rf_path = 2;''')
rep('''            R = victim;
            if (base) {
                if (rows_clone(R, base) < 0)             /* rows_free(R) first: the parent's are let go */
                    return NULL;
            }''', '''            R = victim;
            if (base) { rf_path = 3; int64_t z = rf_tns();
                if (rows_clone(R, base) < 0)             /* rows_free(R) first: the parent's are let go */
                    return NULL;
                rf_tc = rf_tns() - z;
            }''')
rep('''            else {
                rows_free(R);
                R->bad = 1;                              /* forces the full read */
            }''', '''            else { rf_path = 4;
                rows_free(R);
                R->bad = 1;                              /* forces the full read */
            }''')
rep('''    R->used = ++tick;
    if (rows_sync(R, D, feed, fsrc) < 0)
        return NULL;
    return R;''', '''    R->used = ++tick;
    int64_t rf_ts = rf_tns();
    if (rows_sync(R, D, feed, fsrc) < 0)
        return NULL;
    { int64_t z = rf_tns(); char ln[512];
      snprintf(ln, sizeof ln, "RF %d %ld %ld %ld %ld %ld %ld %ld %ld %lld %lld %lld %lld %ld %d\\n", rf_path, (long)PyDict_GET_SIZE(D), rf_scan, rf_full, rf_why,
               rf_reread, rf_repl, rf_sameobj, rf_pos, (long long)rf_tp, (long long)rf_tc, (long long)(z - rf_ts), (long long)(z - rf_t0), (long)(R - rows), R->watched);
      rd_emit(ln); }
    return R;''')
open(p, "w").write(s)
print("ok")
