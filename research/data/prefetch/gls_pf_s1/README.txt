Routed GLS trace of the pf_ab pilot's route (ns_search s1, arm pf; prefetch helper 2026-12-22T11:54Z). Route: the pilot's
runs/hw/su_ns_search_1_0 as written at 11:26Z after its sizer's round 4 (clean), copied to /tmp/bot/tmp/prefetch/r0
(route_md5.txt; nextpnr 8eb763d9512916cd, toolchain.txt of the pilot: every patch check ok). Recipe = valslow2's
trace_one.sh minus the edge-rung rebuild: tools/meas_dump.sh (edge judge's corner, fid, prjxray SDF) on call 6 of
kernels/ns_search/vec.hex alone (valslow2's vec/ns_search_c6.hex), calltrace.py, rawhops.py (call 0), kinds.py (whole call
and the trip window), rises.py on mux l's output (n104_req). annotate.txt: ANNOTATE_DONE, 0 SDF warnings.
Control: valslow2's gls/ns_search_s1_ship (v30 s1 ship, sdf e1f9d8ae spec, the same recipe and vector);
ctl_v30_ship_rises_n54.txt = rises.py on its mux l output (n54_req) here.
