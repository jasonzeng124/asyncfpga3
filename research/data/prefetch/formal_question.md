# Formal question (prefetch helper, 2026-12-22; for the research agent to post to formal): is step 4g sound?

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
