`timescale 1ps/1ps
// cvc_param_test.v (audit T267): does each instance get its OWN parameter overrides?  Patterned on prims.v's CARRY4:
// many parameters with defaults, a localparam derived from one, a transport copy with that delay.  Instance a overrides
// TS1O1 and nine other parameters, instance b overrides the same nine but NOT TS1O1 (as c_000189 in fibcall s1).
module C4P (input wire S1, output wire O1);
    parameter TA=1, TB=2, TC=3, TD=4, TE=5, TF=6, TG=7, TH=8, TI=9;
    parameter TS1O1=205;
    localparam integer E_S1_O1 = (TS1O1 > 0) ? TS1O1 - 1 : 0;
    reg s1_o1 = 1'bx;
    always @(S1) s1_o1 <= #(E_S1_O1) S1;
    assign O1 = s1_o1;
endmodule
module tb;
    reg s = 0;
    wire oa, ob, oc;
    C4P #(.TA(11), .TB(12), .TC(13), .TD(14), .TE(15), .TF(16), .TG(17), .TH(18), .TI(19), .TS1O1(113)) a (.S1(s), .O1(oa));
    C4P #(.TA(11), .TB(12), .TC(13), .TD(14), .TE(15), .TF(16), .TG(17), .TH(18), .TI(19)) b (.S1(s), .O1(ob));
    C4P #(.TA(21)) c (.S1(s), .O1(oc));
    initial begin
        #1000 s = 1;
        #2000 $finish;
    end
    always @(oa) $display("oa=%b t=%0t", oa, $time);
    always @(ob) $display("ob=%b t=%0t", ob, $time);
    always @(oc) $display("oc=%b t=%0t", oc, $time);
endmodule
