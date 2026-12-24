// ---------------------------------------------------------------------------
// bd_tp.v -- two-phase (transition-signalled) cells for the collatz two-phase TEST
// (research/data/twophase/README.md; PROGRAM, owner 2026-12-04 16:15 UTC).  NOT part of cells/rtl/ (frozen); they sit
// beside it as CLAUDE.md requires, and are concatenated into the hand-written kernel file by
// research/tools/twophase/build.sh.  The ring's storage stages themselves are cells/rtl/bd_mlink.v (MOUSETRAP: latch
// enable = XNOR(done, ack_out), the request through its own latch bit, unchanged); these are the pieces Mousetrap does
// not have: a merge, a steer, and the two converters at the four-phase call boundary.
//
// Every state element is ONE LUT reading its own output, so that the function, not the routing, decides what it holds,
// and every one is written so that in the protocol only ONE of its inputs moves at a time (listed per cell).  A LUT
// whose output is the same for both values of the one input that moves does not glitch (the hazard argument every
// C-element in cells/rtl/bd_ce.v rests on).  Where two state bits must move on the SAME input (the entry converter's
// toggle), they share one fractured LUT6_2, so that input reaches both functions on the same pin.
//
// INIT constants: research/tools/twophase/lut_inits.py re-derives each from the function in the comment above it.
// ---------------------------------------------------------------------------
`default_nettype none

// -- bd_tp_merge: two-phase merge of two MUTUALLY EXCLUSIVE inputs --------------------------------- 5 LUTs ---------
// z_req = in0 ^ in1 (each input's toggle is a toggle of z).  Each input's acknowledge is that input's own phase,
// taken once the stage behind (z_ack, its `done`) has caught up with in0 ^ in1:
//     a0 := (z_ack == in0 ^ in1) ? in0 : a0        a1 := (z_ack == in0 ^ in1) ? in1 : a1
// so a0 moves only when an in0 token has been captured, a1 only for an in1 token; an ack of z_ack itself would hand
// in1 the toggle of every in0 token.  Moves one input at a time: in0 (entry), then z_ack; or in1, then z_ack.
// sel (the data mux's select, 1 = in1's data): set while an in1 request is pending (in1 != a1), cleared while the token
// is leaving by the exit (clr = xr != xa, the exit's request and acknowledge phases: from the steer's exit toggle until
// out0's four-phase handshake has completed), held otherwise.  It must be 0 whenever the ring is empty: with every
// Mousetrap latch transparent, sel = 1 would close the datapath on itself through three open latches.  It is 0 at
// reset and after every exit, so an entry never moves it (v1 also cleared it on a pending in0, which only put an entry
// -> sel -> mux path into the timing that cannot switch; removed in v2, research/data/twophase/README.md).
// NO ARBITER.  The inputs must never be pending together (two toggles cancel in the XOR).  Here in0 is the call's
// entry and in1 the loop-back of the same call's token, and the bench issues a call only after the previous result's
// handshake has completed (cells/hw/gen_bench.py: S_WAIT_RES / S_ACK / S_RTZ), so they are exclusive by protocol.
// A flow cell would need a two-phase mutex; this test does not have one (README: departures).
module bd_tp_merge (input  wire rst,
                    input  wire in0_req, output wire in0_ack,
                    input  wire in1_req, output wire in1_ack,
                    output wire z_req,   input  wire z_ack,
                    input  wire xr, input wire xa,
                    output wire sel);
    // I0 in0, I1 in1: in0 ^ in1
    (* keep *) LUT2 #(.INIT(4'h6)) uor (.I0(in0_req), .I1(in1_req), .O(z_req));
    // I0 in0, I1 in1, I2 z_ack, I3 a0 (own), I4 rst: rst ? 0 : (z_ack == in0 ^ in1) ? in0 : a0
    (* keep *) LUT5 #(.INIT(32'h0000BE28)) ua0 (.I0(in0_req), .I1(in1_req), .I2(z_ack), .I3(in0_ack), .I4(rst), .O(in0_ack));
    // I0 in0, I1 in1, I2 z_ack, I3 a1 (own), I4 rst: rst ? 0 : (z_ack == in0 ^ in1) ? in1 : a1
    (* keep *) LUT5 #(.INIT(32'h0000DE48)) ua1 (.I0(in0_req), .I1(in1_req), .I2(z_ack), .I3(in1_ack), .I4(rst), .O(in1_ack));
    // I0 xr, I1 xa: xr != xa
    wire clr;
    (* keep *) LUT2 #(.INIT(4'h6)) uclr (.I0(xr), .I1(xa), .O(clr));
    // I0 in1, I1 a1, I2 clr, I3 sel (own), I4 rst: rst ? 0 : (in1 != a1) ? 1 : clr ? 0 : sel
    (* keep *) LUT5 #(.INIT(32'h00006F66)) usel (.I0(in1_req), .I1(in1_ack), .I2(clr), .I3(sel), .I4(rst), .O(sel));
endmodule

// -- bd_tp_steer: two-phase steer ----------------------------------------------------------------- 3 LUTs ---------
// A toggle of req toggles req1 when s = 1 and req0 when s = 0 (bd_steer's branch numbering: req0 = s low).  Each
// output is a state LUT, settled when req == req0 ^ req1:
//     req1 := s ? req ^ req0 : req1          req0 := ~s ? req ^ req1 : req0
// Settled, both read back their own value for either s, so a select that moves while req is still (a Mousetrap latch
// is transparent, its outputs follow the logic until the next request) moves nothing; s must be settled before req
// toggles (bundled: s is a data bit of the same stage as req -- rule E's question, checked by
// research/tools/twophase/sta.py).  ack = ack0 ^ ack1: only the branch that was taken toggles its acknowledge.
module bd_tp_steer (input  wire rst,
                    input  wire req, input wire s, output wire ack,
                    output wire req0, input wire ack0,
                    output wire req1, input wire ack1);
    // I0 req, I1 s, I2 req0, I3 req1 (own), I4 rst: rst ? 0 : s ? req ^ req0 : req1
    (* keep *) LUT5 #(.INIT(32'h00007B48)) u1 (.I0(req), .I1(s), .I2(req0), .I3(req1), .I4(rst), .O(req1));
    // I0 req, I1 s, I2 req1, I3 req0 (own), I4 rst: rst ? 0 : ~s ? req ^ req1 : req0
    (* keep *) LUT5 #(.INIT(32'h0000DE12)) u0 (.I0(req), .I1(s), .I2(req1), .I3(req0), .I4(rst), .O(req0));
    // I0 ack0, I1 ack1: ack0 ^ ack1
    (* keep *) LUT2 #(.INIT(4'h6)) uack (.I0(ack0), .I1(ack1), .O(ack));
endmodule

// -- bd_tp_x24: two-phase request in, four-phase out (the call's exit, off the loop's cycle) ------ 3 LUTs ---------
// A toggle of in_req raises out_req; out_ack rising takes the phase into xa (out_req falls); out_ack falling takes it
// into in_ack (the two-phase acknowledge).  So the sender's data (out0_data, S0's latch) is held through the whole
// four-phase handshake, to the acknowledge's FALL, as every four-phase sender in cells/rtl/ holds it.
//     out_req = in_req ^ xa        xa := out_ack ? in_req : xa        in_ack := ~out_ack ? xa : in_ack
module bd_tp_x24 (input  wire rst,
                  input  wire in_req, output wire in_ack,
                  output wire out_req, input wire out_ack);
    wire xa;
    (* keep *) LUT2 #(.INIT(4'h6)) ureq (.I0(in_req), .I1(xa), .O(out_req));
    // I0 out_ack, I1 in_req, I2 xa (own), I3 rst: rst ? 0 : out_ack ? in_req : xa
    (* keep *) LUT4 #(.INIT(16'h00D8)) uxa (.I0(out_ack), .I1(in_req), .I2(xa), .I3(rst), .O(xa));
    // I0 out_ack, I1 xa, I2 in_ack (own), I3 rst: rst ? 0 : ~out_ack ? xa : in_ack
    (* keep *) LUT4 #(.INIT(16'h00E4)) uax (.I0(out_ack), .I1(xa), .I2(in_ack), .I3(rst), .O(in_ack));
endmodule

// -- bd_tp_x42: four-phase request in, two-phase out (the call's entry, off the loop's cycle) ----- 2 LUTs ---------
// A master-slave toggle clocked by the four-phase request x: e (the two-phase request) toggles on x's rise, m takes
// ~e on x's fall.  Both in ONE LUT6_2 so x reaches both functions on the same pin (two LUTs would race: if e's new
// value reached m's LUT before x did, m would follow and e toggle twice).
//     e := x ? m : e          m := x ? m : ~e          (reset: e = 0, m = 1)
// The four-phase acknowledge rises once the toggle has been made (e == m, true only while x is high after the toggle)
// and captured (a0 == e, the merge's in0_ack), and falls with x:   in_ack = x & (e == m) & (a0 == e).
// When e toggles, (e == m) and (a0 == e) swap on the one pin e: the AND stays 0 (no glitch).
module bd_tp_x42 (input  wire rst,
                  input  wire in_req, output wire in_ack,
                  output wire out_req, input wire out_ack);
    wire m;
    // I0 x, I1 e (own O6), I2 m (own O5), I3 rst, I4 0, I5 1: O6 = rst ? 0 : x ? m : e; O5 = rst ? 1 : x ? m : ~e
    (* keep *) LUT6_2 #(.INIT(64'h00E400E4_FFB1FFB1)) ut (
        .I0(in_req), .I1(out_req), .I2(m), .I3(rst), .I4(1'b0), .I5(1'b1), .O6(out_req), .O5(m));
    // I0 x, I1 e, I2 m, I3 a0: x & (e == m) & (a0 == e)
    (* keep *) LUT4 #(.INIT(16'h8002)) uack (.I0(in_req), .I1(out_req), .I2(m), .I3(out_ack), .O(in_ack));
endmodule

`default_nettype wire
