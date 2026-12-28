#!/usr/bin/env python3
"""mkreq_kw.py [LOCALCHECK] -- writes research/data/kwin/requests_NOT_FILED/kwin_ship.sh: the re-time request (header + kw_body.sh)
over research/data/kwin/routes_kw.tsv (run at the repo root). LOCALCHECK: a text file pasted into the header."""
import sys
D = "research/data/kwin"
body = open(D + "/kw_body.sh").read()
rows = [l.rstrip("\n").split("\t") for l in open(D + "/routes_kw.tsv") if not l.startswith("#") and not l.startswith("-")]
n = len(rows)
est = [float(r[9]) for r in rows if r[9] != "NA"]
priced = [float(r[9]) for r in rows if r[9] != "NA" and not r[10].startswith("max-of")]
tl = min(720, int(3 * max(priced) + 0.999))
lc = open(sys.argv[1]).read().rstrip("\n") if len(sys.argv) > 1 else "(none yet)"
nh, nv = sum(1 for r in rows if r[1] == "h"), sum(1 for r in rows if r[1] == "v")
hdr = f"""#!/bin/bash
#CLUSTER array=1-{n} cores=2 mem=32G time={tl}
# kwin_ship (DRAFT by helper kwin 2026-12-22, NOT FILED): the re-time of ours at the SHIPPED route, kernel only
# (owner 2026-12-22 22:34 UTC "ofc we should measure kernel only time"; 22:38 UTC "the headline is STATIC timing on both
# sides": ours = the kernel window per call of the route as shipped, never lines a GLS edge search trimmed).  Needs the
# switch chain (landed, 50388a0c84) + kwin.patch at the checkout (the body refuses a checkout without the kernel-window
# bench: NO-CHECK).
# Task i = line i of research/data/kwin/routes_kw.tsv (mkroutes_kw.py): {nh} headline routes (ours_v30.tsv: the 37 + digitsum,
# seeds 1-4; digitsum s1 MISSING there, not tasked) + {nv} validation routes (ours_val.tsv, seeds 1-4: the 15 of the 21 with a
# shipped route; complexdiv, external_integration, matvec, expint, matrix, test_constant_array have none there -- refusal
# rows; one that ships later is a routes_kw.tsv line, mkroutes_kw.py), each its shipped spec
# and the packed vvp reference of the edge task that recorded it (ship's trims, ship_m0's benchres / verdict md5s, lat_ship).
# Per task (research/data/kwin/kw_task.sh): the route rebuilt (SDF md5 = the spec's), ship's bits (fasm md5 = the
# reference's), ONE generator GLS judge at the measured band (gs_task.sh GS_RUNSEL=ship_m0 GS_TRACE=0: SAME = the recorded
# vvp ship run's BENCHRES lines and verdict byte-identical, so lat_ship reproduces) and ONE at SLOW_MAX (margin_gate.sh
# smax on the same bits), both with the kernel-window monitor (KWIN / KWTAIL lines; cells/gls/ps/kwin_sum.py: run 1 per vector).  No edge search, no
# rung below ship.  result.txt: status=OK|NO-KWIN|NOT-SAME|SHIP-FAILED|NO-CHECK set form kernel seed kwin_meas_ps
# lat_meas_ns kwin_smax_ps lat_smax_ns tail_meas_ps rtz_meas_ps tail_smax_ps rtz_smax_ps lat_rec_ns lat_repro gs sim gen gen_mode
# kwin= kwtail= (the meas run's result-line tokens) gen_md5 nextpnr sim_smax shadow_smax (kw_task.sh v2 header).
# Table: research/data/kwin/table_kw.py routes_kw.tsv kwin_ship --out-tsv research/data/kwin/ours_kw.tsv --md ...;
# Dynamatic's side (cycles x STA period x the matched margin) is helper sta's maker, which reads ours_kw.tsv.
# TC = $SHARED/research_tc/npnr_a18 (nextpnr 8eb763d9512916cd), as every reference; toolchain.sh first.
# share_test_2 (4 tasks): the generator refuses its DSP48E1 DPORT=1 (genbar, x2r 12/19/20); kw_task.sh then judges ship
# through margin_gate.sh / bench_gate.sh, i.e. vvp once genbar's refused-route fallback is in the checkout (else NO-CHECK).
# time {tl}: 3 x the largest per-task estimate from the same routes' own generator-suite farm tasks (gensuite_a/b/c/v,
# x2a/x2c/x2r cost.tsv: rebuild + oracle + mkrung + env + gen + gcc + the ship run, + env + gen + 1.5 x the ship run for
# smax + 3 min; mkroutes_kw.py): max {max(priced):.0f} min (fold64 x4), median {sorted(est)[len(est) // 2]:.0f}, sum
# {sum(est):.0f} min at 2 cores = ~{2 * sum(est) / 60:.0f} core-h; the rebuild is 72 % of it (3304 of 4594 priced min), so
# with the routed-file cache (owner 22:05) landed first the request costs ~1/3.  share_test_2 is priced at the largest
# route (no generator history); its vvp fallback may need more.  switch_land's shadow check (about 1 run in 20, chosen by
# hash) adds a vvp run + a trace vvp to that task's smax judge, bounded at max(1800 s, 120 x the generator's run) each:
# inside 3 x for every route priced here (the largest, fold64 x4, at 100 min incl. its smax run).
# mem 32G: p8 / x4 rebuilds (memory: x8 rebuilds need 32G; p8 / u4 are not smaller).
# PREDICTION (before filing): status OK on every route but share_test_2 (NO-CHECK without the vvp fallback); gs SAME
# and lat_repro same on every OK route (the switch is byte-identical to vvp on the ship runs gensuite_a/b/c/v/x2* judged);
# the kernel window below the bench figure on every route by 36 ns per call or more (S_ISSUE + the 2-flop synchronizer),
# bench share 10-75 % (fill / crcu8 high, long loops low).
# LOCAL CHECK:
# {lc.replace(chr(10), chr(10) + '# ')}
"""
open(D + "/requests_NOT_FILED/kwin_ship.sh", "w").write(hdr + body.replace("__NAME__", "kwin_ship").replace("__TLIM__", str(tl)).replace("__ROWS__", ""))
print("kwin_ship: %d tasks, time %d" % (n, tl))
