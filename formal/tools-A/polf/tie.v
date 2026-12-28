// formal A124: iverilog specify-path tie rule (untrusted). Run: iverilog -gspecify -o t tie.v && vvp -n t
// Expect at 3000: a rises (the cause), b falls (dead, c = 0) in the same ps -> o rises at 3050 (b's 50 ps path),
// not 3100 (a's); at 7000 / 7001 (b one ps later) o rises at 7100: no reschedule.
`timescale 1ps/1ps
module g(input a, input b, input c, output o);
  assign o = a | (b & c);
  specify (a => o) = 100; (b => o) = 50; (c => o) = 50; endspecify
endmodule
module tb;
  reg a, b, c; wire o;
  g u(a, b, c, o);
  initial begin
    // case 1: a rises, b falls at the SAME instant (c = 1: b's fall alone would lower o; a's rise raises it)
    a = 0; b = 1; c = 1; #1000;
    // o is 1 here (b&c). make o 0 first: b=0
    b = 0; #1000;              // o = 0
    b = 1; c = 0; #1000;       // o stays 0 (c = 0)
    // now a: 0->1 and c: 0->0, b: 1->0 at the same instant: o rises because of a only
    a = 1; b = 0; #1000;
    $display("case1 (tie, b falls with a rising): see rise time above");
    a = 0; b = 1; c = 1; #1000; // o = 1
    b = 0; #1000;               // o falls
    // case 2: a rises at t0, b (dead: c=0... use c) changes 1 ps later
    c = 0; b = 1; #1000;
    a = 1; #1; b = 0; #1000;
    $finish;
  end
  always @(o) $display("%0t o=%b (a=%b b=%b c=%b)", $time, o, a, b, c);
  always @(a or b or c) $display("%0t   in a=%b b=%b c=%b", $time, a, b, c);
endmodule
