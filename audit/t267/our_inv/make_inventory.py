#!/usr/bin/env python3
"""make_inventory.py SOURCES.tsv ROW_SOURCE.tsv OUT.tsv -- one line per table row (ours_v30 / ours_u8m / ours_val):
its source, starts, how they ended, resumed?, same route?, recorded edge, could it move, direction, worst lat_edge.

Classification (auditor's rules, README.md):
  resumed      farm: n iff edge_task.sh's own log.txt (size in SKIPPED.txt) is exactly ONE start's lines (residual 77 B,
               the per-request header prefix); local: n iff the kept log has one edge_task header (job_edge.sh removes
               its OUTDIR before every start, l.5); p8 local (no log kept): n, by task.txt / edges_local.txt only.
  could move   from the restart / stop history: yes only where a run the search's decision rests on was cut short
               (hand-stopped) and its kept output does not already decide it. A FAIL that is not re-derivable from the
               kept files but has no stop recorded is listed in the note (not a restart effect).
  direction    a cut-short FAIL can only hide a PASS: the true edge is at or BELOW the recorded one (lower lat_edge, us
               faster); the recorded lat_edge is then an upper bound (conservative for the ours/Dynamatic ratio).
"""
import csv, sys

S = {r["source"]: r for r in csv.DictReader(open(sys.argv[1]), delimiter="\t")}
R = list(csv.DictReader(open(sys.argv[2]), delimiter="\t"))

# refiles / local reruns and hand stops, from the farm's records and the research tree (file:line in README.md)
REFILE = {
    "research/data/tripfuse/local_comp2_t1": "local rerun of tfedge_comp2/1 (farm: 2 starts, PREEMPTION then TIME LIMIT 400 min, no result)",
    "research/data/tripfuse/local_comp4_t1": "local insurance rerun of tfedge_comp4/1 (farm: 1 start, TIME LIMIT 400 min, no result)",
    "u8edge_u8fm/4": "refile of u8edge_u8f/4 (farm: 1 start, oom_kill in the in-place rebuild -> REBUILD-FAILED, sdf 5270d92c not b3a9c861)",
    "research/data/unroll8/edge_local/horner_s2": "local run after u8edge_u8g/4 (farm: 1 start, TIME LIMIT 720 min, no result)",
    "research/data/unroll8/edge_local/quadrec_s1": "local restart: 1st start FLOW-FAILED before any run (spec TRIMS path), 2nd start fresh (job_edge.sh rm -rf)",
}
HOW_LOCAL = {
    "research/data/tripfuse/local_comp2_t1": "completed; d6 META 0 vvp killed by PID (below first fail d5: not read)",
    "research/data/tripfuse/local_comp4_t1": "completed; d6 META 0 vvp killed by PID (below first fail d5: not read)",
    "research/data/unroll8/edge_local/horner_s2": "completed; d8 META 0 vvp STOPPED by hand after 7.4 h, judged from its flushed batches 0-2",
    "research/data/unroll8/edge_local/quadrec_s1": "completed; d5 META 0 vvp killed by hand after 6 h 53 min, judged FAIL 3/10",
}
MOVE = {
    "research/data/unroll8/edge_local/quadrec_s1": (
        "yes (one rung: d4 -> d5)", "lower (us faster): recorded is an upper bound",
        "2400 (recorded; the stop cannot make it too low); lower bound = lat(d5), never measured in full",
        "d5 META 0 killed by hand with 3 of 10 calls done, no HANG / mismatch printed (rows: FAIL 3/10 cycles 86, lat 336): "
        "its full verdict is unknown. If d5 PASSes META 0 (and 1, 2) the edge is d5; d6 FAILs on its own (5 HANG batches) so "
        "the edge cannot go below d5."),
}
out = []
hdr = ["table", "row", "kernel", "seed", "form", "status", "source", "refile_or_rerun_of", "starts", "how_ended", "resumed",
       "same_route", "recorded_edge", "first_fail", "lat_ship", "recorded_lat_edge", "runs", "lat_next_rung_up", "runs_equal_uninterrupted",
       "could_move", "direction", "worst_lat_edge", "note"]
