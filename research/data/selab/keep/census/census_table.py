#!/usr/bin/env python3
"""census_table.py: the suite kernels' SHIPPED forms (37 headline from research/data/headline38/ours_u8m.tsv = flow v32's base,
binary_search x2 per flow v33; the validation kernels from research/data/validation/table/ours_val.tsv) against the census
(census_raw.tsv: per fixture head==off, on==off, converted / refused headers, init links)."""
import sys, collections
W = "/tmp/bot/tmp/wt_selab"
raw = {}
for l in open(sys.argv[1]):
    f = l.rstrip("\n").split("\t")
    raw[f[0]] = f
def tag(k, form, val):
    t = {"x2": "frontend", "x4": "frontend_u4", "u4": "frontend_u4", "u8": "frontend_u8", "p8": "frontend_p8"}[form]
    return ("val_" if val else "") + t + "_" + k
def ships(path):
    d = collections.defaultdict(list)
    for i, l in enumerate(open(path)):
        if i == 0:
            continue
        f = l.rstrip("\n").split("\t")
        d[f[3]].append(f[17])
    return d
h = ships(W + "/research/data/headline38/ours_u8m.tsv")
v = ships(W + "/research/data/validation/table/ours_val.tsv")
print("# kernel\tset\tshipped forms (s1-s4)\tform\tcensus fixture\tcompiles\thead==off\ton==off\tconverted\trefused\tinit_links")
nchg = collections.Counter()
for group, d, val in (("h", h, False), ("v", v, True)):
    for k in sorted(d):
        forms = d[k]
        for form in sorted(set(forms)):
            t = tag(k, form, val)
            if val and t not in raw:
                t2 = tag(k, form, False)
                t = t2 if t2 in raw else t
            r = raw.get(t)
            if r is None:
                print(f"{k}\t{group}\t{' '.join(forms)}\t{form}\t{t}\tNO-FIXTURE\t-\t-\t-\t-\t-"); continue
            print(f"{k}\t{group}\t{' '.join(forms)}\t{form}\t{t}\t" + "\t".join(r[1:8]))
            if r[1] == "yes":
                nchg[(group, r[3] == "no")] += forms.count(form)
print(f"# shipped (kernel, seed) routes whose netlist the knob changes: headline {nchg[('h', True)]} of "
      f"{nchg[('h', True)] + nchg[('h', False)]}, validation {nchg[('v', True)]} of {nchg[('v', True)] + nchg[('v', False)]}")
