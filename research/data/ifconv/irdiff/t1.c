/* nested: outer if/else, inner if/else in each arm, 4 accumulators, reloads */
void t1(int A[20], int r[4]) { int p=0,q=0,s=0,t=0;
 for (int i=0;i<20;i++) { if (A[i] >= 0) { if (A[i] > 5) { p += A[i]; q++; } else { p -= A[i]; t++; } } else { s += A[i]; t += 2; } }
 r[0]=p; r[1]=q; r[2]=s; r[3]=t; }