for r in R:
    src = r["source"]
    s = S.get(src, {})
    rec = dict(table=r["table"], row=r["row"], kernel=r["kernel"], seed=r["seed"], form=r["form"], status=r["status"], source=src,
               recorded_edge=r["edge"], lat_ship=r["lat_ship"], recorded_lat_edge=r["lat_edge"], runs=r["runs"])
    res = s.get("result", "")
    rec["first_fail"] = (res.split("ff=")[1].split()[0] if "ff=" in res else "-")
    rec["refile_or_rerun_of"] = REFILE.get(src, "-")
    rec["lat_next_rung_up"] = "%s:%s" % (s.get("rung_above", "-"), s.get("lat_above", "-")) if s else "-"
    note = []
    if src == "-" or not s or s.get("kind") == "none":
        rec.update(starts="-", how_ended="-", resumed="-", same_route="-", runs_equal_uninterrupted="-", could_move="-",
                   direction="-", worst_lat_edge="-", note="MISSING row: no edge result (not used in the ratio)")
        out.append(rec)
        continue
    if s["kind"] == "farm":
        rec["starts"] = s["starts"]
        rec["how_ended"] = s["how"]
        rec["resumed"] = "n" if s.get("etlog_resid") == "77" else "CHECK (log residual %s)" % s.get("etlog_resid")
        if int(s["starts"]) > 1:
            note.append("restart was fresh: edge_task.sh log = one start's lines (%s B = predicted %s + 77)" % (s["etlog_bytes"], s["etlog_pred"]))
        rec["same_route"] = "y" if s["same_route"] == "y" else s["same_route"]
    else:
        rec["starts"] = s["starts"] if s["starts"] not in ("?(no log)",) else "1 (task.txt)"
        if src.endswith("quadrec_s1"):
            rec["starts"] = "2"
        rec["how_ended"] = HOW_LOCAL.get(src, "completed")
        if s["starts"] == "?(no log)":
            rec["resumed"] = "n (no edge_task log kept: task.txt one start, edges_local.txt one result line)"
            rec["same_route"] = "y (sdf: an EDGE result implies edge_task.sh l.65's sdf == spec SDF; fasm not recorded)"
        else:
            rec["resumed"] = "n" if s["starts"] == "1" else "CHECK"
            rec["same_route"] = "y" if s["same_route"] == "y" else ("y (sdf; spec FASM placeholder)" if "FASM 00000000" in s.get("route", "") and s["same_route"] == "n" else s["same_route"])
    sim_ok = s.get("sim") == "ok" or (s.get("sim") == "partial" and "replay: consistent" in s.get("check", ""))
    hard = src in MOVE
    rec["runs_equal_uninterrupted"] = ("y" if sim_ok else ("n (see note)" if hard else "y (replay; see note)")) if s.get("sim") != "partial" else \
        "y (rows-only replay; chain not kept)"
    if hard:
        rec["runs_equal_uninterrupted"] = "n: d5 META 1 / 2 would run if d5's full META 0 run passes"
    if src.endswith("horner_s2"):
        note.append("d8's row latency sum 103079215140 = 2 x (2^32-1) x 12 + 60: batches 1 and 2 printed HANG in the run's own "
                    "log; bench_gate.sh l.144/153 then makes the run FAIL whatever batches 3-10 do; the full run's verdict class is "
                    "the same (FAIL; only its k/11 and cycles would differ, unused). Same runs, same EDGE d7.")
    if hard:
        c, d_, w, n_ = MOVE[src]
        rec.update(could_move=c, direction=d_, worst_lat_edge=w)
        note.append(n_)
    else:
        rec.update(could_move="no", direction="-", worst_lat_edge=r["lat_edge"])
    dec = s.get("decisive", "-")
    if "INDEFINITE" in dec and not hard:
        note.append("not a restart effect: decisive FAIL not re-derivable from the kept files (%s); no stop recorded; if it were "
                    "not a fail the edge could only be lower" % dec[:160])
    if "judge did not judge" in dec and s["kind"] == "farm":
        note.append("decisive rung's judge crashed (ValueError on 'X'), but printed batches fail on their own (%s)" % dec[:120])
    rec["note"] = " | ".join(note) or "-"
    out.append(rec)
with open(sys.argv[3], "w") as o:
    o.write("\t".join(hdr) + "\n")
    for rec in out:
        o.write("\t".join(str(rec.get(h, "-")) for h in hdr) + "\n")
print(len(out), "rows")
