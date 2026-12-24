#!/usr/bin/env python3
"""collect_hold.py [--requests DIR] [--src FILE] [--results DIR] [--src-requests DIR] [--rerun NAME]... [--a21-from REQ]...
   REQDIR... > cols
-- the hold3 re-route of the 4.2 picks' held-out routes (dynbuf_hold3*, research/data/dynhold/README.md; helper dynpack
2026-12-24), one row per route, beside its a21 row.  Run from the top of a checkout.

Mapping: supersede.py on the REQDIRs (--requests: where their request files are; a packed request's r<row>/ dirs are
routes rows, identity checked; declared reruns with --rerun), so every row is ONE (routes file, row) of the hold wave.
Its a21 row: research/data/dynhold/<wave>_src.tsv (--src; hold_rows.py) names the source routes file and row of the
same (kernel, seed, form, front); the a21 result is read from --results/<request>/<row>/result.txt of every request
whose RT= is that routes file (--src-requests) and whose result carries this tree's dynsta set: exactly one, else the
a21 columns read 'pending' (none) or the step stops (two: an original and a rerun -- name the request whose result
counts with --a21-from).
Columns (collect_cols.py's names where they exist, so kernel_table.py's readers take it): kernel seed form front env
status reason nextpnr hold hold_exact_ps hold_nfail_exact hold_crpr_ps sta_meas sta_so_slow sta_so_crpr_u fasm_md5
npsdf_md5 gls_at_p gls_at_neg ctl_neg ctl_flip sample hfix_before hfix_after hfix_detours hfix_nets hfix_mhz hfix_s
hfix_failed_tries hfix_given_up hfix_pass2 pick portb dir, then a21_status a21_hold a21_hold_exact_ps a21_sta_so_slow
a21_sta_so_crpr_u a21_fasm_md5 a21_npsdf_md5 a21_dir, then hold_ab (a21 -> hold3: PASS->PASS, FAIL->PASS, ...; '-' if
either is not status OK) so_slow_ratio so_crpr_u_ratio (hold3 / a21) same_fasm (yes / no / -).
stderr: the counts (FAIL->PASS, PASS->FAIL, status, ratio range).  Exit 0 = written; 1 = supersede.py failed, a row of
another wave, or an ambiguous a21 row."""
import argparse
import collections
import glob
import hashlib
import os
import re
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ap = argparse.ArgumentParser()
ap.add_argument("reqdirs", nargs="+")
ap.add_argument("--requests", default="research/cluster/requests")
ap.add_argument("--src", default="research/data/dynhold/hold3_src.tsv")
ap.add_argument("--results", default="results")
ap.add_argument("--src-requests", default="research/cluster/requests")
ap.add_argument("--patches", default="research/data/static/patches/dynsta")
ap.add_argument("--rerun", action="append", default=[])
ap.add_argument("--a21-from", action="append", default=[])
a = ap.parse_args()


def die(m):
    sys.stderr.write("collect_hold.py: %s\n" % m)
    sys.exit(1)


def kv(p):
    t = open(p).read().strip()
    return dict(re.findall(r"(\w+)=(\S+)", t.splitlines()[-1] if t else ""))


psf = sorted(f for f in os.listdir(a.patches) if f.endswith(".patch"))
PMD5 = hashlib.md5(b"".join(open(os.path.join(a.patches, f), "rb").read() for f in psf)).hexdigest()[:12]
p = subprocess.run([sys.executable, os.path.join(HERE, "supersede.py"), "--requests", a.requests]
                   + sum((["--rerun", x] for x in a.rerun), []) + a.reqdirs, stdout=subprocess.PIPE, universal_newlines=True)
if p.returncode:
    die("supersede.py exit %d" % p.returncode)
L = [l.rstrip("\n").split("\t") for l in open(a.src) if l.strip()]
src = {tuple(r[:4]): dict(zip(L[0], r)) for r in L[1:]}
rq_of = collections.defaultdict(list)
for q in sorted(glob.glob(os.path.join(a.src_requests, "*.sh"))):
    m = re.search(r"^RT=([^;\s]+)", open(q).read(), re.M)
    if m:
        rq_of[m.group(1)].append(os.path.basename(q)[:-3])
