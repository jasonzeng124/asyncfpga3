/* B stores between its load and the branch: the reload in the arm must NOT be reused */
void t2(int A[20], int B[20], int r[4]) { int p=0,q=0,s=0,t=0;
 for (int i=0;i<20;i++) { int x = A[i]; B[i] = x + 1; if (x >= 0) { p += A[i]; q++; } else { s += A[i]; t++; } }
 r[0]=p; r[1]=q; r[2]=s; r[3]=t; }
