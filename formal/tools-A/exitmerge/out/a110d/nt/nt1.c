#include "nt1.h"
int nt1(in_int_t p, in_int_t q) {
  int x, y, z;
  if (p > 0) {
    x = 1; y = 2; z = 3;
    if (q > 0) { x = 4; y = 5; z = 6; }
  } else { x = 7; y = 8; z = 9; }
  return x * 100 + y * 10 + z + p;
}
