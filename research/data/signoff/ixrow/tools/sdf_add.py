#!/usr/bin/env python3
"""sdf_add.py IN.sdf OUT.sdf DST_RX EXCL_SRC_RX ADD_PS -- the data-side NEG as an SDF edit: every INTERCONNECT whose
(unescaped) destination matches DST_RX and whose source does NOT match EXCL_SRC_RX gets ADD_PS added to each delay
number.  Everything else is copied byte for byte.  Prints the count (exit 1 if none)."""
import re, sys

RE_IC = re.compile(r"^(\s*\(INTERCONNECT\s+)(\S+)\s+(\S+)(.*)$")
RE_NUM = re.compile(r"\((-?\d+(?:\.\d+)?)(?::(-?\d+(?:\.\d+)?))?(?::(-?\d+(?:\.\d+)?))?\)")


def main():
    src, dst, rx_d, rx_x, add = sys.argv[1], sys.argv[2], re.compile(sys.argv[3]), re.compile(sys.argv[4]), int(sys.argv[5])
    n = 0
    with open(src) as fi, open(dst, "w") as fo:
        for ln in fi:
            m = RE_IC.match(ln)
            if m and rx_d.search(m.group(3).replace("\\", "")) and not rx_x.search(m.group(2).replace("\\", "")):
                tail = RE_NUM.sub(lambda q: "(" + ":".join(str(int(round(float(v)) + add)) for v in q.groups()
                                                          if v is not None) + ")", m.group(4))
                ln = m.group(1) + m.group(2) + " " + m.group(3) + tail + "\n"
                n += 1
            fo.write(ln)
    print("sdf_add: %d INTERCONNECT arc(s) +%d ps (dst ~ %s, src !~ %s)" % (n, add, sys.argv[3], sys.argv[4]))
    sys.exit(0 if n else 1)


if __name__ == "__main__":
    main()
