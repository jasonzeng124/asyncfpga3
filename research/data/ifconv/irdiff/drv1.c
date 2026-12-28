#include <stdio.h>
#include <stdlib.h>
void t1(int A[20], int r[4]);
void t1_ref(int A[20], int r[4]) { int p=0,q=0,s=0,t=0;
 for (int i=0;i<20;i++) { if (A[i] >= 0) { if (A[i] > 5) { p += A[i]; q++; } else { p -= A[i]; t++; } } else { s += A[i]; t += 2; } }
 r[0]=p; r[1]=q; r[2]=s; r[3]=t; }
int main(void) { int bad = 0; srand(7);
 for (int k = 0; k < 20000; k++) { int A[20], r[4], e[4]; for (int i = 0; i < 20; i++) A[i] = rand() % 41 - 20;
   t1(A, r); t1_ref(A, e); for (int j = 0; j < 4; j++) if (r[j] != e[j]) bad++; }
 printf("t1 differential: %d mismatches over 20000 arrays\n", bad); return bad != 0; }
