import re, sys, zlib
d = open(sys.argv[1], 'rb').read()
pat = sys.argv[2].encode()
n = 0
for m in re.finditer(rb'stream\r?\n', d):
    s = m.end(); e = d.find(b'endstream', s)
    try: t = zlib.decompress(d[s:e])
    except Exception: continue
    n += 1
    # text pieces inside (...) Tj / TJ
    txt = b''.join(re.findall(rb'\(((?:[^()\\]|\\.)*)\)', t))
    if pat in txt: print(n, txt[:3000])
print("streams", n)
