# pipe phase 2: routed pipelining of loop-free kernels (PROGRAM 5 item 11; helper pipe, 2026-12-23)

REPORT.md is the report. The main session saved it from the helper's final message, because the harness refused the
helper the file. MANIFEST.txt lists the helper's keep/ with md5s. The farm draft was renamed
pipe_loopfree_req_NOT_FILED.sh after the copy; MANIFEST.txt has its old name.

**Decision (main, 12-23):** NOT ADOPTED, and no recommendation (decision rule C: a measured 1.22x / 1.27x at SLOW_MAX
with 2.6x / 3.3x area and 2.8x / 3.3x latency). pipe.patch (796d31a4, new files only) is kept here as a patch and is not
landed. The farm draft is not filed: 4 local seeds already exist for straight, and cmpchain's slowdown is undiagnosed.

Open question from finding (a): tighten.py does not audit a kernel's output port, where the data must be at the port
before its request. The prototype read it with DELAY 0 and got the previous call's value. Whether the shipped boundary
(done -> PS7 / bench capture) covers this by construction is not checked here; it is in the journal for the next audit
ask.
