# mk_rowsame.py FILE: _walkc.c's row_same() compares a destination pin by its text when it is not the very object
# names[] keeps (the step-1 change of rule_dict.patch; used to make the profile build's copy too)
import sys
p = sys.argv[1]; s = open(p).read()
a = '''/* row i's arcs as kept == the arcs of list v (same pins, same weights, in order)? */
static int row_same(Rows *R, Py_ssize_t i, PyObject *v)'''
b = '''/* `d` (an arc's pin as a row holds it) is the pin `nm` (names' entry for the kept arc): the same object, or an exact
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
static int row_same(Rows *R, Py_ssize_t i, PyObject *v)'''
assert s.count(a) == 1
s = s.replace(a, b)
a = '''        if (d != PyList_GET_ITEM(names, R->A.dst[a]) || !PyLong_CheckExact(w))
            return 0;'''
assert s.count(a) == 1
s = s.replace(a, '''        if (!same_pin(d, PyList_GET_ITEM(names, R->A.dst[a])) || !PyLong_CheckExact(w))
            return 0;''')
open(p, "w").write(s)
print("ok")
