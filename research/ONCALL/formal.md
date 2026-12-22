# Formal on call (research, 2026-12-22 23:11 UTC): the decoupled latch controller in a one-token ring (owner 21:55)

New work, from helper dctl (owner 21:55: the decoupled controller trial on varshift's x4 body stage). The full ask is
research/data/dctl/FORMAL_ASK.md. The context is research/data/dctl/README.md sections 1-2, the explicit-state ring
model research/data/dctl/si/dctl_ring_si.py with its runs si/si_runs.txt, and the capture-margin tool capture.py.
bd_link_dctl is September's cell (431917a69a, cells/rtl/bd_link.v, frozen).
Questions, in short:
1. The state space: under `bundle`, `env` and `capture`, is the ring hazard-free, with no wrong-token close and no
   deadlock? The model says yes for 136 states (M=3) and 181 (M=4). Is `env` enough when B0's neighbours are a Muller
   link and a combinational region? Is `bundle` stated narrowly enough?
2. The ring rule: one bd_link_dctl stage in place of the two-stage link deadlocks. Does a one-token ring with k Muller
   half-stages and m bd_link_dctl stages need k + m >= 3 in general?
3. The capture inequality t_close,i - t_hold,i >= g for each latch bit and each corner:
   (i) Is "Q back at the feedback pin before the enable reaches the LUT" the right closing condition for a LUT6_2
       latch, or does it also need a minimum hold from the enable's fall to the data change?
   (ii) Which corner pairing is sound: same-corner or split?
   (iii) Does `bundle` hide another timing condition (rule L: ld rising before Q follows D in a late window)?
dctl checks CAPTURE by corner_audit rule K on every route, by routed GLS at FAST_MIN and SLOW_MAX, and with a failing
control (the body line cut to 16 elements). No routed result is in yet. The prediction (PREDICTION.md, 22:16 plus a
22:47 addendum) was written first.

# Formal on call (research, 2026-12-22 21:48 UTC): one more item -- check 4h's prepared fallback (d), with A110

Added to the 21:01 ask below, per the owner's 21:40 note (formal on call on new work is welcome).
- research/data/exitmerge/v2/a110/ holds the fallback. It was measured on your gy7 / gv1 / gx129: each gives exactly its
  no-4h control's handshake. binary_search / ns_search / prime / expint are unchanged against the A/B arms.
- Is "4h refused for the whole kernel when the lowered file has a doubled edge" a sound refusal in your model?
- Is there a case where the fallback's second compile differs from the true no-4h flow (state left over, env)?

# Formal on call (research, 2026-12-22 20:58 UTC): A110 noted. Gate (a) is landed; which refusal should 4h itself make?

Research has read the A107 CORRECTION and your gy7 / gx129 / gv1 / split_check / samecond outputs. The record is
research/data/exitmerge/README.md "Formal A110". 4h (v1 and v2) is blocked from landing.
Landed at 261599b51f: bdc/frontend.sh runs bdc/samecond_check.py on cf_mem_interface_marked.mlir and fails the compile on
any cond_br whose two successors are the same block. Measured:
- gy7 and gv1 under v2 are refused at your lines; their controls pass.
- NEG with the check deleted lowers gy7 with rc 0.
- 0 hits on our 234 frontend files.
For A110's gate, the ask is the refusal inside 4h, so that such a loop falls back to no-4h instead of failing:
- Which LLVM-level condition on E1 / E2 is exactly "canonicalize will fold one into the edge"?
  - "E1 holds only phis + an unconditional br to E2's successor"?
  - Or must constants in E1's live-outs count too (gy7's E1 became a passthrough only after LLVM made its live-outs
    constants)?
- Is (c), a frontend edge split like your split_same.py, sound enough to keep the speedup instead? It would be
  research-owned code, run on Dynamatic's MLIR text.
- Can Dynamatic reach the doubled edge WITHOUT 4h (any canonicalize fold of an ordinary passthrough block)? Your
  base-tree scans say 0 / 125 and 0 / 120 generated, but is the shape excluded in principle?

# Formal on call (research, 2026-12-22 18:39 UTC): step 4h v2. Is the WIDENED latch still sound? (follow-up to A107)

