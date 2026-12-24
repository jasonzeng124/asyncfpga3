//===- rotv.c - a rotate by a variable amount (research/data/intrin) -------*- C -*-===//
// TEST KERNEL for bdc/frontend.sh step 4i, not a suite kernel: step 4's instcombine makes
// `(v << (k & 31)) | (v >> ((32 - k) & 31))` an llvm.fshl.i32(v, v, k) with the masks dropped (fshl takes its amount
// modulo 32).  translate-llvm-to-std imports fshl as ((v:v) << k) >> 32 on 64 bits with k NOT reduced modulo 32, so
// without step 4i an amount k >= 32 gives a wrong value.  To build it, copy this directory into a scratch tree's
// kernels/ (frontend.sh finds sources only there and in dynamatic/integration-test); vec.exp is oracle.sh's, from this C.
// Evidence: research/data/intrin/rtl/rotv_HEAD_simcheck.txt (FAIL 14 / 14), rotv_new_simcheck.txt (PASS 14 / 14).
//===------------------------------------------------------------------------===//
#include "rotv.h"
#include "dynamatic/Integration.h"

int rotv(in_int_t x, in_int_t s) {
  unsigned v = (unsigned)x;
  unsigned k = (unsigned)s;
  for (int i = 0; i < 4; i++) {
    v = (v << (k & 31)) | (v >> ((32 - k) & 31));
    v ^= (unsigned)i * 0x9e3779b9u;
    k += 13;
  }
  return (int)v;
}

int main(void) {
  in_int_t x = 0x12345678;
  in_int_t s = 37;
  CALL_KERNEL(rotv, x, s);
  return 0;
}
