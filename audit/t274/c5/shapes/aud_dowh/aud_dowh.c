#include "aud_dowh.h"
#include "dynamatic/Integration.h"
int aud_dowh(in_int_t a, in_int_t n) {
  unsigned x = ((unsigned)a & 0xFFFu) | 1u, c = 0;
  if (n & 1) {
    do {
      x = (x & 1u) ? 3u * x + 1u : x >> 1;
      c++;
    } while (x != 1u && c < 100u);
  }
  return (int)(c * 65536u + (x & 0xFFFFu));
}
int main(void) { in_int_t a = 5, n = 9; CALL_KERNEL(aud_dowh, a, n); return 0; }
