#include "aud_ret.h"
#include "dynamatic/Integration.h"
int aud_ret(in_int_t a, in_int_t n) {
  unsigned x = (unsigned)a;
  for (int i = 0; i < n; i++) {
    if ((x & 0xFu) == 0xAu)
      return (int)x;
    x = x * 1103515245u + 12345u;
  }
  return (int)(x ^ 0x5A5A0000u);
}
int main(void) { in_int_t a = 5, n = 9; CALL_KERNEL(aud_ret, a, n); return 0; }
