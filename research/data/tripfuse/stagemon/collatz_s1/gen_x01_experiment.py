#!/usr/bin/env python3
# one-off experiment: gen_stage_mon.py's monitor, plus for FC_STAGES a MIN whose "last change" counts only 0 <-> 1
# changes of a bit (a change to or from x / z is not a change: gen_linkmon.py's definition), side by side with the
# monitor's own (any change of the vector)
import os, re, subprocess, sys
rj, nmap, out = sys.argv[1:4]
subprocess.check_call([sys.executable, os.environ["SM_GEN"], rj, nmap, out])
s = open(out).read()
add = []
for st in os.environ["FC_STAGES"].split(","):
    m = re.search(r"    // %s bits: .*\n    wire \[(\d+):0\] (s\d+)_d = " % re.escape(st), s)
    W, v = int(m.group(1)) + 1, m.group(2)
    add += ["    reg [%d:0] %s_q = {%d{1'bx}}; integer %s_j; realtime %s_td2 = 0, %s_mn2 = 1.0e18, %s_mn3 = 1.0e18; integer %s_n2 = 0;" % (W - 1, v, W, v, v, v, v, v),
            "    always @(%s_d) begin for (%s_j = 0; %s_j < %d; %s_j = %s_j + 1) begin"
            " if ((%s_d[%s_j] === 1'b0 || %s_d[%s_j] === 1'b1) && (%s_q[%s_j] === 1'b0 || %s_q[%s_j] === 1'b1) && %s_d[%s_j] !== %s_q[%s_j]) %s_td2 = $realtime;"
            " %s_q[%s_j] = %s_d[%s_j]; end end" % ((v, v, v, W, v, v) + (v,) * 13 + (v,) * 4),
            "    always @(posedge %s_r) begin %s_n2 = %s_n2 + 1; if ($realtime - %s_td2 < %s_mn2) begin %s_mn2 = $realtime - %s_td2; $display(\"FC X01 %s %%0t %%0d\", %s_mn2, %s_n2); end"
            " if ($realtime - %s_td < %s_mn3) begin %s_mn3 = $realtime - %s_td; $display(\"FC ALL %s %%0t %%0d\", %s_mn3, %s_n2); end end"
            % ((v,) * 7 + (st, v, v) + (v,) * 4 + (st, v, v))]
s = s.replace("endmodule", "\n".join(add) + "\nendmodule")
open(out, "w").write(s)
