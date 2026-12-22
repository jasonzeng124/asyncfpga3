# nothp.py CMD...: run CMD with transparent huge pages off for it and every process it starts (prctl PR_SET_THP_DISABLE,
# inherited across fork and execve).  An environment experiment: the forks' copy-on-write faults copy 4 KB, not 2 MB.
import ctypes, os, sys
libc = ctypes.CDLL(None, use_errno=True)
if libc.prctl(41, 1, 0, 0, 0) != 0:
    sys.exit("nothp: prctl(PR_SET_THP_DISABLE) failed, errno %d" % ctypes.get_errno())
os.execvp(sys.argv[1], sys.argv[1:])
