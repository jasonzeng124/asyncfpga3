#!/usr/bin/env python3
"""tree_id.py COMMIT DIR FILE... -- the git tree id DIR would have at COMMIT with each FILE (a path under DIR, relative to the
repository root) replaced by the working tree's content; nothing is written to the object store (blob ids from
`git hash-object` without -w; the tree objects hashed here). Only files directly in DIR or its subdirectories that already
exist at COMMIT."""
import hashlib, subprocess, sys
commit, d, files = sys.argv[1], sys.argv[2].rstrip('/'), sys.argv[3:]
def raw(spec): return subprocess.run(['git', 'cat-file', 'tree', spec], capture_output=True, check=True).stdout
def blob(path): return bytes.fromhex(subprocess.run(['git', 'hash-object', path], capture_output=True, check=True, text=True).stdout.strip())
def tree(path):
    data, out, i = raw('%s:%s' % (commit, path)), b'', 0
    while i < len(data):
        sp = data.index(b' ', i); nul = data.index(b'\0', sp)
        mode, name, sha = data[i:sp], data[sp + 1:nul].decode(), data[nul + 1:nul + 21]
        sub = path + '/' + name
        if mode == b'40000' and any(f.startswith(sub + '/') for f in files): sha = tree(sub)
        elif sub in files: sha = blob(sub)
        out += mode + b' ' + name.encode() + b'\0' + sha; i = nul + 21
    return hashlib.sha1(b'tree %d\0' % len(out) + out).digest()
print(tree(d).hex())
