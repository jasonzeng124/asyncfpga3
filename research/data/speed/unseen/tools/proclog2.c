// proclog.so -- LD_PRELOAD process logger (no ptrace: yama ptrace_scope=2 here, and no strace in the image).
// Writes one line per event to $PROCLOG_FILE (O_APPEND, one write() per line):
//   E t_ns pid ppid cpu_ns exe argv...   a new image starts (constructor; cpu_ns = process CPU so far, incl. pre-exec)
//   F t_ns pid ppid cpu_ns               a fork child (pthread_atfork child handler; fork without exec is a process too)
//   X t_ns pid ppid cpu_ns ch_ns rss_kb utime_us stime_us minflt majflt nvcsw nivcsw   the process exits
// cpu_ns = CLOCK_PROCESS_CPUTIME_ID (all threads, the whole process life since fork, across execs);
// ch_ns = getrusage(RUSAGE_CHILDREN) utime+stime (the reaped children's CPU, for the coverage check).
// Not seen: static binaries, processes killed by a signal (no X), subtrees whose env drops LD_PRELOAD.
#define _GNU_SOURCE
#include <sys/syscall.h>
#include <fcntl.h>
#include <pthread.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/resource.h>
#include <sys/types.h>
#include <time.h>
#include <unistd.h>

static char g_path[512];
static pid_t g_exited_pid;  /* per pid, not a flag: a vfork child shares this memory with its parent */

static long long ns(clockid_t c) {
    struct timespec ts;
    clock_gettime(c, &ts);
    return (long long)ts.tv_sec * 1000000000LL + ts.tv_nsec;
}

static void emit(const char *buf, int n) {
    if (!g_path[0] || n <= 0) return;
    int fd = open(g_path, O_WRONLY | O_APPEND | O_CREAT | O_CLOEXEC, 0644);
    if (fd < 0) return;
    ssize_t r = write(fd, buf, (size_t)n);
    (void)r;
    close(fd);
}

static void log_exit(void) {
    pid_t me = getpid();
    if (g_exited_pid == me) return;
    g_exited_pid = me;
    struct rusage ru;
    long long ch = 0, rss = 0, ut = 0, stt = 0, mnf = 0, mjf = 0, nv = 0, niv = 0;
    if (getrusage(RUSAGE_CHILDREN, &ru) == 0)
        ch = (ru.ru_utime.tv_sec + ru.ru_stime.tv_sec) * 1000000000LL + (ru.ru_utime.tv_usec + ru.ru_stime.tv_usec) * 1000LL;
    if (getrusage(RUSAGE_SELF, &ru) == 0) { rss = ru.ru_maxrss; ut = ru.ru_utime.tv_sec * 1000000LL + ru.ru_utime.tv_usec; stt = ru.ru_stime.tv_sec * 1000000LL + ru.ru_stime.tv_usec; mnf = ru.ru_minflt; mjf = ru.ru_majflt; nv = ru.ru_nvcsw; niv = ru.ru_nivcsw; }
    char b[256];
    int n = snprintf(b, sizeof b, "X %lld %d %d %lld %lld %lld %lld %lld %lld %lld %lld %lld\n", ns(CLOCK_REALTIME), (int)getpid(), (int)getppid(),
                     ns(CLOCK_PROCESS_CPUTIME_ID), ch, rss, ut, stt, mnf, mjf, nv, niv);
    emit(b, n);
}

static void on_fork_child(void) {
    char b[160];
    int n = snprintf(b, sizeof b, "F %lld %d %d %lld\n", ns(CLOCK_REALTIME), (int)getpid(), (int)getppid(),
                     ns(CLOCK_PROCESS_CPUTIME_ID));
    emit(b, n);
}

__attribute__((constructor)) static void proclog_init(void) {
    const char *p = getenv("PROCLOG_FILE");
    if (!p || strlen(p) >= sizeof g_path) return;
    strcpy(g_path, p);
    long long t = ns(CLOCK_REALTIME), c = ns(CLOCK_PROCESS_CPUTIME_ID);
    char exe[512];
    ssize_t el = readlink("/proc/self/exe", exe, sizeof exe - 1);
    if (el < 0) el = 0;
    exe[el] = 0;
    char argv[1600];
    int an = 0;
    int fd = open("/proc/self/cmdline", O_RDONLY | O_CLOEXEC);
    if (fd >= 0) {
        ssize_t r = read(fd, argv, sizeof argv - 1);
        close(fd);
        if (r > 0) an = (int)r;
    }
    for (int i = 0; i < an; i++)
        if (argv[i] == 0) argv[i] = 0x1f; else if (argv[i] == '\n' || argv[i] == '\r') argv[i] = ' ';
    while (an > 0 && argv[an - 1] == 0x1f) an--;
    argv[an] = 0;
    char b[2400];
    int n = snprintf(b, sizeof b, "E %lld %d %d %lld %s %s\n", t, (int)getpid(), (int)getppid(), c, exe[0] ? exe : "?", argv);
    if (n >= (int)sizeof b) { n = sizeof b - 1; b[n - 1] = '\n'; }
    emit(b, n);
    pthread_atfork(NULL, NULL, on_fork_child);
}

__attribute__((destructor)) static void proclog_fini(void) { log_exit(); }

void _exit(int status) {
    log_exit();
    syscall(SYS_exit_group, status);   /* what glibc's _exit does; no dlsym (not safe in a vfork child) */
    __builtin_unreachable();
}

void _Exit(int status) {
    log_exit();
    syscall(SYS_exit_group, status);
    __builtin_unreachable();
}
