#include "aud_wbrk.h"
#include "dynamatic/Integration.h"
int aud_wbrk(in_int_t a, in_int_t n) {
  unsigned x = (unsigned)a;
  int i = 0;
  while (1) {
    x = x * 1103515245u + 12345u;
    i++;
    if ((x & 0x7u) == 0x3u || i >= 40)
      break;
  }
  return (int)(x + (unsigned)i);
}
int main(void) { in_int_t a = 5, n = 9; CALL_KERNEL(aud_wbrk, a, n); return 0; }
