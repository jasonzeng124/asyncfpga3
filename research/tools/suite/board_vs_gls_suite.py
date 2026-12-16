#!/usr/bin/env python3
"""board_vs_gls_suite.py SPEC_DIR SEED BOARD_RESULTS_DIR -- per kernel of one board_suite.sh run: the board's per-call
latency against the farm GLS that judged the same route, on the same vectors.

  board: claude/board BOARD_RESULTS_DIR/kernels/K_sS/board.log, per vector (BENCHRES batch) latmin x 12 ns (latmin is the
         min over the bench's runs of that vector);
  GLS:   the farm result named in the spec's header ("farm results REQ/TASK"), per vector the median over its draws of
         latmin x 12 ns, summed: suite_one.sh's lat_call_sum_ns in the result's result.txt (only the sum is in git).
Both are read with `git show` (origin/claude/board, origin/claude/cluster). Prints one row per kernel (board / GLS - 1 on
the sum over the vectors both completed) and the geomean / range of board / GLS. The GLS draws sample the delay band's
corners (DRAW_MODEL of the flow), NOT the board's measured band, so the ratio is the model's offset from silicon at
this board's operating point, not a pass criterion."""
import glob
import math
import os
import re
import statistics
import subprocess
import sys

R = subprocess.run(["git", "rev-parse", "--show-toplevel"], capture_output=True, text=True).stdout.strip()


def show(ref, path):
    p = subprocess.run(["git", "-C", R, "show", f"{ref}:{path}"], capture_output=True, text=True)
    return p.stdout if p.returncode == 0 else None


def board_calls(txt):
    out = {}
    for ln in txt.splitlines():
        if "BENCHRES" not in ln:
            continue
        d = dict(re.findall(r"(\w+)=(\S+)", ln))
        if "batch" in d and "latmin" in d and d.get("completed", "0") != "0":
            out[int(d["batch"])] = int(d["latmin"]) * 12
    return out


def main():
    spec_dir, seed, bres = sys.argv[1], sys.argv[2], sys.argv[3].rstrip("/")
    rows, ratios = [], []
    for sp in sorted(glob.glob(f"{spec_dir}/*_s{seed}.spec")):
        name = os.path.basename(sp)[:-5]
        head = open(sp).readline()
        m = re.search(r"farm results (\S+?)/(\d+)", head)
        blog = show("origin/claude/board", f"{bres}/kernels/{name}/board.log")
        if not m or blog is None:
            rows.append(f"{name:28s} NA ({'no farm ref in spec header' if not m else 'no board.log'})")
            continue
        req, task = m.group(1), m.group(2)
        res = show("origin/claude/cluster", f"results/{req}/{task}/result.txt")
        d = dict(re.findall(r"(\w+)=(\S+)", res or ""))
        b = board_calls(blog)
        if "lat_call_sum_ns" not in d or d["lat_call_sum_ns"] == "NA" or not b:
            rows.append(f"{name:28s} NA (GLS result {req}/{task} {'missing' if res is None else 'has no lat_call_sum_ns'})")
            continue
        g_sum, g_n = int(d["lat_call_sum_ns"]), int(d.get("nvec", "0"))
        if g_n != len(b):
            rows.append(f"{name:28s} NA (GLS nvec {g_n} != board vectors {len(b)})")
            continue
        b_sum = sum(b.values())
        r = b_sum / g_sum
        ratios.append(r)
        rows.append(f"{name:28s} GLS {g_sum:9d} ns  board {b_sum:9d} ns  board/GLS-1 {100 * (r - 1):+6.1f} %  "
                    f"nvec {g_n:3d}  ({req}/{task})")
    print("\n".join(rows))
    if ratios:
        gm = math.exp(sum(map(math.log, ratios)) / len(ratios))
        print(f"# {len(ratios)} kernels compared: board / GLS geomean {gm:.3f}, median {statistics.median(ratios):.3f}, "
              f"range {min(ratios):.3f} .. {max(ratios):.3f}; {len(rows) - len(ratios)} NA")


if __name__ == "__main__":
    main()
