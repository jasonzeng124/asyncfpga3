#!/usr/bin/env python3
"""attach_bits.py OUTSPECDIR BITSDIR SHIPDIR... -- research's half of shipping judged bits to the board: each SHIPDIR is
one farm task's OUT (research/tools/suite/ship_bit.sh: ship.txt + K_sS.bit.xz.b64; e.g. `git archive origin/claude/cluster
results/NAME | tar -x`, then results/NAME/*). For each one:
  - the spec it names (ship.txt SPEC, a repo path) must have ship.txt's SDF, and its FASM must be ship.txt's or the
    placeholder 00000000 (then ship.txt's trimmed fasm md5 is written in: the rebuild that made the bits hit the sdf and
    applied every recorded trim, as mk_board_specs.py --fill does after a local rebuild);
  - the text must be the text the task wrote (FILE_MD5: a transport check), it must decode (base64, xz with its CRC64)
    and its configuration payload must be ship.txt's BITCFG (research/tools/suite/bitcfg.py);
  - then BITSDIR/K_sS.bit.xz (binary xz, ~100-220 KB; git stores it as is) and OUTSPECDIR/K_sS.spec = the spec with
    FASM filled, plus BIT=<BITSDIR/K_sS.bit.xz as a repo path> and BITCFG=<md5>, which board_suite.sh programs without a
    rebuild (and board_rebuild.sh checks on its one rebuild sample). SIZES / TRIMS / MLIR stay the spec's repo paths.
--bit-ref git:REF:DIR (first argument; recommended): BIT=git:REF:DIR/K_sS.bit.xz, the bits kept on their own branch (BITSDIR
is that branch's DIR, checked out), so no checkout of claude/research carries them; board_suite.sh reads them by git show.
OUTSPECDIR/SHIPPED.tsv gets one row per route (appended). Nothing is written for a route that fails a check; one line
per route on stdout ("K_sS: ATTACHED ..." / "K_sS: REFUSED (why)"); exit 1 if any was refused."""
import base64
import hashlib
import lzma
import os
import re
import sys

R = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../.."))
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import bitcfg  # noqa: E402


def kv(path):
    d = {}
    for line in open(path):
        if line.startswith("#") or "=" not in line:
            continue
        k, v = line.rstrip("\n").split("=", 1)
        d.setdefault(k, v)
    return d


def main(a):
    ref = None
    if a[:1] == ["--bit-ref"]:   # --bit-ref git:REF:DIR -- BIT= names git:REF:DIR/K_sS.bit.xz (BITSDIR is a checkout of REF's DIR)
        ref, a = a[1].rstrip("/"), a[2:]
    if len(a) < 3:
        print(__doc__); return 2
    out, bits, ships = a[0], a[1], a[2:]
    os.makedirs(out, exist_ok=True); os.makedirs(bits, exist_ok=True)
    bad = 0
    tsv = open(os.path.join(out, "SHIPPED.tsv"), "a")
    for sd in ships:
        st = os.path.join(sd, "ship.txt")
        if not os.path.exists(st):
            print("%s: REFUSED (no ship.txt)" % sd); bad += 1; continue
        s = kv(st)
        name = "%s_s%s" % (s.get("K", "?"), s.get("SEED", "?"))
        why = []
        try:
            spec = os.path.join(R, s["SPEC"])
            sp = kv(spec)
            if sp.get("K") != s["K"] or sp.get("SEED") != s["SEED"]:
                why.append("spec %s is K=%s SEED=%s" % (s["SPEC"], sp.get("K"), sp.get("SEED")))
            if sp.get("SDF") != s["SDF"]:
                why.append("ship.txt sdf %s, the spec's %s" % (s["SDF"], sp.get("SDF")))
            if sp.get("FASM") not in ("00000000", s["FASM"][:8]):
                why.append("ship.txt trimmed fasm %s, the spec's %s" % (s["FASM"][:8], sp.get("FASM")))
            if "BITCFG" in sp:
                why.append("the spec already names BITCFG %s" % sp["BITCFG"])
            txt = open(os.path.join(sd, s["FILE"]), "rb").read()
            if hashlib.md5(txt).hexdigest() != s["FILE_MD5"]:
                why.append("the text's md5 %s is not the task's %s (changed in transport)" % (hashlib.md5(txt).hexdigest(), s["FILE_MD5"]))
            xz = base64.b64decode(b"".join(txt.split()), validate=True)
            f, p = bitcfg.parse(lzma.decompress(xz))
            got = hashlib.md5(p).hexdigest()
            if got != s["BITCFG"]:
                why.append("decoded BITCFG %s, ship.txt's %s" % (got, s["BITCFG"]))
        except Exception as e:  # noqa: BLE001 -- a missing key, file or a decode error is a refusal with its reason
            why.append("%s: %s" % (type(e).__name__, e))
        if why:
            print("%s: REFUSED (%s)" % (name, "; ".join(why))); bad += 1; continue
        bx = os.path.join(bits, name + ".bit.xz")
        open(bx, "wb").write(xz)
        rel = "%s/%s.bit.xz" % (ref, name) if ref else os.path.relpath(os.path.abspath(bx), R)
        lines = open(spec).read().splitlines()
        new = []
        for line in lines:
            if line.startswith("FASM=") and line == "FASM=00000000":
                line = "FASM=%s" % s["FASM"][:8]
            new.append(line)
        new.insert(1, "# shipped bits (attach_bits.py): %s from %s (ship.txt: tree %s, nextpnr %s, prjxray segbits %s; fasm %s)"
                   % (rel, os.path.relpath(os.path.abspath(sd), R) if os.path.abspath(sd).startswith(R) else sd,
                      s.get("TREE", "?")[:10], s.get("NEXTPNR", "?"), s.get("PRJXRAY_SEGBITS", "?"),
                      "filled from the ship's rebuild" if sp.get("FASM") == "00000000" else "= the spec's"))
        new += ["BIT=%s" % rel, "BITCFG=%s" % s["BITCFG"]]
        open(os.path.join(out, name + ".spec"), "w").write("\n".join(new) + "\n")
        tsv.write("\t".join([name, s["SDF"], s["FASM"][:8], s["BITCFG"], str(len(xz)), rel, s["SPEC"], s.get("NEXTPNR", "?")]) + "\n")
        print("%s: ATTACHED %s (%d bytes xz) BITCFG %s" % (name, rel, len(xz), s["BITCFG"]))
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
