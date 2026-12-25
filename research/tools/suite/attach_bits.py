#!/usr/bin/env python3
"""attach_bits.py OUTSPECDIR BITSDIR SHIPDIR... -- research's half of shipping judged bits to the board: each SHIPDIR is
one farm task's OUT (research/tools/suite/ship_bit.sh: ship.txt + K_sS.bit.xz.b64; e.g. `git archive origin/claude/cluster
results/NAME | tar -x`, then results/NAME/*). For each one:
  - the spec it names (ship.txt SPEC, a repo path) must have ship.txt's SDF, and its FASM must be ship.txt's or the
    placeholder 00000000 (then ship.txt's trimmed fasm md5 is written in: the rebuild that made the bits hit the sdf and
    applied every recorded trim, as mk_board_specs.py --fill does after a local rebuild);
  - the text must be the text the task wrote (FILE_MD5: a transport check), it must decode (base64, xz with its CRC64)
    and its configuration payload must be ship.txt's BITCFG (research/tools/suite/bitcfg.py);
  - then BITSDIR/K_sS.bit.xz (binary xz, ~100-220 KB; git stores it as is) and OUTSPECDIR/K_sS.spec (K_sS = the source
    spec's own name, so a route keeps its seed slot when its SEED is a retry's placer seed, e.g. 1004) = the spec with
    FASM filled, plus BIT=<BITSDIR/K_sS.bit.xz as a repo path> and BITCFG=<md5>, which board_suite.sh programs without a
    rebuild (and board_rebuild.sh checks on its one rebuild sample). SIZES / TRIMS / MLIR stay the spec's repo paths.
--bit-ref REF (first argument) names where the board finds the bits, whatever BITSDIR is here (e.g. a staging copy):
  git:REF:DIR  BIT=git:REF:DIR/K_sS.bit.xz, the bits kept on their own branch (BITSDIR is that branch's DIR, checked
               out); board_suite.sh reads them by git show (fetch REF first);
  DIR          a repo-relative directory (no leading /, no ..), BIT=DIR/K_sS.bit.xz: the bits committed in the same tree
               as the specs (2026-12-23: the research session cannot push a second branch; research/data/boardtool/bits/
               ITEM), which board_suite.sh reads from the checkout. BITSDIR is copied to DIR when the item is committed.
Without --bit-ref, BIT= is BITSDIR as a path relative to this checkout.
Each spec also gets NEXTPNR=<sha256/16> (the nextpnr that made the shipped bits, from ship.txt). OUTSPECDIR/SHIPPED.tsv and
BITSDIR/SHIPPED.tsv get one row per route (appended; a header line when new): route, the farm task it came from
(results/REQ/TASK), nextpnr, BITCFG, the .bit.xz file's md5 and bytes, sdf, trimmed fasm, BIT, the source spec, tree.
A route whose spec is already in OUTSPECDIR is refused (no second row). Nothing is written for a route that fails a
check; one line per route on stdout ("K_sS: ATTACHED ..." / "K_sS: REFUSED (why)"); exit 1 if any was refused, 2 on a
usage error (a --bit-ref that is neither git:REF:DIR nor a repo-relative directory)."""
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
    if a[:1] == ["--bit-ref"]:   # --bit-ref git:REF:DIR or a repo-relative DIR -- BIT= names REF/K_sS.bit.xz
        if len(a) < 2:
            print(__doc__); return 2
        ref, a = a[1].rstrip("/"), a[2:]
        if ref.startswith("git:"):
            if len(ref.split(":", 2)) != 3 or not all(ref.split(":", 2)[1:]):
                print("attach_bits: --bit-ref %s is not git:REF:DIR" % ref); return 2
        elif not ref or ref.startswith("/") or ".." in ref.split("/") or ":" in ref:
            print("attach_bits: --bit-ref %s is neither git:REF:DIR nor a repo-relative directory" % ref); return 2
    if len(a) < 3:
        print(__doc__); return 2
    out, bits, ships = a[0], a[1], a[2:]
    os.makedirs(out, exist_ok=True); os.makedirs(bits, exist_ok=True)
    bad = 0
    head = "\t".join(["#route", "source", "nextpnr", "bitcfg", "xz_md5", "xz_bytes", "sdf", "fasm", "bit", "spec", "tree"]) + "\n"
    tsvs = []
    for d in dict.fromkeys([os.path.abspath(out), os.path.abspath(bits)]):
        t = os.path.join(d, "SHIPPED.tsv")
        new = not os.path.exists(t) or os.path.getsize(t) == 0
        tsvs.append(open(t, "a"))
        if new:
            tsvs[-1].write(head)
    for sd in ships:
        st = os.path.join(sd, "ship.txt")
        if not os.path.exists(st):
            print("%s: REFUSED (no ship.txt)" % sd); bad += 1; continue
        s = kv(st)
        # the route's name is its source spec's (K_sS.spec: S is the seed SLOT of the flow's table; the spec's SEED may be
        # a retry's placer seed, e.g. tripfuse/board_cutall/binary_search_s4.spec has SEED=1004), else K_s<SEED>
        base = re.sub(r"\.spec$", "", os.path.basename(s.get("SPEC", "")))
        name = base if re.fullmatch(re.escape(s.get("K", "?")) + r"_s[0-9]+", base) else "%s_s%s" % (s.get("K", "?"), s.get("SEED", "?"))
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
            if os.path.exists(os.path.join(out, name + ".spec")):
                why.append("%s.spec is already in %s" % (name, out))
            if not re.fullmatch(r"[0-9a-f]{16}", s.get("NEXTPNR", "")):
                why.append("ship.txt names no nextpnr sha256/16 (%r)" % s.get("NEXTPNR"))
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
        # the farm task the bits came from: results/REQ/TASK of a claude/cluster extract (no local path in the spec)
        # (2026-12-25, item 80: a task that ships several routes leaves one OUT/K_sS/ per route: results/REQ/TASK/K_sS)
        m = re.search(r"(results/[^/]+/[^/]+)(?:/%s)?/*$" % re.escape(name), os.path.abspath(sd))
        src = m.group(1) if m else (os.path.relpath(os.path.abspath(sd), R) if os.path.abspath(sd).startswith(R) else os.path.basename(os.path.abspath(sd)))
        lines = open(spec).read().splitlines()
        new = []
        for line in lines:
            if line.startswith("FASM=") and line == "FASM=00000000":
                line = "FASM=%s" % s["FASM"][:8]
            new.append(line)
        new.insert(1, "# shipped bits (attach_bits.py): %s from %s (ship.txt: tree %s, nextpnr %s, prjxray segbits %s; fasm %s)"
                   % (rel, src, s.get("TREE", "?")[:10], s.get("NEXTPNR", "?"), s.get("PRJXRAY_SEGBITS", "?"),
                      "filled from the ship's rebuild" if sp.get("FASM") == "00000000" else "= the spec's"))
        new += ["BIT=%s" % rel, "BITCFG=%s" % s["BITCFG"], "NEXTPNR=%s" % s["NEXTPNR"]]
        open(os.path.join(out, name + ".spec"), "w").write("\n".join(new) + "\n")
        row = "\t".join([name, src, s["NEXTPNR"], s["BITCFG"], hashlib.md5(xz).hexdigest(), str(len(xz)), s["SDF"],
                         s["FASM"][:8], rel, s["SPEC"], s.get("TREE", "?")[:10]]) + "\n"
        for t in tsvs:
            t.write(row); t.flush()
        print("%s: ATTACHED %s (%d bytes xz) BITCFG %s" % (name, rel, len(xz), s["BITCFG"]))
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
