#include "aud_nestz.h"
#include "dynamatic/Integration.h"
int aud_nestz(in_int_t a, in_int_t n) {
  unsigned s = 0;
  for (int i = 0; i < n; i++) {
    int m = (i ^ a) & 3;
    for (int j = 0; j < m; j++)
      s = (s ^ (unsigned)j) + (unsigned)a;
    s = s * 3u + (unsigned)i;
  }
  return (int)s;
}
int main(void) { in_int_t a = 5, n = 9; CALL_KERNEL(aud_nestz, a, n); return 0; }
