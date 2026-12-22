#!/usr/bin/env python3
"""T269 ecount part A: census of rule-E-bound lines in the farm records of flow v30's shipped routes (no builds).

Routes: research/data/speed/gen/suite/routes.tsv (every row, its spec) + research/data/validation/specs/routes.tsv
(val_build_sN/TASK -> research/data/validation/specs/FORM/K_sS.spec), deduplicated by spec.
Build record: the spec's header "(farm results REQ/TASK)" ("part_F/val_build_sN_T" -> val_build_sN/T) under
/tmp/bot/w/cluster/results; local runs (/tmp/bot/lp/...) have no record here and are listed as such.
Shipped state: result.txt it=I (and sdf= checked against the spec's SDF); shipped sizes = auto/sizes_I.vh with the
spec's TRIMS (auto/trim_I.txt) applied.  Lines file: if trims=0, auto/lines_I_C.txt; else the highest-k
auto/lines_ItK_C.txt whose 'size' column equals the shipped sizes on every row (the rule run on the shipped trimmed
route).  C = 0.20 and 0.31 (the flow's two rule bands, chains at 0.20; guard 0.90 / 1.10 = AUTO_GUARD_E).
For each line "bound by E SITE (N ps left)": N is the guarded margin of SITE's row at the PROPOSED length; when
proposed == size it is the shipped route's margin (m = N); when proposed < size, m_est = N + 0.90 * (D_ps - D_new_ps)
(the line's own delay given back on the request leg; an estimate).
Under skew.py's 0.772 / 1.155 at the same band: with m = 0.90 R - 1.10 S (R = t_req - t_c, S = t_sel - t_c),
margin' = 0.772 R - 1.155 S = 1.05 m - 0.173 R.  R is not in the record; R >= the line's own delay D_ps is assumed
(the sized line sits on the request leg past the divergence point), so ub = 1.05 m - 0.173 D_ps is an UPPER bound:
ub < 0 => the row is negative under GUARD_LO / HI at that band.  Under 0.95 / 1.05 (0.0909 R + 0.9545 m) and
1.0 / 1.10 (0.1 R + m) a row with m >= 0 stays >= 0 at the same band.
"""
import csv, glob, os, re, sys

RS = "/tmp/bot/w/research"
FR = "/tmp/bot/w/cluster/results"


def spec_get(p):
    d, head = {}, ""
    for l in open(p):
        if l.startswith("#") and not head:
            head = l
        m = re.match(r"^([A-Z_]+)=(.*)$", l.rstrip("\n"))
        if m and m.group(1) not in d:
            d[m.group(1)] = m.group(2)
    d["_head"] = head
    return d


def farm_dir(head):
    m = re.search(r"farm results ([^):;, ]+)", head)
    lr = re.search(r"local rerun of (\w+)/(\d+)", head)
    if lr:   # the shipped route is a local rerun; try the farm original (the sdf check says whether it is the route)
        p = os.path.join(FR, lr.group(1), lr.group(2))
        return (p if os.path.isdir(p) else None), "farm original %s/%s of a local rerun" % (lr.group(1), lr.group(2))
    if m and re.match(r"(local|farm)/", m.group(1)):   # unroll8's records kept in research/data/unroll8/{local,farm}
        p = os.path.join(RS, "research/data/unroll8", m.group(1))
        return (p if os.path.isdir(p) else None), "research/data/unroll8/" + m.group(1)
    if m and re.match(r"part/\d+$", m.group(1)):     # unroll8's part (farm request u8_v30)
        p = os.path.join(FR, "u8_v30", m.group(1).split("/")[1])
        return (p if os.path.isdir(p) else None), "u8_v30/" + m.group(1).split("/")[1]
    if not m:
        return None, "no farm record (%s)" % (re.search(r"\((local[^)]*)\)", head).group(1)[:80]
                                            if re.search(r"\((local[^)]*)\)", head) else "header names none")
    src = m.group(1)
    mm = re.match(r"part_\w+/(val_build_s\w+?)_(\d+)$", src)
    if mm:
        src = "%s/%s" % (mm.group(1), mm.group(2))
    p = os.path.join(FR, src)
    return (p if os.path.isdir(p) else None), src


