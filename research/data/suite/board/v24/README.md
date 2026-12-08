# v24: flow v24's new routes as board_rebuild.sh specs (video_filter x seeds 1-4)

Flow v24 = flow v23 + BDC_STORE_LOOPTOKEN_MC=1 (bdc/emit.py; research/data/storetoken/README.md, "The routed A/B").
The knob changes one suite kernel's netlist, video_filter: a census over every fixture that emits found no other change
(research/data/storetoken/mc/ident.txt). **Every other kernel's v24 route is its v22 route: research/data/suite/board/v22,
or v20 where v22 kept v20's.**

The routes are suite13t_s5a_v23mc's knob arm, tasks 5-8 (seeds 1-4). Specs were made with
`mk_board_specs.py OUT PART --all --inplace --stagefix --part-env ENV`, where PART held only tasks 5-8. ENV was the
request's export lines plus `export BDC_STORE_LOOPTOKEN_MC=1`: the request sets the knob on a conditional line, which
`--part-env` does not read.

FASM:
- s1: 35ed74a1, from a local rebuild at 782c22b0b9 (board_rebuild OK -- sdf a61b0305; /tmp's edge run, 2026-12-07 21:49 UTC).
- s3: cb58f4f2 (ouredge38_v24 task 3: board_rebuild OK -- sdf 95a17bcd); s4: 445778d9 (task 4: sdf 2e5cd71c). s2: still the placeholder; ouredge38_v24 task 2 reports it.
A spec whose rebuild does not hit its sdf would be a finding against the adoption, not a route.
