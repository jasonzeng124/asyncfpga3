# decompress every FlateDecode stream of a PDF and print the text-showing operators near a search term
import re, sys, zlib
data = open(sys.argv[1], "rb").read()
term = sys.argv[2]
out = []
for m in re.finditer(rb"stream\r?\n", data):
    s = m.end(); e = data.find(b"endstream", s)
    try:
        d = zlib.decompress(data[s:e])
    except Exception:
        continue
    # collect literal strings in TJ/Tj
    txt = b"".join(re.findall(rb"\(((?:\\.|[^\\)])*)\)", d)).decode("latin-1")
    if term in txt:
        out.append(txt)
for t in out:
    i = t.find(term)
    print(t[max(0, i - 1500): i + 2500]); print("=====")
