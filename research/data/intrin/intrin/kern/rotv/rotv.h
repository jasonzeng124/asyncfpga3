#ifndef ROTV_ROTV_H
#define ROTV_ROTV_H
typedef int in_int_t;
/// four rotates of x left by s, s + 13, s + 26, s + 39 (each modulo 32), each followed by an xor with i * 0x9e3779b9
int rotv(in_int_t x, in_int_t s);
#endif
