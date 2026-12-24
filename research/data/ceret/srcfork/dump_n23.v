`timescale 1ps/1ps
module dump_n23; initial begin $dumpfile("n23.vcd"); #1690000; $dumpvars(0, tb_ps.dut.w29665, tb_ps.dut.w29667, tb_ps.dut.w29668, tb_ps.dut.w29669, tb_ps.dut.n6061, tb_ps.dut.n6378, tb_ps.dut.n6379, tb_ps.dut.n2897, tb_ps.dut.n4714, tb_ps.dut.n6504, tb_ps.dut.n4717); #580000 $dumpflush; $display("DUMPDONE %0t", $time); $finish; end endmodule
