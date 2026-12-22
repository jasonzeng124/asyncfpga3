#!/usr/bin/env python3
"""pinvals_wt.py ROOT: the pin38.sh values (PIN38_DYN38 = tree id of research/tools/dyn38, PIN38_GEN = pin38_gen) of the
WORKING files under ROOT, without writing any git object (git hash-object without -w; the tree object is hashed here).
Check: run on a tree whose files equal a commit, it must print that commit's values (pin38.sh --show)."""
import hashlib, os, subprocess, sys
root = sys.argv[1]
def blob(p):
    return subprocess.run(["git", "hash-object", "--no-filters", p], capture_output=True, text=True, check=True).stdout.strip()
def tree(d):
    ents = []
    for n in os.listdir(d):
        p = os.path.join(d, n)
        if os.path.isdir(p):
            ents.append((n + "/", b"40000 " + n.encode() + b"\0" + bytes.fromhex(tree(p))))
        else:
            mode = b"100755" if os.stat(p).st_mode & 0o100 else b"100644"
            ents.append((n, mode + b" " + n.encode() + b"\0" + bytes.fromhex(blob(p))))
    body = b"".join(e for _, e in sorted(ents, key=lambda x: x[0].encode()))
    return hashlib.sha1(b"tree %d\0" % len(body) + body).hexdigest()
files = "research/data/speed/gen/gen_sim.py research/data/speed/gen/netparse.py research/data/speed/gen/ext.py research/data/speed/gen/rt.c research/data/speed/gen/rt_ext.c research/data/speed/gen/bench.c research/data/speed/gen/bench_dyn.c research/tools/eventgraph/gensim.sh research/data/speed/gen/annot_gate.py".split()
gen = hashlib.sha1("".join(blob(os.path.join(root, f)) + "\n" for f in files).encode()).hexdigest()[:16]
print("PIN38_DYN38=%s PIN38_GEN=%s" % (tree(os.path.join(root, "research/tools/dyn38")), gen))
