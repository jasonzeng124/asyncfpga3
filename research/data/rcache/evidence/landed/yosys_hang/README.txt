Dynamatic image yosys 0.62 (/home/afpga/dev2/lib/fpgatoolchain, git 7326bb7d6) hanging in its first ABC pass, 2026-12-23
(helper rcache, local node, load 60-95). synth.log ends at "41.40.1. Extracting gate netlist of module `\dynsil_top' to
`<abc-temp-dir>/input.blif'.."; yosys and its child "yosys-abc -s" both sleep at 0 CPU; abc's temp dir already holds
output.blif (49633 bytes); yosys fd 5/6 = the pipes to abc's stdin/stdout, abc waits reading stdin.
Full Dynamatic builds (dg_task step 1 / build38.sh), lfsrfind s1 x2, from 00:59 to 02:48 UTC: 13 hung, 6 finished
(3 build38.sh run by hand, 3 dg_task.sh run by hand). Before 00:59 (22:59-00:11 UTC) 4 of 4 finished. Hangs in BOTH trees
(HEAD 0d4af59b0d without the cache: hang_L_base_dg136/; HEAD + cache), with TMPDIR on /tmp, with and without the request
runner, timeout, nohup. Not the cache's code: the baseline tree has none, and the cache code is not running during synthesis.
Cause not found. A farm Dynamatic task hitting it would sit until its time limit.
