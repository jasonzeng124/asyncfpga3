#include "aud_seq.h"
#include "dynamatic/Integration.h"
int aud_seq(in_int_t a, in_int_t n) {
  unsigned s = 0;
  for (int i = 0; i < n; i++)
    s = s * 31u + (unsigned)a;
  int m = (int)(s & 7u) - 2;
  for (int j = 0; j < m; j++)
    s ^= s >> (j + 1);
  return (int)s;
}
int main(void) { in_int_t a = 5, n = 9; CALL_KERNEL(aud_seq, a, n); return 0; }
