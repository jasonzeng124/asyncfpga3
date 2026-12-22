# mk_selfcheck.py FILE: a self-check build of rule_dict's _walkc.c (checking only; not for landing).
# RDC_CHECK=prefix: after every rows_for() sync that scanned (a graph seen anew, or changed), every row of the kept
#   graph is compared with a fresh read of its dict's row (read_row: the pin ids, weights, feedback flags, in order)
#   and its key / list identity; one line "SC path nk rows bad_rows text_rows" per scan to prefix.<pid>.
# RDC_NC=1: negative control -- a row the sync accepted because an arc's pin matched by TEXT (same_pin, not the same
#   object) gets +1 ps on its first kept arc.  RDC_NC=2: such a row's kept arcs are put in reverse order (the order the
#   walk relaxes them in: a tie-break flip).
import sys
p = sys.argv[1]; s = open(p).read()
def rep(a, b, n=1):
    global s
    c = s.count(a)
    assert c == n, (a[:90], c)
    s = s.replace(a, b)
rep('#include <unistd.h>\n', '''#include <unistd.h>
#include <stdio.h>
#include <stdlib.h>
#include <fcntl.h>
static long sp_text;                     /* rows_sync_scan: arcs of the row just compared that matched by text */
static int sc_nc = -1, sc_on = -1, sc_fd = -1; static long sc_pid;
static void sc_emit(const char *line) {
    if (sc_on < 0) sc_on = getenv("RDC_CHECK") != NULL;
    if (!sc_on) return;
    long p = (long)getpid();
    if (sc_fd < 0 || p != sc_pid) {
        char fn[4096]; snprintf(fn, sizeof fn, "%s.%ld", getenv("RDC_CHECK"), p);
        sc_fd = open(fn, O_WRONLY | O_CREAT | O_APPEND, 0644); sc_pid = p;
    }
    if (sc_fd >= 0) { ssize_t r = write(sc_fd, line, strlen(line)); (void)r; }
}
static long sc_scan, sc_textrows;
''')
rep('''    if (n != PyUnicode_GET_LENGTH(nm) || PyUnicode_KIND(d) != PyUnicode_KIND(nm))
        return 0;
    return memcmp(PyUnicode_DATA(d), PyUnicode_DATA(nm), (size_t)n * PyUnicode_KIND(d)) == 0;''',
'''    if (n != PyUnicode_GET_LENGTH(nm) || PyUnicode_KIND(d) != PyUnicode_KIND(nm))
        return 0;
    int eq = memcmp(PyUnicode_DATA(d), PyUnicode_DATA(nm), (size_t)n * PyUnicode_KIND(d)) == 0;
    if (eq) sp_text++;
    return eq;''')
rep('''static int rows_sync_scan(Rows *R, PyObject *D, PyObject *feed, PyObject *fsrc)
{
    int full = R->bad;''', '''static int rows_sync_scan(Rows *R, PyObject *D, PyObject *feed, PyObject *fsrc)
{
    sc_scan++;
    if (sc_nc < 0) { const char *e = getenv("RDC_NC"); sc_nc = e ? atoi(e) : 0; }
    int full = R->bad;''')
rep('''            if (v != R->lst[i]) {
                int same = row_same(R, i, v);''', '''            if (v != R->lst[i]) {
                sp_text = 0;
                int same = row_same(R, i, v);
                if (same && sp_text) {
                    sc_textrows++;
                    int32_t id0 = R->kid[i], o0 = R->off[id0], c0 = R->cnt[id0];
                    if (sc_nc == 1 && c0 >= 1)
                        R->A.w[o0] += 1;
                    if (sc_nc == 2 && c0 >= 2)
                        for (int32_t x = 0, y = c0 - 1; x < y; x++, y--) {
                            int32_t td = R->A.dst[o0 + x]; R->A.dst[o0 + x] = R->A.dst[o0 + y]; R->A.dst[o0 + y] = td;
                            int64_t tw = R->A.w[o0 + x]; R->A.w[o0 + x] = R->A.w[o0 + y]; R->A.w[o0 + y] = tw;
                            uint8_t tf = R->A.fb[o0 + x]; R->A.fb[o0 + x] = R->A.fb[o0 + y]; R->A.fb[o0 + y] = tf;
                        }
                }''')
