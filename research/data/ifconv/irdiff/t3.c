/* arm divides by a value that may be 0: refused */
int t3(int A[20], int d) { int p=0,q=0,s=0,t=0; for (int i=0;i<20;i++) { if (A[i] >= 0) { p += A[i] / d; q++; } else { s += A[i]; t++; } } return p+q+s+t; }
