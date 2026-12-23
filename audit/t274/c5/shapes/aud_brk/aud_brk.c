#include "aud_brk.h"
#include "dynamatic/Integration.h"
int aud_brk(in_int_t a, in_int_t n) {
  unsigned x = (unsigned)a;
  int i;
  for (i = 0; i < n; i++) {
    if ((x & 0xFu) == 0xAu)
      break;
    x = x * 1103515245u + 12345u;
  }
  return (int)(x ^ ((unsigned)i << 20));
}
int main(void) { in_int_t a = 5, n = 9; CALL_KERNEL(aud_brk, a, n); return 0; }
