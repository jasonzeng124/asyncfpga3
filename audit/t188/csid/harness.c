#include <stdio.h>
typedef int in_int_t;
int quadrec(in_int_t x, in_int_t n) {
  unsigned a = (unsigned)x, b = 0x6a09e667u, c = 0xbb67ae85u, d = 0x3c6ef372u;
  for (int i = 0; i < n; i++) {
    unsigned t = a + (b ^ c) + (d >> 3);
    a = b;
    b = c;
    c = d;
    d = t;
  }
  return (int)(a ^ (b << 1) ^ (c << 2) ^ (d << 3));
}
int main(void){ unsigned x, n; while (scanf("%u %u", &x, &n) == 2) { int r = quadrec((int)x, (int)n); printf("%u %u %u\n", x, n, (unsigned)r); } return 0; }
