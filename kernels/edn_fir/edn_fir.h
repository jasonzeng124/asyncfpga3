#ifndef EDN_FIR_EDN_FIR_H
#define EDN_FIR_EDN_FIR_H
/* libedn.c's sizes */
#define N 100
#define ORDER 50
typedef short in_int_t;
typedef int out_int_t;
/// Embench edn fir(): output[i] = (sum_j array1[i + j] * coeff[j]) >> 15 for i < N - ORDER, j < ORDER.
void edn_fir (short array1[N], short coeff[ORDER], int output[N - ORDER]);
#endif
