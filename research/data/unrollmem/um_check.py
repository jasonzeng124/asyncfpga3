import subprocess,re,collections,math,sys,os
R='/tmp/bot/repo'
ctl={}
for l in open(R+'/research/data/unrollmem/control_v20.txt'):
    m=re.search(r'^(\S+) (\d) .*lat=(\d+)',l)
    if m: ctl[(m[1],m[2])]=int(m[3])
FAST={('fir','3'),('fir','4'),('stencil_2d','3'),('stencil_2d','4'),('sumi3_mem','3'),('test_flatten_array','4'),('share_test_2','3'),('share_test_2','4'),('vector_rescale','3'),('vector_rescale','4')}|{('sobel',s) for s in '1234'}|{('video_filter',s) for s in '1234'}
SLOW={('if_loop_1','3'),('if_loop_1','4'),('if_loop_2','3'),('if_loop_2','4')}
rows=collections.defaultdict(dict); allr=[]; bad=[]; pred=[]
for part in 'ab':
  for t in range(1,41):
    out=subprocess.run(['git','-C',R,'show',f'origin/claude/cluster:results/suite13t_s5a_v21um_{part}/{t}/result.txt'],capture_output=True,text=True).stdout.splitlines()
    loc=f'{R}/research/data/unrollmem/results_local/{part}{t}/result.txt'   # farm failures rerun at the part's commit
    if not out and os.path.exists(loc): out=open(loc).read().splitlines()
    if not out: continue
    l=out[0]; m=re.search(r'^(\S+) (\d) status=(\S+)',l)
    if not m: continue
    k,s,st=m[1],m[2],m[3]
    if st!='PASS' or 'rule=clean' not in l: bad.append(f"{k} s{s} {st} {(re.search(r'rule=\S+',l) or [''])[0]}"); rows[k][s]=None; continue
    v=int(re.search(r'lat_call_sum_ns=(\d+)',l)[1]); c=ctl[(k,s)]; d=(v/c-1)*100; rows[k][s]=(v,c,d); allr.append(v/c)
    if (k,s) in FAST or (k,s) in SLOW:
        want='faster' if (k,s) in FAST else 'slower'; ok=(d<0)==(want=='faster'); pred.append(f"{k} s{s} {d:+.1f} predicted {want}: {'HOLDS' if ok else 'FAILS'}")
for k in sorted(rows):
    ds=[x[2] for x in rows[k].values() if x]
    print("%-20s %s  mean %s"%(k," ".join(f"s{s} {rows[k][s][2]:+.1f}" if rows[k][s] else f"s{s} BAD" for s in sorted(rows[k])), "%+.1f"%(sum(ds)/len(ds)) if ds else "-"))
print('geomean %+.1f over %d pairs'%((math.exp(sum(map(math.log,allr))/len(allr))-1)*100,len(allr)))
print('not PASS/clean:',bad)
print("\n".join(pred))
