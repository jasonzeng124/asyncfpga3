`timescale 1ps/1ps
// cvc_carry4_test.v (audit T267): two CARRY4 (prims.v, GLS_FID) with fibcall s1's parameter lists of c_000102-like (line
// 31187, overrides TS1O1=113) and c_000189 (line 31307, no TS1O1 override: default 205). S0=1, CIN=CYINIT=0, S1 rises at 1000.
module tb;
    reg s1 = 0;
    wire [3:0] oa, ob, ca, cb;
    CARRY4 #(.TCINO1(175), .TS0O1(207), .TS1O1(113), .TCINO0(114), .TS0O0(121), .TCINCO3(68), .TS0CO3(264), .TS2CO3(195), .TS3CO3(193), .TS1CO3(278), .TCINCO0(139), .TS0CO0(179), .TCINCO2(125), .TS0CO2(279), .TS2CO2(154), .TS1CO2(299), .TCINO3(173), .TS0O3(312), .TS2O3(179), .TS3O3(120), .TS1O3(331), .TCINO2(129), .TS0O2(276), .TS2O2(119), .TS1O2(294), .TCINCO1(86), .TS0CO1(233), .TS1CO1(252)) a (.CIN(1'b0), .CYINIT(1'b0), .DI0(1'b0), .DI1(1'b0), .DI2(1'b0), .DI3(1'b0), .S0(1'b1), .S1(s1), .S2(1'b1), .S3(1'b1),
        .O0(oa[0]), .O1(oa[1]), .O2(oa[2]), .O3(oa[3]), .CO0(ca[0]), .CO1(ca[1]), .CO2(ca[2]), .CO3(ca[3]));
    CARRY4 #(.TS1CO1(252), .TS0CO1(233), .TS1CO3(278), .TS2CO3(195), .TS0CO3(264), .TS3CO3(193), .TS0CO0(179), .TS1CO2(299), .TS2CO2(154), .TS0CO2(279)) b (.CIN(1'b0), .CYINIT(1'b0), .DI0(1'b0), .DI1(1'b0), .DI2(1'b0), .DI3(1'b0), .S0(1'b1), .S1(s1), .S2(1'b1), .S3(1'b1),
        .O0(ob[0]), .O1(ob[1]), .O2(ob[2]), .O3(ob[3]), .CO0(cb[0]), .CO1(cb[1]), .CO2(cb[2]), .CO3(cb[3]));
    initial begin #5000 s1 = 1; #3000 s1 = 0; #3000 $finish; end
    always @(oa[1]) $display("a.O1=%b t=%0t", oa[1], $time);
    always @(ob[1]) $display("b.O1=%b t=%0t", ob[1], $time);
endmodule
