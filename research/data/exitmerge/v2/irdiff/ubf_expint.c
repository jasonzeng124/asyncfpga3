/* ubf_expint.c: reads candidate (n, x) lines on stdin, prints those on which kernels/expint/expint.c is UB-free under gcc's
   -fsanitize=undefined -fno-sanitize-recover=all (one fork per input; the child aborts at the first UB). */
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>
int expint_ub(int n, long x);
int main(void) { int n; long x; while (scanf("%d %ld", &n, &x) == 2) { pid_t p = fork();
  if (p == 0) { freopen("/dev/null", "w", stderr); volatile int r = expint_ub(n, x); (void)r; _exit(0); }
  int st; waitpid(p, &st, 0); if (WIFEXITED(st) && WEXITSTATUS(st) == 0) printf("%d %ld\n", n, x); } return 0; }
