import re,sys
def inv(path):
    t=open(path).read()
    muls=[]
    for m in re.finditer(r'= (?:handshake\.)?muli ([^\n]*)', t):
        ty=re.findall(r'<i(\d+)>', m.group(1))
        muls.append(ty[-1] if ty else '?')
    mems=re.findall(r'mem_controller\[%\w+ : memref<(\d+)xi(\d+)>\]', t)
    lsq=len(re.findall(r'\blsq\b', t))
    return muls, mems, lsq
for p in sys.argv[1:]:
    try:
        m,me,l=inv(p)
    except FileNotFoundError:
        print(p,'MISSING'); continue
    print(p, 'muls', ','.join(m) or '-', 'mems', ','.join('%sx%s'%x for x in me) or '-', 'lsq', l)
