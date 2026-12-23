#include "nt2.h"
int nt2(in_int_t p, in_int_t q) {
  int x = 0, y = 0, z = 0, w = 0;
  for (int i = 0; i < 8; i++) {
    if (((p >> i) & 1) != 0) {
      if (((q >> i) & 1) != 0) { x = 11; y = 12; z = 13; w = 14; break; }
      x = 21; y = 22; z = 23; w = 24; break;
    }
    p = p + q;
  }
  return x * 1000 + y * 100 + z * 10 + w + p;
}
