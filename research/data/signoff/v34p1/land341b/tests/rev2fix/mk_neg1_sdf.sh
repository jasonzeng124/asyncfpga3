#!/bin/bash
# mk_neg1_sdf.sh XRAY.sdf OUT.sdf -- P1's NEG input: test_memory_12 s1's one arc into the worst A'j row's latch data pin
# (ucmpi0.uz_n31/O6 -> ulink_n25_folink.lat.odd.u/A5) written as (-1:-1:-1) with FAST_MAX -1: no rule can read it
awk '/INTERCONNECT bridge_i.udut.ucmpi0.uz_n31\/O6 bridge_i.udut.ulink_n25_folink.lat.odd.u\/A5 /{gsub(/\([0-9]+:[0-9]+:[0-9]+\)/, "(-1:-1:-1)"); sub(/\/\* FAST_MAX [0-9]+ \*\//, "/* FAST_MAX -1 */"); n++} {print} END {print n " line(s) changed" > "/dev/stderr"}' "$1" > "$2"
