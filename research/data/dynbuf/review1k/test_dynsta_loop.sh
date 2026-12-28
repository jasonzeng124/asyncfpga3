#!/bin/bash
# test_dynsta_loop.sh -- the negative control for loops.py's "0 unsorted pins on every Dynamatic route": dyn_sta.py on a
# 4-cell SDF (2 flops, 2 LUTs) must report the pins of a planted combinational loop (l1 -> l2 -> l1, plus f2/D downstream
# of it: 5 pins; f2/D's capture not analysed) and 0 without the loop arc. PASS only if both hold.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../../.." && pwd); T=$(mktemp -d); trap 'rm -rf $T' EXIT
mk() {   # $1 = extra interconnect line (the loop arc or nothing)
cat <<SDF
(DELAYFILE (SDFVERSION "3.0") (TIMESCALE 1ps)
 (CELL (CELLTYPE "FDRE") (INSTANCE f1) (DELAY (ABSOLUTE (IOPATH (posedge C) Q (100:100:100)))) (TIMINGCHECK (SETUPHOLD D (posedge C) (10) (5))))
 (CELL (CELLTYPE "FDRE") (INSTANCE f2) (DELAY (ABSOLUTE (IOPATH (posedge C) Q (100:100:100)))) (TIMINGCHECK (SETUPHOLD D (posedge C) (10) (5))))
 (CELL (CELLTYPE "LUT2") (INSTANCE l1) (DELAY (ABSOLUTE (IOPATH I0 O (50:50:50)) (IOPATH I1 O (50:50:50)))))
 (CELL (CELLTYPE "LUT2") (INSTANCE l2) (DELAY (ABSOLUTE (IOPATH I0 O (50:50:50)) (IOPATH I1 O (50:50:50)))))
 (CELL (CELLTYPE "") (INSTANCE) (DELAY (ABSOLUTE
   (INTERCONNECT f1/Q l1/I0 (20:20:20)) (INTERCONNECT l1/O l2/I0 (20:20:20)) (INTERCONNECT l2/O f2/D (20:20:20))
   (INTERCONNECT f2/Q f1/D (20:20:20)) $1)))
)
SDF
}
mk "(INTERCONNECT l2/O l1/I1 (20:20:20))" > $T/loop.sdf
mk "" > $T/noloop.sdf
A=$(python3 "$R/research/tools/suite/dyn_sta.py" $T/loop.sdf --paths 0 | grep -o "capture analysed.*")
B=$(python3 "$R/research/tools/suite/dyn_sta.py" $T/noloop.sdf --paths 0 | grep -o "capture analysed.*")
echo "loop:   $A"; echo "noloop: $B"
[ "$A" = "capture analysed 1 of 2  unsorted pins 5" ] && [ "$B" = "capture analysed 2 of 2  unsorted pins 0" ] && echo PASS && exit 0
echo FAIL; exit 1
