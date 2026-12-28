import collections, hashlib, glob, os, statistics as st
rows = collections.defaultdict(list)
for l in open('ab/results.txt'):
    if l.startswith('#') or l.startswith('lane'): continue
    f = l.split()
    rows[(f[0], f[1])].append(f)
NPNR = {'mem_gather':'a18 8eb763d9512916cd','x2_branchloop':'a18 8eb763d9512916cd','x4_countloop':'a18 8eb763d9512916cd',
        'x4_fold64':'a18 8eb763d9512916cd','x4_quadrec':'a18 8eb763d9512916cd','x4_varshift':'a18 8eb763d9512916cd',
        'mem_test_memory_10':'a21 e5015ac1c00ecc25','x2_loop_path':'a21 e5015ac1c00ecc25','x8_varshift':'a21 e5015ac1c00ecc25'}
print("route | nextpnr | FASM MB | prod frames = textx = antlr | payload textx = antlr | textX CPU s | antlr CPU s (n=3 mean, range) | cut")
tot_t = tot_a = 0
for r in sorted({k[0] for k in rows}):
    t = rows[(r,'textx')]; a = rows[(r,'antlr')]
    if not t or not a: continue
    fasm = glob.glob(f'routes/{r}/*_bench_gen.fasm')[0]
    prodf = glob.glob(f'routes/{r}/*_bench_gen.frames')
    prod = hashlib.md5(open(prodf[0],'rb').read()).hexdigest()[:16] if prodf else 'none'
    fr = {x[3] for x in t+a}; pay = {x[4] for x in t+a}
    cpu = lambda x: float(x[5])+float(x[6])+float(x[9])+float(x[10])
    tc = [cpu(x) for x in t]; ac = [cpu(x) for x in a]
    tot_t += st.mean(tc); tot_a += st.mean(ac)
    print(f"{r} | {NPNR.get(r,'?')} | {os.path.getsize(fasm)/1e6:.2f} | {('SAME' if fr=={prod} else 'DIFF '+str(fr)+' prod '+prod) if prod!='none' else ('no prod; textx=antlr SAME' if len(fr)==1 else 'DIFF '+str(fr))} | {'SAME' if len(pay)==1 else 'DIFF'} | {st.mean(tc):.1f} | {st.mean(ac):.2f} ({min(ac):.2f}-{max(ac):.2f}) | {100*(1-st.mean(ac)/st.mean(tc)):.0f}%")
print(f"sum over routes: textX {tot_t:.1f} s, antlr {tot_a:.1f} s, cut {100*(1-tot_a/tot_t):.0f}%")
