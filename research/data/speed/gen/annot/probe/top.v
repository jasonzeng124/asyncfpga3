`timescale 1ps/1ps
`default_nettype none
module top ();
  wire n1, n2, n3, n4, n5, n6, w0, w1, n7, n8;
  ICBUF ic_000000 (.I(n1), .O(w0));
  ICBUF ic_000001 (.I(n2), .O(w1));
  SLICE_LUTX #(.INIT(64'h0000000000000002)) c_000000 (.A1(w0), .A2(1'b0), .A3(1'b0), .A4(1'b0), .A5(1'b0), .A6(1'b1), .O6(n3));
  SLICE_FFX #(.INIT(1'b0), .SRVAL(1'b0)) c_000001 (.CK(w1), .D(n3), .CE(1'b1), .SR(1'b0), .Q(n4));
  SELMUX2_1 c_000002 (.D0(n3), .D1(n4), .S0(n1), .OUT(n5));
  PSEUDO_GND c_000003 (.Y(n1));
  PSEUDO_VCC c_000004 (.Y(n2));
endmodule
`default_nettype wire
