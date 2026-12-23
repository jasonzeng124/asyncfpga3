#!/usr/bin/env python3
"""sdf_scale.py IN.sdf OUT.sdf INST_REGEX FACTOR -- the NEG's "shortened request line" as an SDF edit: every IOPATH of
an instance whose (unescaped) name matches INST_REGEX, and every INTERCONNECT INTO such an instance, has each delay
number multiplied by FACTOR (rounded).  Everything else is copied byte for byte.  Prints the counts."""
import re, sys

RE_INST = re.compile(r"\(INSTANCE\s+(\S*?)\)")
RE_IC = re.compile(r"^(\s*\(INTERCONNECT\s+)(\S+)\s+(\S+)(.*)$")
RE_NUM = re.compile(r"\((-?\d+(?:\.\d+)?)(?::(-?\d+(?:\.\d+)?))?(?::(-?\d+(?:\.\d+)?))?\)")


def unesc(s):
    return s.replace("\\", "")


def scale_triples(text, f):
    def g(m):
        vals = [v for v in m.groups() if v is not None]
        out = [str(int(round(float(v) * f))) for v in vals]
        return "(" + ":".join(out) + ")"
    return RE_NUM.sub(g, text)


def main():
    src, dst, rx, f = sys.argv[1], sys.argv[2], re.compile(sys.argv[3]), float(sys.argv[4])
    cur, n_io, n_ic = None, 0, 0
    with open(src) as fi, open(dst, "w") as fo:
        for ln in fi:
            m = RE_INST.search(ln)
            if m:
                cur = unesc(m.group(1))
            mi = RE_IC.match(ln)
            if mi:
                d_inst = unesc(mi.group(3)).rsplit("/", 1)[0]
                if rx.search(d_inst):
                    ln = mi.group(1) + mi.group(2) + " " + mi.group(3) + scale_triples(mi.group(4), f) + "\n"
                    n_ic += 1
            elif "(IOPATH" in ln and cur is not None and rx.search(cur):
                head, _, tail = ln.partition("(IOPATH")
                parts = tail.split(None, 2)          # in-pin, out-pin, rest
                if len(parts) == 3:
                    ln = head + "(IOPATH " + parts[0] + " " + parts[1] + " " + scale_triples(parts[2], f)
                    if not ln.endswith("\n"):
                        ln += "\n"
                    n_io += 1
            fo.write(ln)
    print("sdf_scale: %d IOPATH, %d INTERCONNECT arcs scaled by %g (instances ~ %s)" % (n_io, n_ic, f, sys.argv[3]))
    if n_io == 0:
        sys.exit("sdf_scale: no instance matched")


if __name__ == "__main__":
    main()
