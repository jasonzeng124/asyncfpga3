# exithold: the predicated form's holds after the loop, on the 9 while-loop kernels (2026-12-06) -- NEGATIVE

**Why.** On fill's generated store form (research/data/storegen), moving the hold of the value used after the loop from
the loop body (a select every trip) to the exit block took RTL call cycles at 500 ps per arc from 1078 to 715. The
while-loop kernels of step 4e hold their live-out values in the loop every trip too, so the same move was tried on them.

**The knob.** bdc/fe_predicate.py FE_PRED_EXITHOLD=1 (opt-in; unset unchanged): FE_PRED_RAWPHI=1's form, plus
exit_holds. Each exit block's lcssa phi of a held value becomes K phis of the copies' values and K-1 phis of the go flags,
and the hold chain of selects runs there. FE_PRED_EXITHOLD=neg, the negative control, reads go_{c+1} where go_c belongs,
which is wrong when the source loop stops exactly at copy c + 1.

**Checks.**
- The frontend makes all 9 (fexh.sh; no LSQ).
- RTL against the C (rtl_xh.sh, rtl/results.txt; the flow's own vectors and oracle per kernel): 9 / 9 PASS in plain,
  flow and flow500.
- The negative control (rtl/neg.txt) FAILS on collatz 4/17, isprime 12/18, iterative_division 7/15 and sqrtsub 5/13.
  It passes on gcd 8/8.

**Result (pred_rtl500.txt): slower, so not filed.** Against the K = 4 flow fixture:
- RTL-500 geomean 1.140; rawphi alone is 1.063.
- Slower on every kernel (iterative_division 1.003 up to gcd 1.291).

At K = 4 a live-out value leaves the loop as four values and three flags, every trip. That is 7 exit branches where the
in-loop hold has 1, and each one's fork waits for the trip's branch condition. At fill's K = 2 the count is 3 against 1,
and there the in-loop select was the larger cost. The store form keeps its exit holds; the while-loop form does not
take them. The RTL-500 model is crude, but nothing here points the other way, so no route was spent on it.
