// ord_toy.v (gen_cover, 2026-12-22): in which order do the ICBUFs of one net fire their `o <= #D I` events of equal D?
// iverilog merges the four `@(I)` (one nexus) into ONE `.event anyedge` (see the vvp file: four `%wait` on one E_),
// and that event's wait list comes back reversed after each wake.  The readers are declared in an unrelated order,
// and ic_000050 is declared last although its name sorts first.  Output (iverilog 12, ord_toy.out): the readers see
// the ICBUFs in DECLARATION order on the net's 1st, 3rd, 5th change (434, 2434, 4434 ps) and in REVERSE declaration
// order on its 2nd, 4th, 6th (1434, 3434, 5434 ps).  rt.c net_run follows this (ic_par).
// Run: iverilog -o t.vvp ord_toy.v && vvp -n t.vvp
`timescale 1ps/1ps
module ICBUF (input wire I, output wire O);       // cells/gls/prims.v's ICBUF under GLS_TRANSPORT_IC
    parameter D = 1;
    reg o = 1'bx;
    always @(I) o <= #D I;
    assign O = o;
endmodule
module R (input wire C);
    always @(C) $display("%m sees %b at %0t", C, $time);
endmodule
module DRV (input wire I, output wire O);         // the clock net is a cell output in the netlists, not a reg
    assign O = I;
endmodule
module top;
  reg r = 0;
  wire n4, w106, w150, w196, w050;
  DRV drv (.I(r), .O(n4));
  ICBUF #(.D(434)) ic_000106 (.I(n4), .O(w106));
  ICBUF #(.D(434)) ic_000150 (.I(n4), .O(w150));
  ICBUF #(.D(434)) ic_000196 (.I(n4), .O(w196));
  ICBUF #(.D(434)) ic_000050 (.I(n4), .O(w050));
  R rd_150 (.C(w150));
  R rd_050 (.C(w050));
  R rd_196 (.C(w196));
  R rd_106 (.C(w106));
  initial begin #1000 r = 1; #1000 r = 0; #1000 r = 1; #1000 r = 0; #1000 r = 1; #2000 $finish; end
endmodule
