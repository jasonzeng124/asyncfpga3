module hang_mon_busy2w;
  always @(tb_ps.dut.n2059) if ($time > 505500000 && $time < 505700000) $display("MON %0t n2059_gate %b", $time, tb_ps.dut.n2059);
  always @(tb_ps.dut.n2710) if ($time > 505500000 && $time < 505700000) $display("MON %0t n2710_gate %b", $time, tb_ps.dut.n2710);
  always @(tb_ps.dut.n2608) if ($time > 505500000 && $time < 505700000) $display("MON %0t n2608 %b", $time, tb_ps.dut.n2608);
  always @(tb_ps.dut.n1904) if ($time > 505500000 && $time < 505700000) $display("MON %0t bctrl_start %b", $time, tb_ps.dut.n1904);
  always @(tb_ps.dut.n2905) if ($time > 505500000 && $time < 505700000) $display("MON %0t start_d %b", $time, tb_ps.dut.n2905);
endmodule