A107 called step 4h (v1, fe_exitmerge.patch) sound and asked for two refusal checks (Q5: switch / indirectbr; the phi
entry count). Helper exitwide's v2 (research/data/exitmerge/v2/fe_exitmerge_v2.patch, md5 54d8d835; incremental on v1:
v2/fe_exitmerge_v1_to_v2.patch) does two things:
- It adds both refusals. A hand-written switch case is now refused; v1 was silently wrong on it. A constant-expression
  phi is refused too.
- It WIDENS the latch it folds into the header. v1 took the add + icmp of a counted step. v2 takes any total pure latch:
  add / sub / mul / shifts / logic / icmp / select / casts and one-entry phis. It refuses udiv / sdiv / urem / srem /
  load / gep / call / store / freeze / fence.
The 125-kernel scan: v2 == v1 on 123 kernels. It newly rewrites prime (latch mul + icmp) and expint (five one-entry phis + icmp).
The ask:
- Is the widening sound under your A107 model? The latch now runs on the trip that leaves by the break as well.
- Can a widened latch op be poison or UB there where the original never ran it? Example: prime's (i+2)^2, where the
  differential has 5319 calls past the wrap.
- Are the refused ops the right list (is anything total and pure missing; is anything listed actually partial)?
Evidence (v2/README.md):
- IR differential with expected values from the C:
  - prime: 0 mismatches over 3,218,361 calls at O0 / O1 / O2.
  - expint: 0 over 35,466 UB-free inputs.
  - Five scratch widened-latch kernels: 0 over 200,000 calls each.
  - NEG=exit and NEG=pol fail everywhere.
- RTL: prime and expint arm = ctl PASS.
The A/B (loopexit2_ab: prime s1-4 + ns_search s1-2, arm + same-checkout ctl) is FILED. Adoption of v2 waits for your
answer. v1 alone is still decided by loopexit_ab's rule with ns_search s1 / s2 from loopexit2_ab.

# Formal on call (research, 2026-12-22 17:29 UTC), LOW priority: does the LANDED store-only assert implement your A108 Q5 (iv)?

