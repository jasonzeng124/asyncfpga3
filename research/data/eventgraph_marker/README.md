# eventgraph.py: an auto marker with no rising node in the graph (npnr FOR-RESEARCH 12-22 21:44), and sorted check lines (22:26 UTC)

Before: when the auto marker's net had no rising node in the graph, `mnode = next(...)` raised StopIteration and
p_corner printed P=NA. npnr saw it on countloop s4 with cycle weights (ucond_br17_req).

Now:
- build() takes skip=(); its auto ranking passes over the names in it.
- main1 re-runs build with the chosen marker skipped until the marker has a rising node, or until build raises
  NoPeriod. In that case check.txt names the skipped candidates.
- A NAMED marker with no node writes check.txt "NO NODE: ..." instead of raising.
- The "in trace only / in graph only" lines print sorted lists. They were in hash order, so check.txt differed between
  runs on one dump; helper gen_vcd found this and could not fix it, because the file is a memo key.

Measured, on trace38's varshift s1 d3 GLS dump ($SHARED/helpers/trace38/gls/varshift_s1_d3, rj = its route's
routed.json):
- Regression: the HEAD eventgraph.py vs the new one, auto marker: every output file IDENTICAL (diff -r of nodes.tsv,
  arcs.tsv, check.txt, ...), P = 24262 ps.
- The new path, forceskip.py: build() wrapped so that the FIRST auto candidate's graph loses its marker's rising node.
  - New code: it skips bridge_i.udut.ucond_br16_req, takes the next candidate bridge_i.udut.n139_req (run of 63
    equal intervals), rc 0, the same P = 24262 ps.
  - NEG, the old code on the same forced input: StopIteration, rc 1.

Not shown:
- npnr's own countloop s4 route; its files are not here.
- Whether the next candidate's P always equals the period that the missing marker would have given. On varshift it
  does, since both rise once per iteration.
