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

Statement as read by the auditor (PlainRoutePass.lean:458-500, formal head 3cb09d8573): route_forward (h : check rules X
= true) (h0 : every channel >= X.na starts empty) (hr : Run (step (graph rules)) σ0 n t) (ht : Terminal ... t) : ∃ t' m,
Run (graph (rs2p rules X)) σ0 m t' ∧ Terminal t' ∧ ∀ ch ∉ changed X, t' ch = t ch; route_backward the converse.
Points to settle: (i) is the kernel's OUTPUT channel ever in `changed X` (then "same store outside the changed channels"
would not cover the result) -- check `changed` and the census instances; (ii) X.na comes from the certificate: can a
certificate with check = true choose na so that h0 constrains nothing / everything, and is that sound; (iii) Terminal
includes deadlocked states (matched both ways, so a new deadlock would show) but infinite runs are not covered;
(iv) the instance files apply the general theorem to graphs whose rules are generated from research's MLIR -- check
the generation from cache_v11's files.
