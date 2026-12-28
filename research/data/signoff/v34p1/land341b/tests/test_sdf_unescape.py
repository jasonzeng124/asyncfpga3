#!/usr/bin/env python3
"""test_sdf_unescape.py TREE ROUTE OUT -- land341b's check of synth11's sdf_unescape.patch (v34.1b part): TREE's
cells/gls/fid/xray_delay.py and fasm2net.py on a routed-file-cache route (ROUTE = an unpacked $SHARED/rcache entry: hw/,
r/), outputs in OUT. The cells whose nextpnr name holds a backslash (the bench harness's `$flatten\\bridge_i.$lt$` /
`$ge$` comparators: 80 LUT halves + 12 CARRY4 on every shipped route; abc9 names kernel cells this way) must get
prjxray's arcs like every other cell:
  X  xray.sdf: no IOPATH of such a cell may keep nextpnr's single nominal value (a:a:a); their INTERCONNECTs are counted
     too (information: plain cells also keep a:a:a on some inputs, e.g. A6 tied high and 0-ps site-internal arcs);
  F  fasm.sdf (fasm2net --ps7 --bit --names --sdf xray.sdf, as build_ps.sh "bit"): every such LUT / CARRY4 BEL has a
     CELL entry, and no inter-slice input arc into such a LUT BEL is 0 ps (a real route is never 0).
HEAD (s.replace("\\\\", "") deletes the escaped backslash too: the name no longer matches the routed JSON) FAILS X and F.
Patched PASS. NEG: a mutant tree whose un-escape does nothing (every escaped name misses) must FAIL.
Prints the counts and TEST PASS / TEST FAIL; exit 0 only on PASS."""
import glob, json, os, re, subprocess, sys
TREE, RT, OUT = (os.path.abspath(a) for a in sys.argv[1:4])
os.makedirs(OUT, exist_ok=True)
TC = os.environ.get("TC", os.path.expanduser("~/dev2/lib/fpgatoolchain"))
env = dict(os.environ, PYTHONPATH=os.environ.get("PYTHONPATH", TC + "/openxc7-src/prjxray"), PYTHONDONTWRITEBYTECODE="1")
D = os.path.basename(glob.glob(RT + "/hw/*_bench_gen.sdf")[0])[:-4]
J = RT + "/hw/%s_routed.json" % D
X = OUT + "/xray.sdf"
r = subprocess.run([sys.executable, TREE + "/cells/gls/fid/xray_delay.py", "--routed", J, "--sdf", RT + "/hw/%s.sdf" % D,
                    "--out", X], env=env, capture_output=True, text=True)
if r.returncode != 0:
    print("xray_delay.py rc %d: %s" % (r.returncode, r.stderr[-300:])); print("TEST FAIL"); sys.exit(1)
r = subprocess.run([sys.executable, TREE + "/cells/gls/fid/fasm2net.py", "--ps7", "--bit", RT + "/hw/%s.bit" % D, "--out",
                    OUT + "/f2n", "--names", J, "--sdf", X], env=env, capture_output=True, text=True)
if r.returncode != 0:
    print("fasm2net.py rc %d: %s" % (r.returncode, r.stderr[-300:])); print("TEST FAIL"); sys.exit(1)

unesc = lambda s: re.sub(r"\\(.)", r"\1", s)      # the SDF escape, read correctly (independent of the tree under test)
d = json.load(open(J))
cells = {cn: c for m in d["modules"].values() for cn, c in m["cells"].items()}
BS = {cn for cn in cells if "\\" in cn}
bel = {cn: c.get("attributes", {}).get("NEXTPNR_BEL", "") for cn, c in cells.items()}
TRI = re.compile(r"\((-?\d+):(-?\d+):(-?\d+)\)")

def nominal(line):
    m = TRI.search(line)
    return m is not None and m.group(1) == m.group(2) == m.group(3)

# X: xray.sdf
xn = xt = pn = pt = 0          # IOPATH lines: of backslash cells / of other cells (nominal, total)
cn = ct = qn = qt = 0          # INTERCONNECT lines into them / into other cells (non-zero nominal, total)
inst = None
for ln in open(X):
    m = re.search(r"\(INSTANCE\s+(\S*?)\)", ln)
    if m:
        inst = unesc(m.group(1)); continue
    if "(IOPATH" in ln:
        if inst in BS: xt += 1; xn += nominal(ln)
        else: pt += 1; pn += nominal(ln)
    elif "(INTERCONNECT" in ln:
        dst = ln.split()[2]
        cell = unesc(dst.rsplit("/", 1)[0])
        nz = nominal(ln) and not TRI.search(ln).group(1) == "0"
        if cell in BS: ct += 1; cn += nz
        else: qt += 1; qn += nz
# F: fasm.sdf
F = open(OUT + "/f2n/fasm.sdf").read()
finst = set(re.findall(r"\(INSTANCE (\S+)\)", F))
bsbel = {bel[c]: c for c in BS if bel[c]}
lut = {b for b in bsbel if re.search(r"/[A-D][56]LUT$", b)}
car = {b for b in bsbel if b.endswith("/CARRY4")}
lut6 = {b for b in lut if b.endswith("6LUT")}
noent = sorted(b for b in lut6 | car if b not in finst)
zero = tot = 0
for m in re.finditer(r"\(INTERCONNECT (\S+)/(\w+) (SLICE_X\d+Y\d+)/([A-D]6LUT)/(A[1-6]) \((\d+):(\d+):(\d+)\)", F):
    b = m.group(3) + "/" + m.group(4)
    if b not in lut6 or not m.group(1).startswith("SLICE_") or m.group(1).split("/")[0] == m.group(3):
        continue
    tot += 1; zero += m.group(8) == "0"
print("route %s: %d cells with a backslash name (%d LUT BELs, %d 6LUT, %d CARRY4)" % (D, len(BS), len(lut), len(lut6), len(car)))
print("X xray.sdf: their IOPATHs %d, nominal (a:a:a) %d | other cells' IOPATHs %d, nominal %d" % (xt, xn, pt, pn))
print("  (info) INTERCONNECTs into them %d, non-zero nominal %d | into other cells %d, non-zero nominal %d" % (ct, cn, qt, qn))
print("F fasm.sdf: their 6LUT + CARRY4 BELs without a CELL entry %d of %d; inter-slice input arcs into their 6LUTs %d, 0 ps %d"
      % (len(noent), len(lut6 | car), tot, zero))
ok = len(BS) > 0 and xt > 0 and xn == 0 and not noent and tot > 0 and zero == 0
print("TEST PASS" if ok else "TEST FAIL")
sys.exit(0 if ok else 1)
