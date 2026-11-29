# T192 brief (subagent): formal A45, ConstPass + Oblivious -- the constant-bound loop-test move as a pass

Claim (formal/FOR-RESEARCH.md "A45"; commits d54e6061df ConstPass / Oblivious / ConstPassInst, 25b15c2d10 text):
"Formal.Rewrite.ConstPass.const_forward / const_backward. For any rule list and certificate with check = true, complete
runs of the original and the rewritten graph correspond both ways, with equal stores outside the changed channels."
Side condition: the counter's class has only narrower zero-extensions (lfsrfind: extui 8 into the 9-bit test) and copies
as sources, so i + 1 never wraps; the constant's own rule is edited too, via the new general lemma Oblivious ("a value
nobody reads may change"). Negative controls (check = false): counter widened to 9 bits (really unsafe at 511), bound 0,
certificate claiming no inputs. Census: lfsrfind PROVED, output f3fd9f01 (ConstPassInst/Lfsrfind.lean); every other
attempted edit refused. auto_rewrites.sh now runs plain_pass, plain_route_pass, plain_const_pass, eq2_pass. Also:
PlainRoutePass's and ConstPass's check now require every graph input to be below na (the audit's T190 note).

Do (as T190, audit/t190/ is the template): own build of ConstPass / Oblivious / ConstPassInst/{Lfsrfind,Controls} + closure
(no lake), own #print axioms, planted sorry, decide +kernel; statement in plain words (output channel / out_kept for
lfsrfind; what Oblivious really says -- "nobody reads" defined how? is it checked or assumed?); non-vacuity (check = true
and a concrete complete run of lfsrfind's graph from a concrete input, result = gcc on kernels/lfsrfind); regeneration of
Lfsrfind.lean from research's lfsrfind MLIR / fixture with formal's plain_const_pass.py and diff; the 9-bit-counter
control: show concretely (C model or simulator) that the widened counter gives a different result at 511, and that
`check` refuses it; mutation of the zero-extension width / the constant (e.g. 256 -> 257) breaks the instance; re-run the
census row for lfsrfind; and re-check that PlainRoutePass's instances (brhash, nested) still check after the na change.
