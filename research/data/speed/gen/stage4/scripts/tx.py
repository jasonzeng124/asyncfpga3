import json,sys
p=sys.argv[1]; a=int(sys.argv[2]); b=int(sys.argv[3])
steps=[]
for line in open(p):
    try: o=json.loads(line)
    except: continue
    m=o.get('message') or {}
    c=m.get('content')
    if isinstance(c,str): steps.append((o.get('type'),'text',c)); continue
    if not isinstance(c,list): continue
    for x in c:
        t=x.get('type')
        if t=='text': steps.append((o.get('type'),'text',x['text']))
        elif t=='tool_use': steps.append((o.get('type'),'use',json.dumps(x.get('input'))))
        elif t=='tool_result':
            cc=x.get('content')
            if isinstance(cc,list): cc=' '.join(y.get('text','') for y in cc if isinstance(y,dict))
            steps.append((o.get('type'),'res',str(cc)))
n=len(steps)
print('TOTAL',n)
for i,(r,k,s) in enumerate(steps[a if a>=0 else n+a: b if b>0 else n]):
    lim=300 if k=='res' else 400
    print(f'[{(a if a>=0 else n+a)+i}] {r}/{k}: {s[:lim]}')