# the check itself, after the sync in rows_for
rep('''    R->used = ++tick;
    if (rows_sync(R, D, feed, fsrc) < 0)
        return NULL;
    return R;''', '''    R->used = ++tick;
    sc_scan = 0; sc_textrows = 0;
    if (rows_sync(R, D, feed, fsrc) < 0)
        return NULL;
    if (sc_scan && !R->bad && getenv("RDC_CHECK")) {
        Arcs T = {0};
        long nrow = 0, bad = 0;
        Py_ssize_t pos = 0, i = 0;
        PyObject *k, *v;
        while (PyDict_Next(D, &pos, &k, &v)) {
            int32_t off = 0, cnt = 0;
            T.n = 0;
            int r = read_row(&T, k, v, R->feed, R->fsrc, &off, &cnt);
            if (r < 0)
                return NULL;
            int32_t id = node_id(k);
            if (id < 0)
                return NULL;
            int b = r != 0 || i >= R->nk || R->key[i] != k || R->lst[i] != v || R->kid[i] != id || id >= R->ocap
                    || R->cnt[id] != cnt;
            for (int32_t a = 0; !b && a < cnt; a++)
                b = R->A.dst[R->off[id] + a] != T.dst[a] || R->A.w[R->off[id] + a] != T.w[a]
                    || R->A.fb[R->off[id] + a] != T.fb[a];
            bad += b; nrow++; i++;
        }
        if (i != R->nk)
            bad++;
        PyMem_Free(T.dst); PyMem_Free(T.w); PyMem_Free(T.fb);
        char ln[256];
        snprintf(ln, sizeof ln, "SC %ld %ld %ld %ld\\n", (long)PyDict_GET_SIZE(D), nrow, bad, sc_textrows);
        sc_emit(ln);
    }
    return R;''')

# binc: after every binc_sync, each storage node's kept input arcs vs a fresh read of binc.get(node) ("BC nstops bad")
rep('''    if (binc_sync(binc, feed, fsrc, changed) < 0)
        return NULL;''', '''    if (binc_sync(binc, feed, fsrc, changed) < 0)
        return NULL;
    if (!b_bad && getenv("RDC_CHECK")) {
        Arcs T = {0};
        long bad = 0;
        for (Py_ssize_t i = 0; i < stop_ids.n; i++) {
            PyObject *name = PyList_GET_ITEM(names, stop_ids.a[i]);
            PyObject *Lr = PyDict_GetItemWithError(binc, name);
            if (!Lr && PyErr_Occurred())
                return NULL;
            int32_t off = 0, cnt = 0;
            T.n = 0;
            int r = Lr ? read_row(&T, name, Lr, feed, fsrc, &off, &cnt) : 0;
            if (r < 0)
                return NULL;
            int b = r != 0 || i >= b_valid || b_cnt[i] != cnt || b_lst[i] != Lr;
            for (int32_t a = 0; !b && a < cnt; a++)
                b = BA.dst[b_off[i] + a] != T.dst[a] || BA.w[b_off[i] + a] != T.w[a] || BA.fb[b_off[i] + a] != T.fb[a];
            bad += b;
        }
        PyMem_Free(T.dst); PyMem_Free(T.w); PyMem_Free(T.fb);
        char ln[128];
        snprintf(ln, sizeof ln, "BC %ld %ld %d\\n", (long)stop_ids.n, bad, (int)(sb - sbs));
        sc_emit(ln);
    }''')
open(p, "w").write(s)
print("ok")
