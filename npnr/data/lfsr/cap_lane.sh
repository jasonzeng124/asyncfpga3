#!/usr/bin/env bash
# cap_lane.sh -- lfsr helper: wait for the task's lane2.sh build of iteration 1 (su_lfsrfind_1_1) and save its command
# line and its environment's flow variables (CA_ BD_ BDC_ AUTO_ SZ_ NEXTPNR_ PYTHON DRAW_ PNR_ TRIM_ SUITE_ GATE_ RUNS TC
# XRAY_DB; names only for the rest) into runs/lfsr/keep, so iteration 1 can be rebuilt alone with another toolchain.
K=$HOME/dev2/proj/afpga-npnr/runs/lfsr/keep; mkdir -p $K
for i in $(seq 1 7200); do
  for p in $(pgrep -u "$(id -u)" -x bash); do
    c=$(tr '\0' ' ' < /proc/$p/cmdline 2>/dev/null)
    case "$c" in *lane2.sh*" su_lfsrfind_1_1 "*)
      tr '\0' '\n' < /proc/$p/cmdline > $K/lane2_it1_cmdline.txt
      tr '\0' '\n' < /proc/$p/environ | grep -E '^(CA_|BD_|BDC_|AUTO_|SZ_|NEXTPNR_|PYTHON|DRAW_|PNR_|TRIM_|SUITE_|GATE_|RUNS=|TC=|XRAY_DB=|LANE_)' | sort > $K/lane2_it1_env.txt
      tr '\0' '\n' < /proc/$p/environ | cut -d= -f1 | sort > $K/lane2_it1_envnames.txt
      echo "captured pid $p at $(date -u +%T)"; exit 0;;
    esac
  done
  sleep 1
done
echo "not seen"; exit 1
