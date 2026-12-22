# mk_nc.py FILE nc1|nc2 -- negative controls of rule_walk's twalk_dag (applied after mk_dag.py):
#   nc1: +1 ps on every arrival the new path makes, the start's aside (a value defect);
#   nc2: the table in Kahn's (topological) order instead of breadth-first order (an order defect: the one thing the
#        loop's order of work decides in tighten.walk's table; a `>` / `>=` flip cannot change a longest value);
#   nc2b: the table in reversed breadth-first order (the start last): a larger order defect.
import sys
p, v = sys.argv[1], sys.argv[2]; s = open(p).read()
a = '''        tval[sid] = sback;
    }
    return 1;
}'''
assert s.count(a) == 1
if v == 'nc1':
    b = a.replace('    return 1;\n}', '    for (Py_ssize_t i = 1; i < tord.n; i++)          /* NEGATIVE CONTROL nc1 */\n        tval[tord.a[i]] += 1;\n    return 1;\n}')
elif v == 'nc2':
    b = a.replace('    return 1;\n}', '    for (Py_ssize_t i = 0; i < tord.n; i++)          /* NEGATIVE CONTROL nc2 */\n        tord.a[i] = tfr.a[i];\n    return 1;\n}')
else:
    b = a.replace('    return 1;\n}', '    for (Py_ssize_t i = 0; i < tord.n / 2; i++) {    /* NEGATIVE CONTROL nc2b */\n        int32_t x = tord.a[i]; tord.a[i] = tord.a[tord.n - 1 - i]; tord.a[tord.n - 1 - i] = x;\n    }\n    return 1;\n}')
s = s.replace(a, b); open(p, 'w').write(s)
