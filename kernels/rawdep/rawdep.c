//===- rawdep.c - NEGATIVE CONTROL: a read-after-write through memory across iterations -*- C -*-===//
//
// NOT A SUITE KERNEL (not in research/tools/suite/kernels.txt). It exists to show that BDC_STORE_LOOPTOKEN=2 rests on
// Dynamatic's dependence analysis (research/data/storetoken/README.md): iteration i reads a[i - 1], which iteration
// i - 1 wrote, so the next iteration's load must follow this iteration's store. Dynamatic's frontend gives `a` an LSQ
// (bdc lowers none, so bdc/frontend.sh's output is refused); research/tools/suite/dyn_forcemc.sh gives it a plain MC,
// where only bdc's per-block completion join keeps the order. With the join the answers must be right; with the
// join replaced by the loop-carried token (and the analysis's deps list stripped so =2 accepts it) a load that
// overtakes the previous store reads the old word and the answer must be wrong.
//
//===----------------------------------------------------------------------===//
#include "rawdep.h"
#include "dynamatic/Integration.h"

int rawdep(inout_int_t a[N], in_int_t n) {
  int s = 0;
  for (int i = 1; i < n && i < N; i++) {
    int v = a[i - 1] * 3 + i;
    a[i] = v;
    s = s + v;
  }
  return s;
}

int main(void) {
  inout_int_t a[N];
  for (int i = 0; i < N; i++) a[i] = 7 * i - 40;
  in_int_t n = 20;
  CALL_KERNEL(rawdep, a, n);
  return 0;
}
