# shim_summary.py LOG...: every vvp / iverilog call the PATH shims logged, by (tool, calling script, what)
import sys, re, collections
for f in sys.argv[1:]:
    c = collections.Counter(); n = 0
    for l in open(f):
        m = re.match(r'\S+ (\S+) cwd=(\S+) args=(.*?) chain=(.*)', l.rstrip('\n'))
        if not m: continue
        n += 1; tool, cwd, args, chain = m.groups(); who = '?'
        for a in chain.split(' <- ')[1:]:
            prog = next((t for t in a.split() if re.search(r'\.(sh|py)$', t)), None)
            if prog and not prog.endswith('compile_slot.sh'):
                who = re.sub(r'.*?/(research|cells)/', r'\1/', prog); break
        if tool == 'iverilog':
            o = re.search(r'-o (\S+)', args); what = '-o ' + (o.group(1).split('/')[-1] if o else '?')
        else:
            a = [x for x in args.split() if x != '-n']; what = a[0].split('/')[-1] if a else '?'
        c[(tool, who, what)] += 1
    print('== %s: %d calls' % (f.split('/out/')[-1], n))
    for (t, w, x), k in sorted(c.items()):
        print('  %3d  %-8s %-42s %s' % (k, t, w, x))
