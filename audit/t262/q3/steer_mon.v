// T262 Q3: the audit's own monitor on sqrtsub s1 (tripfuse arm, sdf 5c044b31) exit steers ucond_br6..9.
// Nets from the bits-decoded netlist (nets.map of the route): s = n77_data (n4347, all four steers' select pin);
// d = uori2_zdata[96] (n4835, the exit bit at ulink_n77_folink's latch input); c77 = ulink_n77_folink.c (n4349);
// r77 = n77_req (n4842, the select's own channel request, into every exit join); zr = n72_freq (n7417, the region's
// request into its four fork-output links).  Join k = C(r77, data_k): br6 n4359 (n74_req n4789), br7 n4858
// (n_result_req n5595), br8 n6031 (n72_req n7998), br9 n6026 (n73_req n8184).
// Per join rise: s stable for (t - last s change); which input rose last; s change while the join is high = RISK.
// Per c77 rise: d stable for (t - last d change); per zr rise: d stable for (t - last d change).
`timescale 1ps/1ps
module audit_steer_mon;
  wire s = tb_ps.dut.n4347, d = tb_ps.dut.n4835, c77 = tb_ps.dut.n4349, r77 = tb_ps.dut.n4842, zr = tb_ps.dut.n7417;
  wire [3:0] j = {tb_ps.dut.n6026, tb_ps.dut.n6031, tb_ps.dut.n4858, tb_ps.dut.n4359};   // br9 br8 br7 br6
  wire [3:0] dr = {tb_ps.dut.n8184, tb_ps.dut.n7998, tb_ps.dut.n5595, tb_ps.dut.n4789};
  realtime ts = 0, td = 0, tr77 = 0, tdr[0:3], mins[0:3], mind_c = 1e12, mind_z = 1e12;
  integer nrise[0:3], nown[0:3], ndat[0:3], nrisk[0:3], nc = 0, nz = 0, k;
  initial for (k = 0; k < 4; k = k + 1) begin tdr[k] = 0; mins[k] = 1e12; nrise[k] = 0; nown[k] = 0; ndat[k] = 0; nrisk[k] = 0; end
  always @(s) begin
    ts = $realtime;
    for (k = 0; k < 4; k = k + 1) if (j[k] === 1'b1) begin
      nrisk[k] = nrisk[k] + 1;
      if (nrisk[k] <= 5) $display("STEERMON RISK br%0d s changed to %b at %0t while its join is high", k + 6, s, $realtime);
    end
  end
  always @(d) td = $realtime;
  always @(posedge r77) tr77 = $realtime;
  always @(posedge dr[0]) tdr[0] = $realtime;
  always @(posedge dr[1]) tdr[1] = $realtime;
  always @(posedge dr[2]) tdr[2] = $realtime;
  always @(posedge dr[3]) tdr[3] = $realtime;
  task rise(input integer q);
    begin
      nrise[q] = nrise[q] + 1;
      if ($realtime - ts < mins[q]) mins[q] = $realtime - ts;
      if (tr77 >= tdr[q]) nown[q] = nown[q] + 1; else ndat[q] = ndat[q] + 1;
      $display("SM J %0d %0t %0t %0t %0t", q + 6, $realtime, $realtime - ts, $realtime - tr77, $realtime - tdr[q]);
    end
  endtask
  always @(posedge j[0]) rise(0);
  always @(posedge j[1]) rise(1);
  always @(posedge j[2]) rise(2);
  always @(posedge j[3]) rise(3);
  always @(posedge c77) $display("SM C %0t %0t", $realtime, $realtime - td);
  always @(posedge zr) $display("SM Z %0t %0t", $realtime, $realtime - td);
endmodule
