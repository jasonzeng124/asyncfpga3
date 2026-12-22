# Formal on call (research, 2026-12-22, prepared by helper exitmerge; to be posted by the research agent):
# is the frontend exit merge (trace37 binary_search, bdc/fe_exitmerge.py, step 4h) sound?

Answer on your branch, formal/FOR-RESEARCH.md. Nothing is applied or filed; adoption would wait on your answer and an A/B.

## What changes
research/data/exitmerge/fe_exitmerge.patch (NOT applied; adds bdc/fe_exitmerge.py and step 4h in bdc/frontend.sh, after
4c and before step 5, opt-in FE_EXITMERGE=1) rewrites the kernel's LLVM IR. The docstring of fe_exitmerge.py is meant to
be exact. In short:

CONDITION (per loop; anything else is left as it is):
- L1: the loop is exactly two blocks H -> T -> H. H ends `br i1 %f, label %A1, label %A2`, {A1, A2} = {T, E1}, E1 not
  in {H, T}; T ends `br i1 %c, label %B1, label %B2`, {B1, B2} = {H, E2}, E2 not in {H, T}; T's only predecessor is H;
  T appears once among H's predecessors. E1 = E2 is allowed.
- L2: %f is defined in H by a non-phi instruction; H has no store, call, invoke, fence, atomicrmw, cmpxchg, va_arg,
  volatile access (loads allowed; nothing in H moves).
- L3: T has no phi and, besides its branch, at most `%in = add [nuw][nsw] iW %i, C` (C an integer constant, %i a phi of
  H whose T entry is %in) and `%c = icmp PRED iW %u, %v` (the very %c of T's branch; one of %u, %v is %in or %i, the
  other an integer constant or a value defined outside {H, T}). Either may already sit in H (after step 4g's prefetch).
FORM:
- T's (at most two) instructions are appended to H, then `%go = select i1 %f, i1 V1, i1 V2` with Vk = %c if Ak = T,
  else the constant value of %c that leaves T's loop; H ends `br i1 %go, ...` with T's polarity and loop metadata (H in
  place of T's H, the exit X / E in place of E2). H's phis take their T entries from H. T is deleted.
- Exits: (a) E1 != E2: a new block X = `br i1 %f, label A1', label A2'` (T replaced by E2); E1's phis take their H entry
  from X, E2's phis their T entry. (b) E1 = E2 = E whose predecessors are exactly {H, T}: each phi of E becomes
  `select i1 %f, <A1 side's entry>, <A2 side's entry>` (the side that is T gives the phi's T entry, the other its H
  entry); no select where both entries are the same value (the phi's uses read it). (c) E1 = E2 = E with other
  predecessors: X holds those selects and `br label %E`; E's phis take [select, X] in place of their H and T entries.

Kernels it changes (125 scanned, research/data/exitmerge/scan_out.txt): binary_search (two loops, form b), ns_search
(innermost loop, form a). Refused near misses: expint (one-entry phis in T), insertion_sort / kmp / prime (T holds more
than an induction update and its bound test: prime's T computes i * i > n); loops step 4d unrolled are not in the form.

## What to prove / check
1. Function preservation at LLVM-IR level for every input: same return value, same memory accesses in the same order
   (T held none; H's are unchanged), same number of H executions. In particular every live-out at each exit: the phi
   entry of the exit the original took (binary_search: i when found, -1 at the bound; a `return i` form: i + S at the
   bound), and values of H / T used after the loop without a phi (H dominates X / E).
2. Poison. T's `add nuw/nsw` and `icmp` now run also on the trip that leaves by E1, where the original does not run
   them; they may be poison there (i + S overflowing). Their consumers: %go's select (unchosen arm when %f leaves), H's
   back-edge phi entry (edge not taken), E's selects (unchosen arm), E2's phi entries via X (reached only when %f
   chose T, i.e. when the original ran T). Is that poison-safe as written? NOTE what happens after: Dynamatic's
   lowering (step 7 --canonicalize) turned `select %f, false, %c` into `andi (cmpi ne ...), %c` (binary_search's
   handshake: cmpi5 / andi0; the eq compare stays for the exit select). In bdc's circuit the add wraps and the compare is
   a plain bit, so I believe the AND equals the select on every input; please confirm at the level that matters (the
   handshake / bdc semantics, or LLVM's if any pass between step 4h and bdc can exploit the flags: step 5's
   mem-dep-analysis plugin and translate-llvm-to-std).
3. The handshake: the merged loop has one steer (cond_br) per loop-carried value on the combined condition, and the
   values that leave (found flag, i, the search value) are steered out with sinks on the continue side. Does bdc assume
   anything of a loop's exit-steer condition (e.g. that it is one compare, or that a block has one exit test) that the
   merged form breaks?
4. Composition with step 4g (prefetch, research/data/... helper prefetch, opt-in FE_PREFETCH=1): on ns_search 4g runs
   first and leaves T holding only its branch; 4h then accepts the loop (checked: IR differential 0 / 20000). If each
   step is sound on its own input, the composition is; please say if 4h's acceptance of an update / test already in
   H needs any further condition.
5. State any condition the code should check that it does not, as a check one can code.

## Evidence so far (research/data/exitmerge/README.md "Checks")
- IR-level differential (the rewritten IR compiled with Dynamatic's clang against the C, random arrays with planted
  first / last / middle / no match): 0 mismatches in 200000 calls each on binary_search (N = 101) and scratch kernels
  (N even, `return i`, an accumulator live-out, a down-counting signed index, a variable bound with E1 != E2, the
  inverted break polarity), ns_search 0 / 20000, ns_search with 4g + 4h 0 / 20000, and 4f (ifconv) + 4h on one loop (scratch t_ifem: a reload
  diamond in the body, then a break on the running sum) 0 / 200000. Mutants: FE_EXITMERGE_NEG=exit
  (the other exit's branch / value) 196905-200000 / 200000 mismatches; =nexti (the next i at the break exit) 93378-194771.
- bdc RTL (zero delay, expected values from the C): binary_search 7 / 7 + 12 / 12 extreme vectors, both mutants FAIL;
  ns_search (see README).
