#!/usr/bin/env python3
"""fetch2.py REQ_TXT OUT_PKL [REPO] -- research/data/speed/search/fetch.py with its paths as arguments: read every
REF:path listed in REQ_TXT with one `git cat-file --batch` into a pickle {"sha": REF, "files": {path: text|None}}."""
import subprocess, pickle, sys, threading
req, outp = sys.argv[1], sys.argv[2]
REPO = sys.argv[3] if len(sys.argv) > 3 else "/tmp/bot/repo"
paths = [l.rstrip("\n") for l in open(req) if l.strip()]
p = subprocess.Popen(["git", "-C", REPO, "cat-file", "--batch"], stdin=subprocess.PIPE, stdout=subprocess.PIPE)
inp = ("\n".join(paths) + "\n").encode()
t = threading.Thread(target=lambda: (p.stdin.write(inp), p.stdin.close())); t.start()
out = {}
for spec in paths:
    hdr = p.stdout.readline().decode().split()
    if hdr[-1] == "missing":
        out[spec.split(":", 1)[1]] = None; continue
    n = int(hdr[2]); data = p.stdout.read(n); p.stdout.read(1)
    out[spec.split(":", 1)[1]] = data.decode(errors="replace")
t.join(); p.wait()
pickle.dump({"sha": paths[0].split(":", 1)[0], "files": out}, open(outp, "wb"))
print(len(out), "files from", paths[0].split(":", 1)[0])
