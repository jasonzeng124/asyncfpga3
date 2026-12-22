# mk_selfcheck_nc34.py FILE -- (after mk_selfcheck.py) negative controls for the binc self-check (BC lines):
#   RDC_NC=3: a stop row read into a SECOND binc cache (slot >= NSB0, the cache rule_dict adds) gets +1 ps on its
#   first kept arc.  RDC_NC=4: such a row (2+ arcs) is kept in reverse arc order (a tie-break flip).
import sys
p = sys.argv[1]; s = open(p).read()
a = """            if (r) { b_bad = 1; b_cnt[i] = 0; }
        }
    }
    b_valid = (int)ns;"""
b = """            if (r) { b_bad = 1; b_cnt[i] = 0; }
            if (sc_nc < 0) { const char *e = getenv("RDC_NC"); sc_nc = e ? atoi(e) : 0; }
            if (!r && sb >= &sbs[NSB0] && sc_nc == 3 && b_cnt[i] >= 1)
                BA.w[b_off[i]] += 1;
            if (!r && sb >= &sbs[NSB0] && sc_nc == 4 && b_cnt[i] >= 2)
                for (int32_t x = b_off[i], y = b_off[i] + b_cnt[i] - 1; x < y; x++, y--) {
                    int32_t td = BA.dst[x]; BA.dst[x] = BA.dst[y]; BA.dst[y] = td;
                    __typeof__(BA.w[0]) tw = BA.w[x]; BA.w[x] = BA.w[y]; BA.w[y] = tw;
                    __typeof__(BA.fb[0]) tf = BA.fb[x]; BA.fb[x] = BA.fb[y]; BA.fb[y] = tf;
                }
        }
    }
    b_valid = (int)ns;"""
assert s.count(a) == 1, s.count(a)
s = s.replace(a, b)
open(p, 'w').write(s)
