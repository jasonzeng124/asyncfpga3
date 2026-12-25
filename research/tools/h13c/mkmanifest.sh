#!/bin/bash
# mkmanifest.sh -- keep/MANIFEST.txt: file, md5, what it is
K=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/h13c/keep
desc() {
  case $1 in
    PREDICTION.txt) echo "predictions + decision rule, written before any floor number (2026-12-24T20:18:27Z)";;
    PROGRESS.txt) echo "progress notes, date -u stamped";;
    example_rebuild_k1more.sh) echo "NOT h13c's: an example script placed in keep/ by the main session before h13c started";;
    h13c_repo.patch) echo "patch for the repo (new files only): research/tools/h13c/ (floor.py agg.py reading.py mdtable.py collect.py) + research/data/h13c/ (farm-draft inputs: routes_o/d.tsv, spec/, cyc/, freq/, freq.sha256; results/)";;
    floor_table.tsv) echo "per kernel: F, time / F per side (mean, range over seeds), gapbreak columns, event-graph split, F_cond, checks, nextpnr";;
    floor_routes.tsv) echo "per route: F, time, time/F, check B, loops (F_iter x execs), status (checks A/C/D, tokens), nextpnr, md5s, split";;
    floor_loops.tsv) echo "per kernel / loop / side: header executions, F_iter mean / range";;
    routes_in.tsv) echo "agg.py input: side kernel seed floor-json time nextpnr route-md5 cyc sta_smax";;
    list_floor_all.txt) echo "runfloors.py input: every route floored (side kernel seed dir mlir freq)";;
    reading.txt) echo "decision rule per kernel, geomeans, predictions scored (reading.py)";;
    freq_summary.txt) echo "header-execution vectors: mkfreq.py on our fixture vs the Dynamatic milp_in file, per kernel";;
    evsplit_all.tsv) echo "farm event-graph cycle split (chain / inter-wire / other, meas band) for every in_best table route that has one";;
    scripts/floor.py) echo "THE TOOL: per-loop logic floor of a routed design, ours or Dynamatic; its docstring is the model";;
    scripts/agg.py) echo "aggregator: F = sum F_iter x execs, time / F, checks B and D, per-kernel table";;
    scripts/reading.py) echo "decision rule / prediction scoring from the per-kernel table";;
    scripts/mdtable.py) echo "REPORT tables from the per-kernel table";;
    scripts/runfloors.py) echo "runs floor.py over a route list, 1 CPU each (24-29)";;
    scripts/refresh.sh) echo "pick up new routes, floor, aggregate (ALL=1: re-floor all)";;
    scripts/run_all.sh) echo "re-floor all + negative controls + --amb-fwd sensitivity";;
    scripts/addroutes.py) echo "collects ours rcache routes + Dynamatic rebuilds into floor / agg route lists";;
    scripts/mkroutes.py) echo "stages the farm drafts' inputs (routes, specs, cycles, header executions + sha256)";;
    scripts/mkspec.sh) echo "benchfall's mkspec.sh (paths parameterised): board_rebuild spec from a v34 farm route";;
    scripts/rebuild.sh) echo "board_rebuild.sh on one spec with the route's nextpnr (benchfall's rebuild.sh, paths changed)";;
    scripts/lanes.sh) echo "queue of rebuild.sh in one lane";;
    scripts/dynrb.sh) echo "rebuilds Dynamatic held-out routes from the farm request bodies (KEEP_BUILD=1), FASM check";;
    scripts/mkfreq_all.sh) echo "header executions on our fixture for every in_best kernel (mkfreq.py)";;
    scripts/mkpatch.sh) echo "builds h13c_repo.patch and checks it with git apply --cached --check at origin/claude/research";;
    scripts/dbg_path.py) echo "debug: the longest comb path between two cells in floor.py's graph";;
    scripts/collect.py) echo "agg.py rows from the floor13c_o / floor13c_d farm results (time from the table / gapbreak)";;
    scripts/mkreport.sh) echo "assembles REPORT.md from its fragments and mdtable.py";;
    scripts/watch.sh) echo "refreshes the floors whenever a local rebuild lands";;
    scripts/tokeep.sh) echo "copies the run tree's results into keep/";;
    scripts/*) echo "helper script";;
    out/*_meas.*) echo "floor.py dump at the measured band (ours: event-graph split + chain-covered data)";;
    out/*) echo "floor.py dump at SLOW_MAX (critical cycle per loop, arcs, checks)";;
    neg/*) echo "negative controls (plant / drop / execs x10 / x20 / x50)";;
    sens/*) echo "sensitivity: Dynamatic ambiguous paths counted forward (--amb-fwd)";;
    logs/*) echo "logs (toolchain.sh, rebuilds)";;
    draft/*) echo "DRAFT farm request (NOT filed; start-tested locally on one row)";;
    *) echo "-";;
  esac
}
cd $K && find . -type f ! -name MANIFEST.txt | sed 's|^\./||' | sort | while read f; do printf '%s\t%s\t%s\n' "$f" "$(md5sum < "$f" | cut -c1-32)" "$(desc "$f")"; done > MANIFEST.txt
wc -l MANIFEST.txt
