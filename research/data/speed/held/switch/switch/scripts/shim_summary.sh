#!/bin/bash
# shim_summary.sh -- every vvp / iverilog call the PATH shims logged, per evidence run: count, and the distinct (tool, calling
# script) pairs (the first script in the caller chain that is not compile_slot.sh / bash -c / time / env).
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_switch
for run in gen:"switched bench_gate draws (6)" edge:"vedge.sh task 45 (switched)" misc:"negctl + 2 refusals (switched)" dyn_gen:"Dynamatic gls38 + sweep38, switched arm" vbuild:"vbuild.sh task 65 (switched)" dg:"dg_task.sh a 136 at the switched tree" vvp:"the vvp ARM's draws (base bench_gate.sh: the control)" dyn_vvp:"Dynamatic, the vvp ARM (base gls38 / sweep38)"; do
  f=$WD/shim/${run%%:*}.log; n=$(cat $f 2>/dev/null | wc -l)
  echo "== ${run#*:}: $n calls$([ -f $f ] || echo ' (no call: the log was never created)')"
  [ -f $f ] && python3 - "$f" <<'PY'
import sys, re, collections
c = collections.Counter()
for l in open(sys.argv[1]):
    m = re.match(r'\S+ (\S+) cwd=\S+ args=(.*?) chain=(.*)', l.rstrip('\n'))
    if not m: continue
    tool, args, chain = m.groups()
    who = '?'
    for a in chain.split(' <- ')[1:]:
        a = a.strip()
        if not a: continue
        toks = a.split()
        prog = next((t for t in toks if re.search(r'\.(sh|py)$', t)), None)
        if prog and not prog.endswith('compile_slot.sh'):
            who = prog.replace('/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_switch/wt/', ''); break
    what = 'gate.vvp (SDF annotation gate)' if 'gate' in args and 'tb_gate' in args or args.startswith('gate.vvp') else args.split()[0 if tool == 'vvp' else -1][:60]
    if tool == 'iverilog':
        o = re.search(r'-o (\S+)', args); what = '-o ' + (o.group(1).split('/')[-1] if o else '?')
    c[(tool, who, what)] += 1
for (t, w, x), n in sorted(c.items()):
    print('  %3d  %-8s %-55s %s' % (n, t, w, x))
PY
done
