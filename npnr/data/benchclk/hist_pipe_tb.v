module tb;
  reg aclk = 0, aresetn = 0; always #5 aclk = ~aclk;
  h0 u0(aclk, aresetn); h1 u1(aclk, aresetn); h2 u2(aclk, aresetn);
  integer i, k, gap, bad, seed, ncomp; reg [31:0] lat;
  task drive(input [31:0] l); begin
    @(negedge aclk); u0.lat_final = l; u1.lat_final = l; u2.lat_final = l; u0.hist_pend = 1; u1.hist_pend = 1; u2.hist_pend = 1;
    @(negedge aclk); u0.hist_pend = 0; u1.hist_pend = 0; u2.hist_pend = 0;
  end endtask
  task run(input integer mingap, input integer n); begin
    for (i = 0; i < n; i = i + 1) begin
      k = $random(seed) & 15; lat = ($random(seed) & 32'h7FFF) >> k; if (($random(seed) & 31) == 0) lat = 32'h10000 + ($random(seed) & 32'hFFFFF);
      if ((i % 5) == 0) lat = 32'd37;  // repeats into one bucket
      drive(lat); gap = mingap - 1 + ($random(seed) & 3);
      repeat (gap) @(negedge aclk);
    end
    repeat (12) @(negedge aclk);
  end endtask
  task cmp(input [8*8-1:0] tag); begin
    bad = 0;
    for (k = 0; k < 64; k = k + 1) begin
      if (u0.hist[k] !== u1.hist[k]) bad = bad + 1;
      if (u0.hist[k] !== u2.hist[k]) bad = bad + 1;
    end
    $display("%0s: %0d word mismatches (orig vs split1 / split2); orig total %0d", tag, bad, total(0));
  end endtask
  function integer total(input integer d); integer j; begin total = 0; for (j = 0; j < 64; j = j + 1) total = total + u0.hist[j]; end endfunction
  task clear; begin
    u0.clearing = 1; u1.clearing = 1; u2.clearing = 1;
    for (k = 0; k < 64; k = k + 1) begin @(negedge aclk); u0.clr_addr = k; u1.clr_addr = k; u2.clr_addr = k; end
    @(negedge aclk); u0.clearing = 0; u1.clearing = 0; u2.clearing = 0;
    repeat (2) @(negedge aclk);
  end endtask
  initial begin
    seed = 7;
    u0.lat_final = 0; u1.lat_final = 0; u2.lat_final = 0; u0.hist_pend = 0; u1.hist_pend = 0; u2.hist_pend = 0;
    u0.clearing = 0; u1.clearing = 0; u2.clearing = 0; u0.clr_addr = 0; u1.clr_addr = 0; u2.clr_addr = 0;
    #23 aresetn = 1; clear;
    run(7, 3000); cmp("gap>=7");
    clear; for (i = 0; i < 300; i = i + 1) drive(32'd37); repeat (12) @(negedge aclk);
    $display("CONTROL 300 completions 2 clocks apart, one bucket: orig %0d, split1 %0d, split2 %0d (split2 must lose counts)", u0.hist[20], u1.hist[20], u2.hist[20]);
    $finish;
  end
endmodule
