# mk_binc.py FILE: rule_dict step 3 -- _walkc.c keeps two caches of the storage nodes and their inputs (binc) per
# caller (slot 0 skew.walk, 1 walk_floor) instead of one: a call takes the one already synced to its binc dict (by
# identity), else the one used least recently.  A forked run's skew.walk alternates between skew.main's binc and rule
# A''s (corner_audit) -- two dicts -- and each switch re-scanned every storage node's input list (horner x8 r4 0.31:
# 5.5 s of the forks' 2782 calls).  Each cache is synced exactly as the one cache was.
import sys
p = sys.argv[1]; s = open(p).read()
def rep(a, b, n=1):
    global s
    c = s.count(a)
    assert c == n, (a[:90], c)
    s = s.replace(a, b)
rep('''    int f_b_watched, f_b_dirty;           /* binc is watched; binc changed since the last sync (rule6w) */''',
'''    int f_b_watched, f_b_dirty;           /* binc is watched; binc changed since the last sync (rule6w) */
    uint64_t used;                        /* the call that last took this slot (rule_dict) */''')
rep('''#define NSB 2
static SB sbs[NSB];
static SB *sb = &sbs[0];                /* the call's slot */''', '''/* rule_dict: slots s and s + NSB0 serve the callers' slot s (0 skew.walk, 1 walk_floor) -- two bincs each */
#define NSB0 2
#define NSB (2 * NSB0)
static SB sbs[NSB];
static SB *sb = &sbs[0];                /* the call's slot */
static uint64_t sbtick;''')
rep('''    if (slot < 0 || slot >= NSB) {''', '''    if (slot < 0 || slot >= NSB0) {''')
rep('''    sb = &sbs[slot];''', '''    {
        SB *a = &sbs[slot], *b = &sbs[slot + NSB0];
        sb = a->f_b_binc == binc ? a : b->f_b_binc == binc ? b : a->used <= b->used ? a : b;
        sb->used = ++sbtick;
    }''')
open(p, "w").write(s)
print("ok")
