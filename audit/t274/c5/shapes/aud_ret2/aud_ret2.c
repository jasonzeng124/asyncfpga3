#include "aud_ret2.h"
#include "dynamatic/Integration.h"
int aud_ret2(in_int_t a, in_int_t n) {
  unsigned x = (unsigned)a, s = 0;
  int i = 0;
  do {
    if ((x & 0xFu) == 0xAu)
      return (int)(s + 1u);
    x = x * 1103515245u + 12345u;
    s += x >> 28;
    i++;
  } while (i < n);
  return (int)s;
}
int main(void) { in_int_t a = 5, n = 9; CALL_KERNEL(aud_ret2, a, n); return 0; }
