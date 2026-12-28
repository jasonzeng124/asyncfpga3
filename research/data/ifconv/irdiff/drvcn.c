#include <stdio.h>
#include <stdlib.h>
void countnegative(int Array[20][20], int result[4]);
static void ref(int Array[20][20], int result[4]) { int Ptotal=0,Ntotal=0,Pcnt=0,Ncnt=0;
  for (int o=0;o<20;o++) for (int i=0;i<20;i++) if (Array[o][i] >= 0) { Ptotal += Array[o][i]; Pcnt++; } else { Ntotal += Array[o][i]; Ncnt++; }
  result[0]=Ptotal; result[1]=Pcnt; result[2]=Ntotal; result[3]=Ncnt; }
int main(void) { int bad=0; srand(3);
  for (int k=0;k<5000;k++) { int A[20][20], r[4], e[4]; for (int o=0;o<20;o++) for (int i=0;i<20;i++) A[o][i] = rand()%200001 - 100000;
    if (k == 1) for (int o=0;o<20;o++) for (int i=0;i<20;i++) A[o][i] = -1;
    countnegative(A, r); ref(A, e); for (int j=0;j<4;j++) if (r[j]!=e[j]) bad++; }
  printf("countnegative differential: %d mismatches over 5000 matrices\n", bad); return bad != 0; }
