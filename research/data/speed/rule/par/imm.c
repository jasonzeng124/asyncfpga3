#define PY_SSIZE_T_CLEAN
#include <Python.h>
/* immortalize(objs): every object of the list and everything reachable from it through tp_traverse gets the
   immortal reference count (3.12: Py_INCREF / Py_DECREF then never write the object's header), so a forked child
   that only reads them takes no copy-on-write fault for its reference counting. -> number of objects marked. */
typedef struct { PyObject **v; Py_ssize_t n, cap; } stk;
static int push(stk *s, PyObject *o) {
    if (s->n == s->cap) { Py_ssize_t c = s->cap ? 2 * s->cap : 1 << 16; PyObject **nv = PyMem_RawRealloc(s->v, c * sizeof(PyObject *)); if (!nv) return -1; s->v = nv; s->cap = c; }
    s->v[s->n++] = o; return 0;
}
static Py_ssize_t marked;
static int visit(PyObject *o, void *arg) {
    if (o == NULL || _Py_IsImmortal(o)) return 0;
    o->ob_refcnt = _Py_IMMORTAL_REFCNT; marked++;
    if (Py_TYPE(o)->tp_traverse != NULL) return push((stk *)arg, o);
    return 0;
}
static PyObject *immortalize(PyObject *self, PyObject *args) {
    PyObject *lst; if (!PyArg_ParseTuple(args, "O!", &PyList_Type, &lst)) return NULL;
    stk s = {0}; marked = 0;
    for (Py_ssize_t i = 0; i < PyList_GET_SIZE(lst); i++) visit(PyList_GET_ITEM(lst, i), &s);
    while (s.n) { PyObject *o = s.v[--s.n]; traverseproc t = Py_TYPE(o)->tp_traverse; if (t && t(o, visit, &s) < 0) { PyMem_RawFree(s.v); return PyErr_NoMemory(); } }
    PyMem_RawFree(s.v);
    return PyLong_FromSsize_t(marked);
}
static PyMethodDef m[] = {{"immortalize", immortalize, METH_VARARGS, NULL}, {NULL, NULL, 0, NULL}};
static struct PyModuleDef md = {PyModuleDef_HEAD_INIT, "imm", NULL, -1, m};
PyMODINIT_FUNC PyInit_imm(void) { return PyModule_Create(&md); }
