module hang_mon_busy;
  always @(tb_ps.dut.w12816) if ($time > 505500000 && $time < 506700000) $display("MON %0t busy_CEpin %b", $time, tb_ps.dut.w12816);
  always @(tb_ps.dut.w12818) if ($time > 505500000 && $time < 506700000) $display("MON %0t busy_Dpin %b", $time, tb_ps.dut.w12818);
  always @(tb_ps.dut.w12819) if ($time < 506700000) $display("MON %0t busy_SRpin %b", $time, tb_ps.dut.w12819);
  always @(tb_ps.dut.w12817) if ($time > 505540000 && $time < 505600000) $display("MON %0t busy_CKpin %b", $time, tb_ps.dut.w12817);
  always @(tb_ps.dut.n2874) if ($time < 506700000) $display("MON %0t busy_Q %b", $time, tb_ps.dut.n2874);
  always @(tb_ps.dut.n1904) if ($time > 505500000 && $time < 506700000) $display("MON %0t bctrl_start %b", $time, tb_ps.dut.n1904);
endmodule
