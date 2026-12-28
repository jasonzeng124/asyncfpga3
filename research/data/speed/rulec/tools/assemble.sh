#!/bin/bash
# assemble.sh PARTSDIR OUT -- SPEC.md = the parts in order (00, CONVENTIONS, 05, 10, 20, 30, 40, 41, 50, 60), each under a
# rule line; the parts stay the source (edit those, re-run this).
P=$1; O=$2
{ echo "# research/data/speed/rulec/SPEC.md -- the sizing rule as math (assembled $(date -u +%Y-%m-%dT%H:%MZ) from spec/*.md)"; echo
  for f in 00_overview.md CONVENTIONS.md 05_round.md 10_graph.md 20_tighten_rules.md 30_skew_arb.md 40_ruleA.md 41_ruleAj.md 50_sizing.md 60_after_fixes.md; do
    if [ -s "$P/$f" ]; then echo; echo "<!-- ===== spec/$f ===== -->"; echo; cat "$P/$f"; else echo; echo "<!-- spec/$f: NOT YET WRITTEN -->"; fi
  done; } > "$O.tmp" && mv "$O.tmp" "$O"
