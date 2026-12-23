# pipe phase 2: routed pipelining of loop-free kernels (PROGRAM 5 item 11; helper pipe, 2026-12-23)

REPORT.md is the report. The main session saved it from the helper's final message, because the harness refused the
helper the file. MANIFEST.txt lists the helper's keep/ with md5s. The farm draft was renamed
pipe_loopfree_req_NOT_FILED.sh after the copy; MANIFEST.txt has its old name.

**Decision (main, 12-23):** NOT ADOPTED, and no recommendation (decision rule C: a measured 1.22x / 1.27x at SLOW_MAX
with 2.6x / 3.3x area and 2.8x / 3.3x latency). pipe.patch (796d31a4, new files only) is kept here as a patch and is not
landed. The farm draft is not filed: 4 local seeds already exist for straight, and cmpchain's slowdown is undiagnosed.

**Addendum (helper, 17:47Z 12-23; RESULTS.txt "ADDENDUM"): what slows cmpchain cap 2, found.**
- Cause: the compare -> select link ulink_n17 is 8 stages deep after slack matching (16 in x2). bdc's select pad
  placeholder (SELECT_PAD 4 x depth = 32 / 64 elements) is left on its last stage's request line, and the prototype's
  tight.sh never sizes it: tighten.py --emit says "not an outgoing request", and rule D sees no bd_steer / bd_mux.
- The shipped flow does size these pads (specs_v10 cuts them from the placeholder 8 to 1-4; data/select_pad_scan.txt).
  So this is a limit of the prototype, not of bdc or the flow.
- Evidence:
  - routed GLS shows n17_req falling 23.8 ns after n17_ack rises on every call (data/probe/cmpchain_pipe2_s1_max.txt);
  - the gate model (scripts/mgsim.py, element 0.75 ns, fitted on pipe2) predicts pipe2x2 at 110.5 ns against 112.3 ns in
    GLS, without a refit.
- New routed forms, npnr_a21 e5015ac1c00ecc25, seed 1, both VERDICT OK (48 / 48 at both corners, controls fail):
  - pipe2x2: interval 112.3 ns at SLOW_MAX, 0.18x of today per call;
  - pipe4x2: interval 38.3 ns, 0.52x of today.
  - The helper's slack prediction (pipe2x2 ~31 ns) is falsified.
- Not shown:
  - the routed effect of a sized pad. The model gives 23.5 / 28.0 ns, still not faster than today's 20.4 ns per call;
  - cap 4's ~10 ns gap between the model (25.8 ns) and GLS (35.8 ns);
  - more than one seed.
- pipe.patch is now 75952e1b: one paragraph added to tight.sh's header documenting the unsized pad. The old copy is
  pipe_796d31a4.patch.orig. `git apply --check` passes at 27419a987b. **Still NOT ADOPTED.** The finding only removes
  "undiagnosed" from cap 2.

Open question from finding (a): tighten.py does not audit a kernel's output port, where the data must be at the port
before its request. The prototype read it with DELAY 0 and got the previous call's value. Whether the shipped boundary
(done -> PS7 / bench capture) covers this by construction is not checked here; it is in the journal for the next audit
ask.
