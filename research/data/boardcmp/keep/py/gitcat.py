"""batch reader of git blobs: show(ref, path) -> text or None (git cat-file --batch)"""
import subprocess
REPO = "/tmp/bot/repo"
class Cat:
    def __init__(self):
        self.p = subprocess.Popen(["git", "-C", REPO, "cat-file", "--batch"], stdin=subprocess.PIPE, stdout=subprocess.PIPE)
    def show(self, ref, path):
        self.p.stdin.write(f"{ref}:{path}\n".encode()); self.p.stdin.flush()
        hdr = self.p.stdout.readline().decode()
        if hdr.endswith("missing\n") or not hdr.strip():
            return None
        n = int(hdr.split()[2])
        data = self.p.stdout.read(n); self.p.stdout.read(1)
        return data.decode(errors="replace")
def ls_tree(ref, path, recursive=True):
    a = ["git", "-C", REPO, "ls-tree", "--name-only"] + (["-r"] if recursive else []) + [ref, path]
    return subprocess.run(a, capture_output=True, text=True).stdout.split("\n")[:-1]
