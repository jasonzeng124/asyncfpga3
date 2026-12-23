#include "aud_innerbrk.h"
#include "dynamatic/Integration.h"
int aud_innerbrk(in_int_t a, in_int_t n) {
  unsigned s = 0;
  for (int i = 0; i < n; i++) {
    unsigned x = (unsigned)(a + i);
    for (int j = 0; j < 8; j++) {
      if ((x & 7u) == 3u)
        break;
      x = (x >> 1) ^ (x * 5u);
    }
    s += x;
  }
  return (int)s;
}
int main(void) { in_int_t a = 5, n = 9; CALL_KERNEL(aud_innerbrk, a, n); return 0; }
