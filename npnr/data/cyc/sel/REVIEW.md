# Review of npnr-sel e1068723 (independent reviewer, 12-22 ~06:30 UTC): findings to fix before the farm

No hang found (pipe O_CLOEXEC, keeper sees EOF on every runner exit; timeout's kill(0) reaches the keeper and the step's
children; reaping, exit status, pnr.log order, outputs written once, fork safety, sizer-dir swap, NEXTPNR_CYCLE unset =
a21: all checked sound).

1. HIGH. A crash in pass 2 loses pass 1. common/command.cc:638-714: exec() catches only replace_request_exception,
   cycle_request_exception and log_execution_error_exception. Pass 2 throwing anything else (std::out_of_range,
   assertion_failure, bad_alloc; precedent: a16's map::at in the sizer's re-route hit 11 of 57 farm tasks) ->
   std::terminate -> the runner aborts (134, no ERROR line), the keeper reads EOF and takes _exit(0) without shipping
   (line ~477). suite_one calls it PNR-TIMEOUT. a21 would have shipped pass 1.
   Fix: catch (...) (or std::exception + assertion_failure); when cycle_keeper_live(): cycle_select(false, false,
   "pass 2 threw ...") so pass 1 ships; otherwise rethrow.

2. MEDIUM. PNR_TIMEOUT kills pass 1 too. timeout SIGTERMs the process group, keeper included. Pass 2 + two p_corner
   runs ~double nextpnr's time (the farm has 2 cores per task); the step also waits on the node-wide compile lock
   (compile_slot, one flock) with no bound but PNR_TIMEOUT.
   Fix: in cyclePass, before cycle_fork, skip pass 2 (ship pass 1, log why) when elapsed-since-process-start x ~2.2
   exceeds PNR_TIMEOUT (it reaches nextpnr's environment through the spec's ENV / the flow's export). No new knob: it
   reads the flow's own limit; unset PNR_TIMEOUT = no budget check.

3. HIGH for np_self. Disk and files: each sizer build leaves cyc/ ~952 MB / 440 files (hw 65 MB of which 63 MB
   gls_cache, pc 132 MB, p2 250 MB, pass1 453 MB / 304 files). $RUNS/sizer/<N>_<i> is never deleted per iteration in
   the full flow; the farm's file quota was hit today.
   Fix: at the end of cycle_step.sh rm -rf "$HW" "$DIR/pc" (keep pc.txt, nets.txt, cwnets.log): ~400 MB, ~115 files
   per build. After the selection nextpnr deletes the losing pass's sizer files (cyc/pass1 or cyc/pass2) and the
   cyc/p2 write. (No keep knob: "a fix is just fixed".)

4. MEDIUM for np_self. The selection compares P only (xilinx/line_size.cc:834). It ignores the sizer's final state
   (CLEAN / short N) and the measure's fid VERDICT. A NOT CLEAN pass 2 with lower P beats a CLEAN pass 1; in the full
   flow (start sizes) that changes the loop.
   Fix: keep the sizer's final short count (an Arch member set in sizeLines); ship pass 2 iff short2 < short1 ||
   (short2 == short1 && P2 < P1). cycle_step.sh measure mode exits 1 unless the VERDICT is EQUIVALENT (and pass 1's
   step likewise must not pass on a non-EQUIVALENT route: then pass 1 ships, no pass 2).

5. LOW. Orphan keeper: runner SIGKILLed/OOM after sending 'R' -> timeout returns, the keeper still writes $OUT.
   Fix: prctl(PR_SET_PDEATHSIG, SIGKILL) in the keeper right after the fork + a getppid() check against the runner's
   pid (race).

6. Minor. line_size.cc:875-876: a failed move of the sizer files after the fork log_error's "ERROR: cycle: cannot
   set..." into pnr.log, then pass 1 ships with status 0 (make it a Warning). cycle_flush does not flush Python's
   sys.stdout (cosmetic duplicate place_from: lines). Note for adoption: a board-queue rebuild of a route where pass 2
   shipped needs the same NEXTPNR_CYCLE, or it gets pass 1's route.
