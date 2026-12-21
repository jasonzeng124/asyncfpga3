#!/bin/bash
cd ~/dev2/proj/afpga-npnr; R=repo; read f0 p0 < scratch/dpen/.w0
for i in $(seq 1 22); do
  sleep 145
  grep -q "^DONE" scratch/cyc/seedsA.txt && grep -q "^DONE" scratch/cyc/seedsC.txt && { echo SEEDS_DONE; break; }
  [ "$(awk '/MemAvailable/{print int($2/1048576)}' /proc/meminfo)" -lt 4 ] && ps -eo args | grep -q "[s]cratch/cyc/fab.sh" && { echo LOW_MEM_MINE_RUNNING; break; }
  [ $((i % 2)) = 0 ] || continue
  git -C $R fetch -q origin claude/research claude/npnr 2>/dev/null
  [ "$(git -C $R log -1 --format=%H origin/claude/research -- research/FOR-NPNR.md)" != "$f0" ] && { echo FOR_NPNR_CHANGED; break; }
  [ "$(git -C $R log -1 --format=%H origin/claude/npnr -- npnr/PROGRAM.md)" != "$p0" ] && { echo PROGRAM_CHANGED; break; }
done; date -u; free -g | sed -n 2p; uptime; cat scratch/cyc/seedsA.txt scratch/cyc/seedsC.txt | cut -c1-200; true
