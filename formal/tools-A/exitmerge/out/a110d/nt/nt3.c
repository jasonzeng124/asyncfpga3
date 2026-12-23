#include "nt3.h"
int nt3(in_int_t p, in_int_t q) {
  int a = p, b = q, c = p ^ q;
  if (p > q) {
    if (p > 0) { a = 1; b = 2; c = 3; }
  } else { a = 5; b = 6; c = 7; }
  return a * b + c;
}
