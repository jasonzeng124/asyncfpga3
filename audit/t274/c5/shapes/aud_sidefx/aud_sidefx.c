#include "aud_sidefx.h"
#include "dynamatic/Integration.h"
int aud_sidefx(in_int_t a, in_int_t n) {
  unsigned s = (unsigned)a;
  while (n-- > 0)
    s = (s << 1) ^ (s >> 3) ^ (unsigned)n;
  return (int)(s + (unsigned)n * 7u);
}
int main(void) { in_int_t a = 5, n = 9; CALL_KERNEL(aud_sidefx, a, n); return 0; }
