#include "t_bso.h"
#include "dynamatic/Integration.h"
int t_bso(in_int_t search, in_int_t a[N]) {
  int evenIdx = -1; int oddIdx = -1;
  for (unsigned i = 0; i < N; i += 2) { if (a[i] == search) { evenIdx = (int)i; break; } }
  for (unsigned i = 1; i < N; i += 2) { if (a[i] == search) { oddIdx = (int)i; break; } }
  int done = -1; if (evenIdx != -1) done = evenIdx; else if (oddIdx != -1) done = oddIdx;
  return done;
}
int main(void) {
  in_int_t a[N]; in_int_t x = 3; in_int_t n = N;
  for (int i = 0; i < N; i++) a[i] = i;
  CALL_KERNEL(t_bso, x, a);
  return 0;
}
