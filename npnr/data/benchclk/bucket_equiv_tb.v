module tb;
  reg [31:0] lat_final; integer hi, i, bad, j; reg found1; reg [3:0] lead1; reg [1:0] mant; reg [5:0] b_old, b_new;
  reg [3:0] lead1_q; reg [15:0] lat_q; reg lat_hi_q; reg [1:0] mant2; reg f2; reg [3:0] l2;
  wire lat_hi = |lat_final[31:16];
  initial begin
    bad = 0;
    for (i = 0; i < 131072; i = i + 1) begin
      lat_final = {15'b0, i[16], i[15:0]};
      if (i[16]) lat_final = lat_final | (32'h1 << (16 + (i % 16)));
      #1;
      // old
      found1 = 0; lead1 = 0;
      for (hi = 15; hi >= 0; hi = hi - 1) if (!found1 && lat_final[hi]) begin lead1 = hi[3:0]; found1 = 1; end
      if (lead1 >= 2) mant = lat_final[lead1-1 -: 2]; else if (lead1 == 1) mant = {lat_final[0], 1'b0}; else mant = 0;
      b_old = lat_hi ? 6'd63 : (lead1 * 6'd4 + {4'b0, mant});
      // new: B1 registers, then B2
      f2 = 0; l2 = 0;
      for (hi = 15; hi >= 0; hi = hi - 1) if (!f2 && lat_final[hi]) begin l2 = hi[3:0]; f2 = 1; end
      lead1_q = l2; lat_q = lat_final[15:0]; lat_hi_q = lat_hi;
      if (lead1_q >= 2) mant2 = lat_q[lead1_q-1 -: 2]; else if (lead1_q == 1) mant2 = {lat_q[0], 1'b0}; else mant2 = 0;
      b_new = lat_hi_q ? 6'd63 : {lead1_q, mant2};
      if (b_old !== b_new) begin bad = bad + 1; if (bad < 5) $display("DIFF lat %h old %d new %d", lat_final, b_old, b_new); end
    end
    // negative control: a wrong new function must be caught
    lat_final = 32'd6; #1; lead1_q = 2; lat_q = 6; lat_hi_q = 0; mant2 = lat_q[lead1_q -: 2]; b_new = {lead1_q, mant2};
    $display("checked 131072 inputs, %0d differ; control (mantissa off by one: %0d, right 10) %s", bad, b_new, (b_new !== 6'd10) ? "caught" : "NOT caught");
    $finish;
  end
endmodule
