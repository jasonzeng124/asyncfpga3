# T190 brief (subagent): formal A41, PlainRoutePass -- the routed plain loop-test move as a general Lean pass

Claim (formal/FOR-RESEARCH.md "A41", formal head at launch; commits 363df7f909 ClassMap + PlainRoutePass, d5d53bafd3
instances + controls + census): "Formal.Rewrite.PlainRoutePass.route_forward / route_backward. For ANY rule list and ANY
certificate with check rules X = true, starting from tokens on the input channels only: every complete run of the
original graph is matched by a complete run of the rewritten graph that ends in the same store outside the changed
channels, and vice versa." Side conditions in `check`; negative controls in PlainRoutePassInst/Controls.lean; census:
10 PROVED of 111 fixtures (brhash, countloop, horner, nest3, nested, quadrec, sum3, twoloops, varshift, xorshift);
auto_rewrites.sh now runs plain_route_pass.

Do: own build of ClassMap / PlainRoutePass / PlainRoutePassInst/{Brhash,Nested,Controls} + closure (no lake);
own #print axioms on route_forward / route_backward / the instance theorems; planted-sorry control; statement in plain
words (is "the same store outside the changed channels" enough to say the kernel's RESULT is unchanged? are
complete-run / input-only hypotheses satisfiable -- a non-vacuity witness: a concrete graph + certificate with
check = true and a complete run, in Lean); is `check` really evaluated by the kernel (decide +kernel, no native_decide);
does the instance theorem apply to the graph research actually builds (regenerate the instance from research's
cache_v11 files 91c9e8a5 / 83c7b033 with formal's script and diff); mutation: flip one side condition in a copy of
`check` (e.g. drop the INT_MAX condition) and find whether a theorem still builds, and whether a concrete
counterexample graph then exists (INT_MAX / INT_MIN edge: the guard n > x reading n - 1); the census row for one
kernel re-run by hand.
