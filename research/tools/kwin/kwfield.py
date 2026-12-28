"""kwfield.py -- which per-call figure a consumer reads from a result line (owner 2026-12-22 22:34 UTC: "ofc we should
measure kernel only time"; research/data/kwin/README.md).

  kwin              the result-line token: the GLS kernel window summed over the call set, ps (cells/gls/ps/kwin_sum.py;
                    suite_one.sh / edge_task.sh (the ship run's) / kw_task.sh put it beside sim= / shadow=): the kernel
                    request's rise to its done's rise, run 1 per vector (owner 23:16). THE figure. kwin=NA(<why>) when the
                    call set is not whole. (kwtail=T/Z beside it: the tail and rtz sums, ps.)
  lat_call_sum_ns   the bench-inclusive figure (latmin x 12 ns: + the host handshake's 36 ns per call + the 12 ns round-up),
                    kept as a labelled column ("with the bench's handshake") for one table, then dropped.
A ratio is never taken between a kernel window on one side and a bench figure on the other: pair() returns the bench figure
for BOTH sides when either lacks a usable window, and says so (measure 'bench'), so a consumer can label or refuse it.
Values are returned in ns (floats)."""


def num(x):
    try:
        v = float(x)
    except (TypeError, ValueError):
        return None
    return v if v == v and v > 0 else None


def kwin_ns(d, key="kwin"):
    """the kernel window (ns) of a result dict, or None (absent or NA(...))"""
    if not d:
        return None
    v = num(d.get(key))
    return v / 1000.0 if v is not None else None


def lat_ns(d, key="lat_call_sum_ns"):
    return num(d.get(key)) if d else None


def pair(a, c, kkey="kwin", lkey="lat_call_sum_ns"):
    """-> (a_ns, c_ns, measure) with measure 'kwin' (both windows) or 'bench' (both bench-inclusive), or None"""
    ka, kc = kwin_ns(a, kkey), kwin_ns(c, kkey)
    if ka is not None and kc is not None:
        return ka, kc, "kwin"
    la, lc = lat_ns(a, lkey), lat_ns(c, lkey)
    if la is not None and lc is not None:
        return la, lc, "bench"
    return None


def fmt(v, nd=1):
    return "-" if v is None else ("%%.%df" % nd) % v
