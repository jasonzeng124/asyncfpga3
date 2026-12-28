// test shim (LD_PRELOAD): rename() as libc's, but after the Nth rename onto a *.ckpt file the process dies at once with
// _exit(9) -- a SIGKILL right after a checkpoint, with the simulator binary itself unchanged (its bytes are in the key).
// CK_DIE_AFTER=N (the test harness's own variable).
#define _GNU_SOURCE
#include <dlfcn.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
static int n;
int rename(const char *a, const char *b) {
    int (*real)(const char *, const char *) = (int (*)(const char *, const char *))dlsym(RTLD_NEXT, "rename");
    int r = real(a, b);
    size_t l = strlen(b);
    const char *e = getenv("CK_DIE_AFTER");
    if (r == 0 && e && l > 5 && !strcmp(b + l - 5, ".ckpt") && ++n == atoi(e)) _exit(9);
    return r;
}
