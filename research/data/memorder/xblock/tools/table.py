"""Per-kernel tables from runs/results.txt (lines "K ARM MODE | MEMTB SUMMARY ... | wall Ns"). usage: table.py [results]"""
import re, sys, collections
R = sys.argv[1] if len(sys.argv) > 1 else "research/data/memorder/xblock/results.txt"
T = open("/tmp/bot/scratch/xblock/targets.txt").read().split()
res = collections.defaultdict(dict)
for line in open(R):
    m = re.match(r"(\S+) (\S+) (\S+) \| (.*?) \| wall (\d+)s", line.strip())
    if m:
        k, arm, mode, s, w = m.groups()
        res[k][(arm, mode)] = (s, int(w))       # the last line wins (a rerun replaces)


def cell(k, arm, mode):
    r = res[k].get((arm, mode))
    if r is None:
        return "-"
    s = r[0]
    m = re.search(r"SUMMARY (\w+) calls=(\d+) runs=(\d+) fails=(\d+)", s)
    if m:
        st, c, n, f = m.groups()
        return "P" if st == "PASS" else f"**F{f}**"
    if "rc=143" in s:
        return "stop"
    return "**" + s[:30] + "**"


def cells(k, arm, modes):
    return " ".join(cell(k, arm, m) for m in modes)


def cr(k):
    for (arm, mode), (s, w) in res[k].items():
        m = re.search(r"calls=(\d+) runs=(\d+)", s)
        if m:
            return f"{m.group(1)}x{m.group(2)}"
    return "-"


M5 = ["plain", "slow", "j1", "j2", "j3"]
print("| kernel | calls x runs | X: plain slow j1 j2 j3 | X sl | XD: plain slow j1 j2 j3 | XD sl | F: plain slow sl j1 |")
print("|---|---|---|---|---|---|---|")
for k in T:
    print(f"| {k} | {cr(k)} | {cells(k, 'X', M5)} | {cell(k, 'X', 'sl')} | {cells(k, 'XD', M5)} | {cell(k, 'XD', 'sl')} "
          f"| {cells(k, 'F', ['plain', 'slow', 'sl', 'j1'])} |")
print()
print("| kernel | NEGJ: plain slow j1 | NEG: plain slow j1 | NEGD: plain slow vslow j1 j2 j3 | XD32: plain slow j1 j2 j3 "
      "| NEGD32: plain slow j1 j2 j3 |")
print("|---|---|---|---|---|---|")
for k in T:
    print(f"| {k} | {cells(k, 'NEGJ', ['plain', 'slow', 'j1'])} | {cells(k, 'NEG', ['plain', 'slow', 'j1'])} "
          f"| {cells(k, 'NEGD', ['plain', 'slow', 'vslow', 'j1', 'j2', 'j3'])} | {cells(k, 'XD32', M5)} | {cells(k, 'NEGD32', M5)} |")
