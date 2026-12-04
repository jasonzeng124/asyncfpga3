# Where the rule's time goes after rule3

py-spy, 40 Hz, forks included, CA_JOBS=1, band 0.31, v18's rule env, on the 61-route check's rebuilt inputs; rule code
= research ac68a55a1b + task patches + walkc + rule3 (scratch/rv/dev). Self time by line, top entries.
Both runs were taken beside other jobs (load ~7), so their wall times are not comparable with the walkc profiles.

| Self time | gcd s1 | nest3 s2 | collatz s1 (--native) | What it is |
|---|---|---|---|---|
| skew.py:430, the walkc call (C loop + its output dicts) | 13.9 % | 21.3 % | 10.3 % w_walk + 2.0 % node_id + 1.9 % rows_free | the walk itself |
| tighten.py:2056, the earliest_disturbance call line | 7.6 % | 4.3 % | 0.7 % | all in forks; no C frame under it |
| ca_fast `_Walk.touch` :307 + `_note` :197 | 3.9 % | 3.3 % | 16.5 % | read-set bookkeeping (rule4) |
| skew.py:1160-1162, the launch candidates | 5.4 % | 8.1 % | | `set(br) & set(bs)` + sort |
| corner_audit walk_floor :607 (its walkc call) | 3.3 % | 2.1 % | | |
| tighten shortest_to :594-605 | 3.5 % | 4.6 % | | |
| ca_fast `_ed` incremental :715 | 2.9 % | 1.8 % | | |

87 % of the samples are in forked runs. Forks' system time is 15-19 % of their CPU (copy-on-write faults: collatz 0.31
had 2.08 M minor faults).
