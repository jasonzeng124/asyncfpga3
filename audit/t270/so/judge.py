import sys,collections
rows=[l.split() for l in open(sys.argv[1]) if l.strip()]
cnt=collections.Counter(); chg=[]; armd=[]; a111=[]; ref=[]; af=[]
for r in rows:
    f=r[0]; d={}
    for x in r[1:]:
        k,*v=x.split(':')
        if k.endswith('AUTOFAIL') or v==[]: d[k]='AUTOFAIL'; continue
        d[k]=v
    if any(v=='AUTOFAIL' for v in d.values()) or any(k.endswith('AUTOFAIL') for k in d): af.append(f); continue
    m=lambda t,fm: d[t+'.'+fm][0]
    allfail=all(m(t,fm)=='FAIL' for t in ['BASE','ARM','LAND','HEAD'] for fm in ['nt','hm'])
    if allfail: cnt['fail-all']+=1; continue
    for fm in ['nt','hm']:
        if m('LAND',fm)!=m('HEAD',fm): a111.append((f,fm,m('LAND',fm),m('HEAD',fm)))
        if m('ARM',fm)!=m('HEAD',fm): armd.append((f,fm,m('ARM',fm),m('HEAD',fm)))
    if any(m('BASE',fm)!=m('HEAD',fm) for fm in ['nt','hm']): chg.append((f,m('BASE','nt'),m('HEAD','nt'),m('HEAD','hm'),d['HEAD.nt'][1]))
    if any(int(d[t+'.'+fm][2][3:])>0 for t in ['LAND','HEAD','ARM'] for fm in ['nt','hm']): ref.append(f)
    cnt['compared']+=1
print('rows',len(rows),dict(cnt),'autofail',len(af))
print('A111 (LAND vs HEAD) differences:',len(a111)); [print('  ',x) for x in a111]
print('ARM vs HEAD differences:',len(armd)); [print('  ',x) for x in armd]
print('BASE->HEAD changed:',len(chg)); [print('  ',x) for x in chg]
print('refusal lines in any tree:',ref)
print('autofail:',af[:10])
