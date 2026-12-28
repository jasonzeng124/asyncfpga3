#include <stdio.h>
int sw(int n, int *a, int x, int s);
int main(void) { int a[4] = {1, 2, 3, 4}; printf("s=7: %d (C: 9)   s=0 found: %d (5)   s=0 none: %d (5)\n", sw(4, a, 3, 7), sw(4, a, 3, 0), sw(4, a, 99, 0)); return 0; }