def read_vh(p):
    d = {}
    for l in open(p):
        m = re.match(r"`define\s+(\S+)\s+(\d+)", l)
        if m:
            d[m.group(1)] = int(m.group(2))
    return d


def read_lines(p):
    rows = []
    with open(p) as f:
        r = csv.reader(f, delimiter="\t")
        hdr = next(r, None)
        for x in r:
            if len(x) >= 8:
                rows.append({"macro": x[0], "size": int(x[1]), "prop": int(x[2]), "D": int(x[3]), "Dn": int(x[4]),
                             "why": x[7]})
    return rows


def main():
    routes = []   # (key, kernel, seed, form, spec, origin)
    seen = set()
    for l in open(os.path.join(RS, "research/data/speed/gen/suite/routes.tsv")):
        if l.startswith("#") or not l.strip():
            continue
        x = l.rstrip("\n").split("\t")
        sp = x[5]
        if sp in seen:
            continue
        seen.add(sp)
        routes.append((x[2], x[3], x[4], sp, "suite:%s%s" % (x[1], x[0])))
    for l in open(os.path.join(RS, "research/data/validation/specs/routes.tsv")):
        if l.startswith("#") or not l.strip():
            continue
        x = l.rstrip("\n").split("\t")
        sp = "research/data/validation/specs/%s/%s_s%s.spec" % (x[2], x[3], x[4])
        if sp in seen:
            continue
        seen.add(sp)
        routes.append((x[3], x[4], x[2], sp, "val:%s/%s:%s" % (x[0], x[1], x[5])))
    out_r = open(sys.argv[1], "w")
    out_l = open(sys.argv[2], "w")
    out_r.write("kernel\tseed\tform\tspec\tfrom\tfarm\tsdf_check\tit\ttrims\tlines_020\tlines_031\tn_lines\t"
                "n_E_bound_020\tn_E_bound_031\tn_E_routes_lines\tmin_E_left_020\tmin_E_left_031\tn_E_at_size\t"
                "n_E_ub_neg_skewguard\tnote\n")
    out_l.write("kernel\tseed\tform\tband\tmacro\tsize\tproposed\tsite\tps_left\tD_ps\tD_new_ps\tm_shipped_est\t"
                "ub_skewguard_1.05m-0.173D\n")
    for (k, s, fm, sp, origin) in routes:
        if not os.path.exists(os.path.join(RS, sp)):
            out_r.write("\t".join([k, s, fm, sp, origin, "-"] + ["-"] * 13 + ["NO SPEC (not shipped)"]) + "\n")
            continue
        spec = spec_get(os.path.join(RS, sp))
        fd, src = farm_dir(spec["_head"])
        base = [k, s, fm, sp, origin, src or "-"]
        if fd is None:
            out_r.write("\t".join(base + ["-"] * 13 + ["NO RECORD: %s" % src]) + "\n")
            continue
        res = open(os.path.join(fd, "result.txt")).read() if os.path.exists(os.path.join(fd, "result.txt")) else ""
        it = re.search(r"\bit=(\d+)", res)
        sdf = re.search(r"\bsdf=([0-9a-f]{8})", res)
        trims = re.search(r"\btrims=(\d+)", res)
        sdfc = ("match" if sdf and sdf.group(1) == spec.get("SDF") else
                "MISMATCH %s vs spec %s" % (sdf.group(1) if sdf else "-", spec.get("SDF")))
        note = []
        if not it:
            out_r.write("\t".join(base + [sdfc] + ["-"] * 12 + ["no it= in result.txt"]) + "\n")
            continue
        i = it.group(1)
        A = os.path.join(fd, "auto")
        # the auto dir that built the shipped route: the one whose log names the spec's SDF (x4 forms: REQ/TASK/u4/auto)
        want = spec.get("SDF", "")
        cand = [A] + sorted(glob.glob(os.path.join(fd, "*", "auto")))
        hit = [a for a in cand if os.path.exists(os.path.join(a, "log.txt")) and want in open(os.path.join(a, "log.txt")).read()]
        if hit and hit[0] != A:
            A = hit[0]
            note.append("auto dir %s" % os.path.relpath(A, fd))
        if hit:
            its = re.findall(r"^final it (\d+) (?:untrimmed )?\S+ %s " % want, open(os.path.join(A, "log.txt")).read(), re.M)
            if its and its[-1] != i:
                note.append("it from log %s (result.txt it=%s)" % (its[-1], i))
                i = its[-1]
        else:
            note.append("NO auto log names sdf %s" % want)
        ship = read_vh(os.path.join(A, "sizes_%s.vh" % i)) if os.path.exists(os.path.join(A, "sizes_%s.vh" % i)) else {}
        tr = {}
        trf = spec.get("TRIMS", "-")
        if trf not in ("-", ""):
            for l in open(os.path.join(RS, trf)):
                if "=" in l:
                    a, b = l.strip().split("=")
                    tr[a] = int(b)
        ship.update(tr)
        chosen = {}
        for c in ("0.20", "0.31"):
            if not tr:
                p = os.path.join(A, "lines_%s_%s.txt" % (i, c))
                chosen[c] = p if os.path.exists(p) else None
            else:
                cands = sorted(glob.glob(os.path.join(A, "lines_%st*_%s.txt" % (i, c))),
                               key=lambda q: int(re.search(r"t(\d+)_", os.path.basename(q)).group(1)))
                ok = [q for q in cands if all(ship.get(r["macro"], r["size"]) == r["size"] for r in read_lines(q))]
                chosen[c] = ok[-1] if ok else None
                if not ok:
                    note.append("no lines_%st*_%s matches the trimmed sizes" % (i, c))
            if chosen[c]:
                rows = read_lines(chosen[c])
                bad = [r["macro"] for r in rows if r["macro"] in ship and ship[r["macro"]] != r["size"]]
                if bad:
                    note.append("%s: %d size(s) differ from shipped" % (os.path.basename(chosen[c]), len(bad)))
        nE = {}
        minleft = {}
        nat = 0
        nub = 0
        emac = set()
        nlines = 0
        for c in ("0.20", "0.31"):
            nE[c] = 0
            minleft[c] = None
            if not chosen[c]:
                continue
            rows = read_lines(chosen[c])
            nlines = max(nlines, len(rows))
            for r in rows:
                m = re.match(r"bound by E (\S+) \((-?\d+) ps left\)", r["why"])
                if not m:
                    continue
                nE[c] += 1
                emac.add(r["macro"])
                left = int(m.group(2))
                minleft[c] = left if minleft[c] is None else min(minleft[c], left)
                if r["prop"] >= r["size"]:
                    mest = left
                    nat += 1
                else:
                    mest = left + 0.90 * (r["D"] - r["Dn"])
                ub = 1.05 * mest - 0.173 * r["D"]
                if ub < 0:
                    nub += 1
                out_l.write("\t".join(map(str, [k, s, fm, c, r["macro"], r["size"], r["prop"], m.group(1), left, r["D"],
                                                 r["Dn"], int(round(mest)), int(round(ub))])) + "\n")
        out_r.write("\t".join(base + [sdfc, i, trims.group(1) if trims else "?",
                                      os.path.basename(chosen["0.20"]) if chosen["0.20"] else "-",
                                      os.path.basename(chosen["0.31"]) if chosen["0.31"] else "-", str(nlines),
                                      str(nE["0.20"]), str(nE["0.31"]), str(len(emac)),
                                      str(minleft["0.20"]) if minleft["0.20"] is not None else "-",
                                      str(minleft["0.31"]) if minleft["0.31"] is not None else "-",
                                      str(nat), str(nub), "; ".join(note) or "-"]) + "\n")


if __name__ == "__main__":
    main()
