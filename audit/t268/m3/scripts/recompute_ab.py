#!/usr/bin/env python3
"""Recompute mt_ab ratios from the raw farm records (no use of research's judge).
Arm/ctl tasks: results/mt_ab/<t>/result.txt + task.txt; controls: the v30 build task named in each
research/data/validation/specs/x2/<K>_s<S>.spec header (parsed here, not taken from control_v30.tsv)."""
import re, sys, math, os
R = sys.argv[1]      # cluster results dir
V = sys.argv[2]      # research checkout
def kv(line):
    return dict(m.groups() for m in re.finditer(r'(\w+)=(\S+)', line))
def first_status_line(p):
    for l in open(p):
        if 'status=' in l: return l.strip()
rows = []; per = {}
for t in range(1, 11):
    d = f"{R}/mt_ab/{t}"
    head = open(f"{d}/task.txt").readline()
    m = re.match(r'mt_ab task (\d+): kernel (\S+) seed (\d+) set (\S+) arm (\S+)', head)
    K, S, arm = m.group(2), int(m.group(3)), m.group(5)
    r = kv(first_status_line(f"{d}/result.txt"))
    spec = open(f"{V}/research/data/validation/specs/x2/{K}_s{S}.spec").readline()
    cm = re.search(r'farm results part_x2/(\S+)_(\d+)\)', spec)
    creq, ctask = cm.group(1), cm.group(2)
    croute = re.search(r'shipped route (\S+)', spec).group(1)
    cl = first_status_line(f"{R}/{creq}/{ctask}/result.txt"); c = kv(cl)
    chead = open(f"{R}/{creq}/{ctask}/task.txt").readline().strip()
    ratio = int(r['lat_call_sum_ns']) / int(c['lat_call_sum_ns'])
    rows.append((t, K, S, arm, r['status'], r['bits'], r['rule'], r.get('form'), r['sdf'], r['lat_call_sum_ns'],
                 f"{creq}/{ctask}", c['lat_call_sum_ns'], c['sdf'], f"{ratio:.4f}", c['status'], c['bits'], c['rule'],
                 'SDF_SAME' if r['sdf'] == c['sdf'] else 'sdf_differs', 'kernel_in_ctl_head' if K in chead else 'CTL_HEAD_MISMATCH'))
    if arm == 'mt': per.setdefault(K, []).append(ratio)
print("task\tK\tS\tarm\tstatus\tbits\trule\tform\tsdf\tlat\tctl_task\tctl_lat\tctl_sdf\tratio\tctl_status\tctl_bits\tctl_rule\tsdf_cmp\tctl_head")
for row in rows: print("\t".join(map(str, row)))
for K, rs in per.items():
    g = math.exp(sum(map(math.log, rs)) / len(rs))
    print(f"{K}\tn={len(rs)}\tgeomean {g:.4f} ({g:.3f})\trange {min(rs):.4f}-{max(rs):.4f} ({min(rs):.3f}-{max(rs):.3f})\tratios {' '.join(f'{x:.4f}' for x in rs)}")