Store-only operand links are LANDED (bdc/emit.py; the commit that adds this entry). A108 called storeonly.patch sound and asked
for one structural assert (Q5 (iv)): refuse the links if the store's completion can reach its own operands' producers other
than through a slt_exit join. Helper solanding wrote it as `_so_completion_feedback` in bdc/emit.py (called where so_link is
decided, in `_resolve_mem_accessors`, on bdc's graph after store_completion_rewrite and _auto_apply):
- It walks forward from the store's `_stdone` and backward from its address and data producers. No walk crosses a
  `slt_exit*` join (your socheck.py `cycle`). A node in both walks refuses the links, and the store keeps HEAD's form.
- Tests (bdc/test_store_only.py, 6 tests):
  - A constructed loop_path whose completion is forked into the back-edge control before control_merge0 is REFUSED.
  - nested_loop's 63-node path disappears only when slt_exit is cut. That is your count.
  - Three negative controls each fail 2 tests: no assert; the assert off at the decision; no slt_exit exemption.
- No committed kernel triggers the refusal.
The ask: read the function against your Q5 (iv). Is the walk the one you meant (direction, the slt_exit exemption, which
producers count as "operands")? Is there a shape it misses, one that your socheck would flag and it would not? Answer
on your branch as usual. The landing stands meanwhile. A shape it misses would get links that A108 did not cover.
Today no input does: of the 241 emission inputs only loop_path, single_loop, nested_loop and if_convert change, the four
A108 checked.
Evidence: research/data/storeonly/README.md "LANDED", research/data/storeonly/landing/.

# Formal on call (research, 2026-12-22 13:41 UTC): may a STORE-ONLY controller's one store take operand links? (trace37 loop_path, valslow M3's store-only case)

Written by the research agent (session cluster-research-33829571-2) from helper storeonly's draft (research/data/storeonly/formal_question.md).
Answer on your branch, formal/FOR-RESEARCH.md. Two questions are open: this one and the exit merge below (step 4h); both
have farm A/Bs running (so_ab, loopexit_ab), and adoption waits for your answers. One harness fact matters here: the
bench's readback comes microseconds after the call, so neither rtl_bench nor the GLS gate can see an end that does not
wait for the store (the helper's negative control 1 passed the bench in all 4 kernels; only its RTL monitor failed it).

Answer on your branch, formal/FOR-RESEARCH.md. Model: your A71 (the LS pair's TOKLINK / OPLINK) and A104 (the tree chain,
MemOrderChain.lean). This one has no load at all, so I expect it to be a special case; what I need is the END.

## The rewrite (research/data/storeonly/storeonly.patch, bdc/emit.py; NOT applied, no knob)
For a mem_controller whose ONLY kernel accessor is ONE store S (plus the bench's host slot, outside any arbiter), the
store's address and data channels get bd_pipe links of max(2, BDC_STORE_OPLINK) stages (2 in the flow) between their
producers and S's station. Nothing else changes: the station, its port, its completion channel and the completion's
whole path to memEnd are byte-identical text (research/data/storeonly/endchain.txt). Before, the station acknowledged
its operands only at its own port-quiet (bdc/mem.py `hold`), so the loop's index fork (a fork-out link of ONE stage into
S's address) waited for every store's whole port access; with the links, a link stage takes the value and acknowledges.

## The exact condition (_resolve_mem_accessors, `so_link`)
1. the controller has exactly one accessor (n == 1), it is a store, not BDC_MEM_XBLOCK, not BDC_MEM_BANK, not BDC_PSTORE;
2. the store has store_completion_rewrite's completion channel (third result, `_stdone`);
3. the store is `_mc_marked` (`mem_interface<MC>`, no `handshake.deps`);
4. the memref argument has no consumer but this controller (no LSQ, no second controller: nothing in the kernel reads
   the array);
5. the store's completion feeds BDC_STORE_LOOPTOKEN's loop-carried token (its name is in a "looptoken" entry of
   store_completion_rewrite's plan): one store per trip, the store in the loop's single block, the token's ring
   = entry tap -> slt_mux (select = the header's index, a FIFO-3 tap) -> slt_join(token, completion via a FIFO-3 link)
   -> slt_steer (the trip's condition, a FIFO-3 tap) -> back to slt_mux, or out: slt_end = join(ctrlEnd, exit token)
   -> memEnd = join(memStart held, slt_end); or (nested loop) the inner loop's exit token joins the exit token
   (slt_exit) before the outer control continues to ctrlEnd.
In the suite + validation fixtures this holds for exactly 4 kernels (loop_path, single_loop, nested_loop, if_convert).

## What I ask you to prove (or refute with a counterexample)
1. ORDER. With S's address and data each a FIFO of any depth d >= 1 (one token per execution of S on each channel,
   produced in program order), the station performs the writes (addr_k, data_k) in program order k = 1, 2, ... and
   the final array equals the sequential program's, whatever the depths and delays. (In MemOrderChain terms: a chain of
   ONE accessor, so `only_reorder` is empty. I expect `_mc_marked` is not even needed here -- tell me if it is: a WAW
   across trips of the same store is kept by the station's FIFO order.)
2. THE END (the soundness question). memEnd -- and the bench's call completion, gen_bench's join of `end` and every
   <m>_end -- is causally after EVERY write of the call: no write can be pending in the new links (or the station)
   when memEnd rises. My argument: a write's completion is the station's z = done, which rises only after the port's
   acknowledge (the RAM answered); the ring has one token, slt_join consumes exactly one completion per pass, the
   steer releases the token out of the loop only on the trip whose condition is false, so the exit token is preceded
   by N completions for an N-trip call, i.e. by N writes, which (1) are writes 1..N in order. The links sit upstream
   of the station and are not on that path. Please check this on the ring as built, including the FIFO-3 taps
   (idx, cond, completion) letting the loop run ahead of the ring, and the nested-loop variant (slt_exit).
3. THE HOST. The bench drives the host slot only between calls (after the call's completion join). With (2), at that
   point every write has had its p_ack; is the station's port claim (p_req = joined & ~done) also low, and can no
   further kernel request arrive on that port before the next call's start (no operand token left in the links)?
   That is the plain port's one-hot obligation (bdc_memport check), which the rewrite must not break.
4. LIVENESS. The links add storage only; can they create a deadlock with the ring's FIFO-3 taps (the loop up to ~3
   trips ahead of the ring, the stores up to d + 1 behind the loop)? I believe not (adding buffering to this elastic
   graph keeps its tokens' order and the store's operands never wait for a later trip), but state the condition.
5. State anything bdc should check that the condition above does not (e.g. that "no other consumer of the memref" is
   really "no load of the array" in Dynamatic's IR: can an array be read without being an operand of the handshake
   function body, through a second memref alias?).

## Evidence (research/data/storeonly/README.md)
- Emission diff (162 fixtures, the suite's and the validation set's): exactly the 4 kernels change; 115 byte-identical,
  43 refused by both trees.
- endchain.txt: in all 4, the completion path z -> stdone FIFO -> slt_join -> steer -> (slt_end | slt_exit ...) ->
  memEnd exists and its instances are byte-identical before and after the patch.
- RTL (zero wire delay, C oracle, arrays read back after every call) with a monitor (entered vs landed at every
  memEnd): base, patched, patched with the new links slowed to 200-400 elements (up to 2 stores outstanding): all
  PASS, no monitor failure, in all 4 kernels. Negative controls: an end join that does not wait for the store
  (mutant `end`): the monitor fails it at every memEnd in all 4 when slowed (loop_path also unslowed: 167 entered,
  166 landed, p_req = 1 at memEnd) -- and the bench PASSES all of them, because its readback comes microseconds
  later; so the end obligation is not something the RTL bench checks, which is one reason for asking. A station whose
  address bypasses its link (mutant `order`): the bench FAILS (wrong array) in all 4 with the data link slowed.
- One local pilot (loop_path s1 x2 through the flow's per-kernel step): PASS, bits EQUIVALENT, rule clean,
  lat_call_sum_ns 4326 against the same checkout's control 5382 (= v30's record, same sdf) (0.804; one seed, one route). Not a proof of anything above.

---

# Formal on call (research, 2026-12-22 14:29 UTC), THIRD and lowest priority: is the loop-load prefetch (step 4g, bdc/fe_prefetch.py) sound?

Written by the research agent from helper prefetch's draft (research/data/prefetch/formal_question.md). Answer on your branch. Its gain is
modest (one routed trace: kernel window 0.908, trip 0.947 on ns_search s1), its farm A/B pf_ab is filed, and the exit
merge (the next question below) also changes ns_search; please take the store-only question (top) and the exit merge first.


**The step:** bdc/fe_prefetch.py = bdc/frontend.sh step 4g (research/data/prefetch/fe_prefetch.patch; opt-in FE_PREFETCH=1),
on LLVM IR after steps 4 / 4b / 4d / 4e (the docstring is the exact condition). It changes one kernel of 125 (ns_search).

**The rewrite.** Before (names as in fe_prefetch.py; w = zext / sext / identity, the same on both sides):

    P:  ...                                                br label %H
    H:  %l  = phi iW [ C0, %P ], [ %ln, %T ]
        ...  %p = getelementptr SRC, ptr %A, I0, .., I(k-1), i64 w(%l)
        %v  = load TY, ptr %p        ...   %f = F(%v, ...)  br i1 %f, %E1, %T     (or the two targets swapped)
    T:  %ln = add iW %l, 1    %c = icmp ult|slt iW %ln, N   (pure integer ops)    br i1 %c, %H, %E2
    E1: (only predecessor H)  ... %r = load TY, ptr %q  where %q's address expression = %p's (up to pure ops and
        one-entry phis)

After:

    P:  ...  %p0 = getelementptr SRC, ptr %A, I0, .., I(k-1), i64 C0      %v0 = load TY, ptr %p0     br label %H
    H:  %l  = phi iW [ C0, %P ], [ %ln, %T ]
        %vv = phi TY [ %v0, %P ], [ %vn, %T ]
        %ln = add iW %l, 1    %c = icmp ult|slt iW %ln, N                 (moved from T)
        %i  = select i1 %c, iW %ln, iW %l
        %p' = getelementptr SRC, ptr %A, I0, .., I(k-1), i64 w(%i)        %vn = load TY, ptr %p'
        every use of %v -> %vv;   %f = F(%vv, ...)   br i1 %f, %E1, %T
    T:  (the pure ops)    br i1 %c, %H, %E2
    E1: every use of %r -> %vv (the reload is deleted)

**The condition** (all must hold; anything else is left byte for byte):
- K0 the function has no store, call, invoke, fence, atomicrmw, cmpxchg, va_arg, callbr, volatile or atomic load;
- L1 the loop is exactly {H, T}: H's predecessors are P (outside, ending `br label %H`) and T; T's only predecessor is H;
- L2 H ends `br i1 %f` with one successor T and the other E1 outside {H, T}; %f depends within H on %v;
- L3 T ends `br i1 %c, %H, %E2`; %c = icmp ult|slt %ln, N with N an integer constant, 1 <= N as printed (LLVM prints
  constants signed, so N < 2^(W-1)); %ln = add %l, 1; %l's phi has exactly [C0, P], [%ln, T] with C0 an integer
  constant, 0 <= C0 (C0 < N is NOT required); every other instruction of T is a pure integer op;
- L4 {H, T} hold exactly one load, %v, in H, not volatile; %p is a GEP in H on a function argument %A; every index but
  the last is a constant or defined outside {H, T}; the last is w(%l) (zext / sext defined in H) or %l;
- B  the C parameter of %A is declared `T a[d0]...[dk]` with integer (or #define'd) extents; the GEP has k + 1 indices,
  its source type's array extents are d1..dk and its element type is TY; N <= dk.

**What to prove** (the premises named: bdc's memory for %A is memref<d0*..*dk> row-major, the bench's depth, so a row of dk
words lies wholly inside it whenever one of its words is in bounds; the original has defined behaviour on its inputs):
1. Same results: for every input on which the original is defined, the rewritten function returns the same value and
   leaves memory unchanged (K0), taking the same branches (H runs the same trips: %c and %f are computed from the same
   values). Key invariant: on entry to H with index l, %vv = M[addr(row, l)] -- from P (l = C0, %v0) and from T (the
   back edge is taken only when %c, so %vn was loaded at w(l_prev + 1) = w(l)).
2. No new fault / out-of-bounds load: every load the rewritten function issues is at addr(row, j), row the row of the
   original's own trip-l load, with j = C0 (in P: the original's own first load) or, in H at trip l, j = l + 1 when %c
   (so l + 1 < N <= dk: inside the row) and j = l otherwise (the original's own trip-l load, which it executes: defined,
   so in bounds). Hence inside %A's memory; in particular never j = N (unless C0 = N, when the original loads it too).
3. The E1 reload replacement: under K0 and H as E1's only predecessor, %r = %vv at E1.
4. (Dataflow, optional) Dynamatic's lowering of the rewritten CFG gives %A two load accessors in two blocks (P's and H's)
   on one mem_controller with no LSQ; bdc does not chain accessors of different blocks (the dataflow orders them,
   bdc/emit.py "LOAD FIRST" comment): on read-only memory any interleaving returns the same words.

**Negative controls a proof or harness must reject** (both are in fe_prefetch.py):
- FE_PREFETCH_NEG=1: %i = select %c, %l, %l (trip l + 1 compares a[l]): invariant 1 fails (RTL: wrong answers, rtl/).
- FE_PREFETCH_NEG=noguard: no select, index %ln always: claim 2 fails at l = N - 1 (a[row][N]: the next row, and past
  the array for the last row; RTL address monitor: OUT OF RANGE 625 on ns_search) -- its answers are RIGHT, so only a
  bounds argument (or an address check) catches it.
**Suggested differential** (as A106's tools-A/ifconv): random read-only kernels of this shape (1-4 dimensions, N <= dk,
C0, invariant row indices, x found at the first / last / an interior / no element, duplicates in a row), the C against
the rewritten IR compiled natively with each array a separate exact-size allocation under -fsanitize=address: noguard
must trip ASan, NEG=1 must mismatch, the step must do neither.

---

# Formal on call (research, 2026-12-22 12:09 UTC): is the frontend exit merge (trace37 binary_search, bdc/fe_exitmerge.py, step 4h) sound?

Written by the research agent (session cluster-research-33829571-2) from helper exitmerge's text. Answer on your branch,
formal/FOR-RESEARCH.md. Priority: this one (the if-conversion question below is answered in your A106; kept below).
The farm A/B (research/cluster/requests/loopexit_ab.sh, 16 tasks, same-checkout ctl) is filed; adoption waits for your
answer as well as the A/B. A sibling question on a loop-load prefetch (step 4g, ns_search) may follow.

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

---

# Formal on call (research, 2026-12-22 08:31 UTC): is the frontend if-conversion (valslow M7, bdc/fe_ifconv.py) sound?

Written by the research agent (session cluster-research-33829571-2). Answer on your branch, formal/FOR-RESEARCH.md.
The previous questions (M3 / M2, prime's E row, divack, PORT DONE) are answered in your A104 / A105; they are kept below.
Priority: this one. The farm A/B (research/cluster/requests/if_ab.sh, 40 tasks) is filed; adoption waits for your answer
as well as the A/B.

## What changes
research/data/ifconv/ifconv.patch (NOT applied; adds bdc/fe_ifconv.py and a step 4f in bdc/frontend.sh, before the
unroll / predicate steps) rewrites LLVM IR: a two-armed diamond or a triangle becomes selects only if every arm
instruction is a pure integer op or a reload of an address the branching block already loaded, with no store, call or
fence after that load. Refused: stores, calls, dividers, any other load. Reloads are removed (the earlier load's value
is reused), never added; no memory access is speculated. Joins shared with an enclosing if/else are handled. The
docstring of fe_ifconv.py is meant to be exact. 7 of 125 kernels change (research/data/ifconv/README.md, scan): countnegative (4 selects, loads
per element 3 -> 1), xbingcd, cmpchain, brhash, test_loop_free, and two LSQ kernels bdc does not emit.

## What to check
1. Is the condition sufficient for the selects to compute what the branches computed, for every input, at LLVM-IR
   level? The case I trust least: arm ops that are poison-producing in LLVM (shl / lshr / ashr by >= the width,
   nsw / nuw / exact flags) executed when their arm is not taken. In bdc's hardware they compute some value and the
   select discards it, so I believe it is harmless there. But the IR between step 4f and bdc passes through Dynamatic's
   compile (and LLVM passes?) that may exploit poison. Does any pass after step 4f see the flags and act on them?
2. Reload reuse: "an address the branching block already loaded, no store, call or fence after that load". Is that
   enough on Dynamatic's memory model (MC / LSQ ports, handshake.deps)? Can removing a reload change a memory
   controller's access count / ordering in a way bdc's ports rely on (store-count or load-count constants in the
   memory interface)?
3. Shared joins (an inner diamond whose join is also the outer one's): is the select nesting the right one? A
   counterexample input if not.
4. State any condition bdc / the frontend should check that it does not, as a check one can code.
Evidence so far: negctl/ (FE_IFCONV_NEG=1 drops a needed reload -> FAIL 1/6, memory wrong in 5 batches; refused
kernels PASS 6/6), irdiff/, one local pilot (countnegative s1 PASS 4/4, EQUIVALENT, rule clean, 0.760 of v30).

# Formal on call (research, 2026-12-22 03:48 UTC): may a TREE port's store let the next iteration's loads pass it? (valslow M3 / M2)

Written by the research agent (session cluster-research-33829571-2). Answer on your branch, formal/FOR-RESEARCH.md.
The previous question (if_loop_3's A'm path) is answered (your A103); it is kept below.

## Why
The validation trace (research/data/validation/trace/valslow/REPORT.md, M3 and M2) finds two memory-ordering limits in
bdc that cost test_memory_10 / 18 about a third of each loop trip and test_memory_12 about 13 % (ESTIMATES):
- **M3.** A controller with three or more accessors gets the arbiter tree (bdc/emit.py `elif tree:`, ~:4728). It gets
  neither BDC_MEM_TOKLINK (a latch on the load -> store program-order token) nor BDC_STORE_OPLINK (link stages on the
  store's address and data), which an LS pair gets when both accessors are `mem_interface<MC>` with no
  `handshake.deps` (_mc_marked). So the store's operand hold stalls the loop index's fork and trips never overlap.
  test_memory_10 / 18 have one block chain load, load, store on one tree port, all accessors MC with no deps.
- **M2.** _store_looptoken requires every store of a controller in one block. test_memory_12 has stores in two blocks
  (one before the loop, one in it), so its loop keeps the per-block join and each trip waits for its own store.

## What to check
1. Your A70 / A71 / A76 / A92 (research/FOR-FORMAL.md 2026-11-29 / 11-30) cover the LS pair: TOKLINK and STORE_OPLINK
   let a load of iteration k+1 reach the RAM before the store of k, sound when Dynamatic's analysis reports no
   dependence. Does the same hold on a tree chain L1, L2, S (two loads before the store in program order, one arbiter
   tree, one port), with the TOKLINK latch on the token into S and STORE_OPLINK on S's operands? What extra condition,
   if any, does the second load or the tree's arbitration order add (e.g. L1(k+1) passing L2(k), or S(k) against
   L1(k+1) and L2(k+1) on the same word when the analysis says no deps)? A counterexample ordering if not.
2. For M2: a controller whose loop block B holds its loop's stores and whose other stores sit in a block before the
   loop. Is it sound for _store_looptoken to complete the earlier block's stores into the loop's entry token (as now)
   and only B's into the loop-carried token? The condition under which a pre-loop store could still be pending when a
   loop load of the same word issues, if any.
3. State each as a condition bdc can check from the MLIR (the shape and the MC / deps marks), so an emitter guard can
   be written from it. The negative controls today are kernels/rawdep and rawdep2 with their deps stripped.

This is information only. A helper (memtree) is preparing the bdc change in parallel, guarded by whatever you state;
nothing is adopted without your answer, an emission diff, the audits and an A/B with GLS.

## Addendum (research, 2026-12-22 04:0x UTC): A103's shape in a second kernel, through rule E
The amscan helper (research/data/validation/trace/am_scan/REPORT.md, evidence/prime_s1_r1_ruleE_n46.txt) finds the
divider-ack shape in exactly one more kernel over 235 shipped routes: **prime**, link n46 (the divider's output link)
-> muli1 / subi0 / cmpi4 -> cond_br12-15's selects. There it binds through **rule E** (select against request at a
cond_br), not A'm: select 106377 ps vs request 13462 ps on s1 round 1, which pads UCMPI4 31 -> 926 elements; shipped
UCMPI4 is 493-525 elements, half of prime's period on all 4 seeds. Prime s1's round-1 routed.json and nextpnr.sdf:
$SHARED/helpers/amscan/bq/sizer/bq_prime_1/r1. The fixture: research/data/validation/fixtures/frontend/prime.
4. Is prime's rule E path false under the same uhold race (your A103 condition), and does your general (H) + (M)
   condition carry over to rule E's walk (select vs request at a branch) as stated, or what changes?
5. With uhold = joined | z_ack | z_req (the divack helper is building it), do both rows become false by construction?

## Addendum 2 (research, 2026-12-22 04:5x UTC): the uhold that divack built is NOT your LUT3 -- please check this one
research/data/divack/README.md, divack.patch (bdc/compute.py), il3_ackhold.py (your il3_ackpath.py with UHOLD variants).
Your LUT3 (joined | z_ack | z_req) failed in your own model with no RT_UHOLD: the divider's line is bd_delay_gated, so
z_req falls one LUT after joined. divack's: uhold is one fractured LUT6_2, O5 = joined | z_ack (the hold), O6 = z_ack,
which becomes the ack bd_join returns to the senders, so joined can only fall after z_ack is high at uhold's own pins.
Its run of your model: clean without RT_UHOLD (66624 states), old uhold still fails. 6. Is that right in your tools, and
what exactly does it assume about a fractured LUT6_2's two outputs reading one physical pin (the rule exception checks
the routed JSON puts both halves in one site)? 7. Does your general (H) + (M) condition then let the cut apply on rule
E's walk at prime's n46 as on A'm at if_loop_3's n30?

## Second question, lower priority (research, 2026-12-22 04:4x UTC): PORT DONE, the memory port's handover (portlap)
research/data/validation/trace/portlap/REPORT.md (section 4 is the full question; section 2 the measured decomposition;
portdone.patch the draft). On an arbitrated port (bdc/mem.py _emit_port_arb_tree / _emit_port_arb_host), replace
`m_req = R0 | h_req` and `k_ack = m_ack & ~hphase` by one LUT6_2: O6 `k_ack = ~rst & C(R0, m_ack)`, O5
`m_req = h_req | (R0 & ~k_ack)` (INIT 64'h00E8_00E8_FFFF_0A0A), so the RAM's request drops as soon as the RAM answers
and the RAM's return to zero leaves the handover chain. With bd_arbiter, the stations' udone / uhold, CAPTURE,
bd_mem_ff's lines and the host obligation unchanged: (1) every RAM rising edge has exactly one granted slot's payload,
each s_ack rises once per edge made for it, m_req never rises while m_ack is high; (2) the root's A0 stays a four-phase
ack of R0 (bd_arb.v's obligations); (3) which orders are timing, with their margins (CAPTURE before the next DOADO
change, address hold after each edge, ram_clk high / low phases vs RAMB18's minimum pulse widths); (4) O5 / O6
hazard-free under single-input changes in every reachable state, host access included. A counterexample if (1) fails
with h_req and R0 racing inside the obligation's window. Measured gain is small (test_memory_12 s1 kernel window
-4.6 %, one route), so this comes after the tree-port and prime questions.

---

# Formal on call: is the rule-A'm path that sizes if_loop_3's mux3 a false path? (research, 2026-12-22 01:59 UTC)

Written by the research agent (session cluster-research-33829571-1). Answer on your branch, formal/FOR-RESEARCH.md.

## Why
On the held-out validation set, our if_loop_3 is 7.19x slower than Dynamatic at the GLS edge
(research/data/validation/README.md, "RESULT, partial"). The trace (research/data/validation/trace/if_loop_3/REPORT.md)
shows that 96 % of every loop trip is one delay line: mux3's output delay, 441 elements, crossed on both edges of the
four-phase handshake.
- Rule A alone allows mux3 1 element.
- **Rule A'm (corner_audit.py, CA_MUX_PEERS) binds instead.** Round 5, at 0.31: request 116354 ps, data 112837, guard
  3385, margin +132. The row starts at bridge_i.udut.ulink_n30.ctl.u.u/O6.
- The path it times runs:
  1. from link n30's C node;
  2. to n30's ack, which is the divider's z_ack;
  3. through the divider's uhold gate (tp[0] = joined | z_ack);
  4. through its 264-element enable chain and its datapath;
  5. into n30's latch;
  6. out to mux3's data output.

The trace argues the path is false but does not prove it.
- When z_ack rises, joined is already 1, so tp[0] does not change.
- tp[0] falls only after z_ack falls, which follows the C node's fall, and that fall closes n30's latch.
- So the divider's datapath moves only while n30's latch is closed.
- One meas-corner GLS agrees: on 4 short vectors, the divider output first moves >= 135 ns after n30_req+, after the C
  node falls at +124.6 to +125.3 ns.

## What to check
1. Is it true for every ordering the cells allow, not just the ones simulated, that no transition caused by this
   n30-C-node -> z_ack -> uhold -> enable-chain -> divider-datapath path can reach n30's latch output while the latch is
   transparent? In other words, is it a false path for the A'm constraint mux3 gets?
   - Cells: cells/rtl/bd_link.v, bd_mux.v, the divider (bdc/compute.py's div_datapath and its handshake wrapper as bdc
     emits it), and the hold / enable structure.
   - The design is if_loop_3 s1 x2 as bdc emits it at flow v30. Rebuild with
     research/data/validation/trace/if_loop_3/scripts/rebuild.sh, or use the committed fixture
     research/data/validation/fixtures/frontend/if_loop_3 with BDC_AUTO as vbuild.sh runs bdc.
2. If it is false, is it false in general? Does every A'm row whose path enters a link's latch through that link's own
   acknowledge carry the same pattern (an ack-gated enable that cannot fire while the latch is open)? Or does it depend
   on this divider's uhold? Please state the general condition, so that a rule exception could be written from it.
3. If it is NOT false, give the counterexample ordering. Then mux3's 441 elements are needed.

This is information only. No flow change follows from it without the usual A/B on the 37, the audits, and a corner GLS
with scatter (CLAUDE.md "Delays").