HF = ("hfix_before", "hfix_after", "hfix_detours", "hfix_nets", "hfix_mhz", "hfix_s", "hfix_failed_tries", "hfix_given_up", "hfix_pass2")
COLS = ("status", "reason", "nextpnr", "hold", "hold_exact_ps", "hold_nfail_exact", "hold_crpr_ps", "sta_meas", "sta_so_slow",
        "sta_so_crpr_u", "fasm_md5", "npsdf_md5", "gls_at_p", "gls_at_neg", "ctl_neg", "ctl_flip", "sample") + HF
A21 = ("status", "hold", "hold_exact_ps", "sta_so_slow", "sta_so_crpr_u", "fasm_md5", "npsdf_md5")
out, cnt, rat = [], collections.Counter(), []
fnum = lambda x: float(x) if re.match(r"^-?[\d.]+$", x or "") else None  # noqa: E731
for td in p.stdout.split():
    rp = os.path.join(td, "result.txt")
    d = kv(rp) if os.path.exists(rp) else {"status": "NO-RESULT"}
    if "kernel" not in d:   # a FLOW-FAILED before the body named its route: supersede.py took its identity from the row
        d["reason"] = d.get("reason", "-")
    key = (d.get("kernel"), d.get("seed"), d.get("form"), d.get("front"))
    s = src.get(key)
    if s is None:
        if d["status"] in ("NO-RESULT",) or d.get("kernel") is None:
            cnt["no identity: " + d["status"]] += 1
            continue
        die("%s: %s is no row of %s" % (td, "/".join(map(str, key)), a.src))
    have = []
    for q in rq_of.get(s["src_routes"], []):
        ap_ = os.path.join(a.results, q, s["src_row"], "result.txt")
        if os.path.exists(ap_):
            x = kv(ap_)
            if x.get("patches") == PMD5:
                if (x.get("kernel"), x.get("seed"), x.get("form"), x.get("front")) != key:
                    die("%s names another route than %s" % (ap_, "/".join(key)))
                have.append((ap_, x, q))
    if len(have) > 1:
        hv = [h for h in have if h[2] in a.a21_from]
        if len(hv) != 1:
            die("%s: two a21 results (%s): name the request whose result counts (--a21-from)" % ("/".join(key), ", ".join(h[0] for h in have)))
        have = hv
    ad, adir = (have[0][1], os.path.dirname(have[0][0])) if have else ({c: "pending" for c in A21}, "-")
    ok2 = d.get("status") == "OK" and ad.get("status") == "OK"
    hab = "%s->%s" % (ad.get("hold", "-"), d.get("hold", "-")) if ok2 else "-"
    r1 = r2 = "-"
    if ok2 and fnum(d.get("sta_so_slow")) and fnum(ad.get("sta_so_slow")):
        r1 = "%.4f" % (fnum(d["sta_so_slow"]) / fnum(ad["sta_so_slow"]))
        rat.append(float(r1))
    if ok2 and fnum(d.get("sta_so_crpr_u")) and fnum(ad.get("sta_so_crpr_u")):
        r2 = "%.4f" % (fnum(d["sta_so_crpr_u"]) / fnum(ad["sta_so_crpr_u"]))
    sf = ("yes" if d.get("fasm_md5") == ad.get("fasm_md5") else "no") if ok2 else "-"
    cnt["status " + d.get("status", "?")] += 1
    if hab != "-":
        cnt[hab] += 1
    out.append([str(x) for x in key] + [s["env"]] + [d.get(c, "-") for c in COLS] + [s["pick"], s["portb"], td]
               + [ad.get(c, "-") for c in A21] + [adir, hab, r1, r2, sf])
print("\t".join(("kernel", "seed", "form", "front", "env") + COLS + ("pick", "portb", "dir") + tuple("a21_" + c for c in A21)
                + ("a21_dir", "hold_ab", "so_slow_ratio", "so_crpr_u_ratio", "same_fasm")))
for r in sorted(out, key=lambda r: (r[0], r[3], int(r[1]) if r[1].isdigit() else 0)):
    print("\t".join(r))
sys.stderr.write("collect_hold.py: %d rows; %s; sta_so_slow hold3/a21 %s\n" % (
    len(out), ", ".join("%s %d" % kv_ for kv_ in sorted(cnt.items())),
    ("min %.4f max %.4f, %d of %d exactly 1.0000" % (min(rat), max(rat), sum(1 for x in rat if x == 1.0), len(rat))) if rat else "-"))
