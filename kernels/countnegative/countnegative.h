#ifndef COUNTNEGATIVE_COUNTNEGATIVE_H
#define COUNTNEGATIVE_COUNTNEGATIVE_H
/* the original's dimension and matrix type */
#define MAXSIZE 20
typedef int matrix [ MAXSIZE ][ MAXSIZE ];
typedef int in_int_t;
typedef int out_int_t;
/// TACLeBench countnegative_sum(): result = {sum of elements >= 0, their count, sum of elements < 0, their count}.
void countnegative( int Array[ MAXSIZE ][ MAXSIZE ], int result[4] );
#endif
