#!/usr/bin/env python3
"""Read every needed results file from origin/claude/cluster via git cat-file --batch into one pickle (no checkout)."""
import subprocess, pickle, sys
REPO = "/tmp/bot/repo"
paths = [l.rstrip("\n") for l in open("/tmp/bot/speed/search/req.txt")]
p = subprocess.Popen(["git", "-C", REPO, "cat-file", "--batch"], stdin=subprocess.PIPE, stdout=subprocess.PIPE)
inp = ("\n".join(paths) + "\n").encode()
import threading
t = threading.Thread(target=lambda: (p.stdin.write(inp), p.stdin.close())); t.start()
out = {}
for spec in paths:
    hdr = p.stdout.readline().decode().split()
    if hdr[-1] == "missing":
        out[spec.split(":", 1)[1]] = None; continue
    n = int(hdr[2]); data = p.stdout.read(n); p.stdout.read(1)
    out[spec.split(":", 1)[1]] = data.decode(errors="replace")
t.join(); p.wait()
sha = subprocess.check_output(["git", "-C", REPO, "rev-parse", "origin/claude/cluster"]).decode().strip()
pickle.dump({"sha": sha, "files": out}, open("/tmp/bot/speed/search/raw.pkl", "wb"))
print(len(out), "files from", sha)
