#!/usr/bin/env python3
"""mk_pack.py FARM_HIST.TSV [P] [ROWS_PER_TASK] -- s11ab: the packing of np_s11a.  The sample (PREDICTION.md: 16 kernels,
one form each = the v34 refresh's pick where it differs from the table's; seeds 1-4) x the three arms (base, abc9, depth).
A (kernel, seed)'s three arms stay in one task (a lost task loses whole triplets; every arm of a route on the same node).
Row estimate = the m13 farm wall of that (kernel, form, seed) (v34c1 / v34c2, nextpnr 9bddef0ae9102339), else the
kernel's m13 mean; every arm gets the base estimate.  Triplets are dealt longest first to the task with the least
predicted makespan (P slots, each row on the first free slot), at most ROWS_PER_TASK rows a task and at most one
u8 triplet a task (memory: a u8 row's peak is several times an x2 row's; v34 gave x8 rows 32G alone).  Prints the table
(task arm row kernel form seed est_s, rows of a task in start order: longest first) and, on stderr, each task's
predicted makespan."""
import csv, sys, collections, statistics, heapq
H = sys.argv[1]; P = int(sys.argv[2]) if len(sys.argv) > 2 else 8; CAP = int(sys.argv[3]) if len(sys.argv) > 3 else 15
SAMPLE = [('varshift', 'u4'), ('xorshift', 'u8'), ('crcu8', 'u4'), ('bit_count', 'p8'), ('fold64', 'u4'), ('collatz64', 'p8'),
          ('branchloop', 'p8'), ('lfsrfind', 'x2'), ('xbingcd', 'x2'), ('binary_search', 'x2'), ('memsum', 'x2'),
          ('gather', 'x2'), ('if_loop_1', 'x2'), ('horner', 'u8'), ('digitdiv', 'x2'), ('countloop', 'u8')]
ROWS = {}   # tasks_v34.txt line numbers at 7c175acc381 (kernel, form, seed) -> n
for l in open(sys.argv[4] if len(sys.argv) > 4 else '/dev/stdin' if False else H.replace('farm_hist.tsv', 'tasks_rows.tsv')):
    k, f, s, n = l.split(); ROWS[(k, f, int(s))] = int(n)
est = {}; km = collections.defaultdict(list)
for r in csv.DictReader(open(H), delimiter='\t'):
    if r['nextpnr'] != '9bddef0ae9102339' or not r['wall_s'].isdigit(): continue
    est[(r['kernel'], int(r['seed']))] = int(r['wall_s']); km[r['kernel']].append(int(r['wall_s']))
trip = []
for k, f in SAMPLE:
    for s in (1, 2, 3, 4):
        e = est.get((k, s)) or int(statistics.mean(km[k]))
        trip.append((e, k, f, s))
trip.sort(key=lambda t: (t[2] != 'u8', -t[0], t[1], t[3]))   # the u8 triplets first (one a task), then longest first
def makespan(rows):
    sl = [0] * P
    for e in sorted(rows, reverse=True):
        i = sl.index(min(sl)); sl[i] += e
    return max(sl)
ntask = -(-len(trip) * 3 // CAP)
tasks = [[] for _ in range(ntask)]
for e, k, f, s in trip:
    cand = [i for i in range(ntask) if len(tasks[i]) + 3 <= CAP and not (f == 'u8' and any(x[3] == 'u8' for x in tasks[i]))]
    i = min(cand, key=lambda i: (makespan([x[0] for x in tasks[i]] + [e] * 3), i))
    for a in ('base', 'abc9', 'depth'): tasks[i].append((e, a, k, f, s))
print('# task arm row kernel form seed est_s')
for i, t in enumerate(tasks, 1):
    t.sort(key=lambda x: (-x[0], x[2], x[4], ('base', 'abc9', 'depth').index(x[1])))
    for e, a, k, f, s in t: print(i, a, ROWS[(k, f, s)], k, f, s, e)
    print('task %2d: %2d rows, sum %5.1f row-h, predicted makespan at P=%d %.2f h, longest row %.2f h'
          % (i, len(t), sum(x[0] for x in t) / 3600, P, makespan([x[0] for x in t]) / 3600, max(x[0] for x in t) / 3600), file=sys.stderr)
