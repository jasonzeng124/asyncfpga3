#!/usr/bin/env python3
"""mk_hist.py RESULTS_DIR > hist.tsv -- farm run seconds of BUILD tasks (a body that sizes and judges one route: suite_one.sh /
suite_x4.sh via the flow's build or A/B bodies) per (kernel, form), from origin/claude/cluster's results/*/status.txt and each
task's task.txt first line (git archive of those two files only).  Re-time / edge / kwin / re-judge / Dynamatic requests are
not builds and are left out (names below).  form: x2 / u4 / u8 / p8 for a one-form task; 'step' for suite_x4.sh's per-kernel
step (x2 then every other form in one task: its time is the SUM over the kernel's forms).  Columns:
  kernel form seconds state exit cores request task nextpnr
TIMEOUT rows carry the limit they hit (a lower bound)."""
import os
import re
import sys

D = sys.argv[1]
SKIP = re.compile(r"^(gensuite|kwin|rj_|dyn|val_dyn|val_edge|edge|u8edge|vdyn|fm_c|np_np|judge|ctl|ship_|board|reaudit|re_|retime|kw_|"
                   r"corner|race|draw|gls|trace|sta|sim|hold|bench|gen|ckpt|edn|xray|so_neg|neg|mpe|fid|prof|time_|dsta)")
R1 = re.compile(r"\bkernel (\S+) seed (\d+)(?: set (\w))?(?: arm \S+)?(?: form (\S+))?")
FORM = {"x2": "x2", "u4": "u4", "x4": "u4", "u8": "u8", "x8": "u8", "p8": "p8", "step": "step", "main": "step"}
print("kernel\tform\tseconds\tstate\texit\tcores\trequest\ttask\tnextpnr")
for q in sorted(os.listdir(D)):
    if SKIP.match(q):
        continue
    sp = os.path.join(D, q, "status.txt")
    if not os.path.isfile(sp):
        continue
    st = open(sp).read()
    m = re.search(r"^tasks .*?(\d+) cores", st, re.M)
    cores = m.group(1) if m else "?"
    m = re.search(r"(\d+) min each", st)
    lim = int(m.group(1)) * 60 if m else None
    for l in st.splitlines():
        f = l.split()
        if len(f) < 5 or not f[0].isdigit():
            continue
        t, state, ex, secs = f[0], f[1], f[3], f[4]
        tp = os.path.join(D, q, t, "task.txt")
        if not os.path.isfile(tp):
            continue
        first = open(tp).readline()
        m = R1.search(first)
        if not m:
            continue
        k, s, setn, form = m.group(1), m.group(2), m.group(3), m.group(4)
        if " form " not in first and "suite_x4" in first:
            form = "step"
        if form is None:   # older bodies name the form in words
            if re.search(r"arm x4\b|x4 fixture|FE_UNROLL_N=4\b", first): form = "u4"
            elif re.search(r"arm x8\b|x8 fixture|FE_UNROLL_N=8\b", first): form = "u8"
            elif re.search(r"K = 8 predicated|FE_PRED_K=8\b|arm p8\b", first): form = "p8"
            elif re.search(r"FE_UNROLL_MEMOK|unrolled fixture|FE_UNROLL_N=2\b", first): continue
        if form is None:
            form = "step" if (setn == "h" or "suite_x4" in first) else "x2"
        form = FORM.get(form)
        if form is None:
            continue
        np_ = re.search(r"nextpnr ([0-9a-f]{16})", first)
        if not secs.isdigit():
            continue
        if state.startswith("TIMEOUT") and lim:
            secs = str(max(int(secs), lim))
        print("%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s" % (k, form, secs, state, ex, cores, q, t, np_.group(1) if np_ else "-"))
