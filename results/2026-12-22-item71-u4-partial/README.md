# Item 71: flow v25's x4 loops on silicon, 2026-12-22 20:36 - 23:34 UTC: PARTIAL, 5 of 16 routes run, all 5 PASS

BOARD-QUEUE item 71, tree 948b6b313a, a18 nextpnr with the sizer (`TC=$HOME/dev2/proj/afpga-npnr/tc/x34`), `research/data/suite/board/u4`.

**Stopped on purpose** after the fifth route (`stop_after.sh`): the `afpga` session asked for no further long rebuild sweeps until research updates the queue. The item's pass line (`16 of 16`) was therefore never reached.

## Verdict
| kernel | verdict |
|---|---|
| countloop s5, s6, s7, s8 | PASS 10/10 each |
| quadrec s5 | PASS 10/10 |
| the other 11 (quadrec s6 was rebuilding when stopped) | NOT RUN |

50 of 50 calls on the routes run. Each of the five rebuilds printed `OK` at its spec's sdf and trimmed fasm md5; `oracle.err` empty. No FAIL or HANG.

## Against the prediction (16 of 16 PASS, 200 of 200 calls): not decided, 11 routes not run
Per call time against the farm GLS was NOT computed here.

## Ring ratio (August ring route, `RO_FORCE=1`)
**0.9250** before, **0.9249** after.
