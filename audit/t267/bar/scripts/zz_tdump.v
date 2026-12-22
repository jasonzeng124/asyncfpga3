`timescale 1ps/1ps
// zz_tdump: dump depth-1 nets of tb_ps.dut over [+TD_FROM, +TD_TO] ps (audit T267; written for this check)
module zz_tdump;
    reg [63:0] tf, tt;
    initial begin
        tf = 0; tt = 0;
        if ($value$plusargs("TD_FROM=%d", tf)) ;
        if ($value$plusargs("TD_TO=%d", tt)) ;
        if (tt > tf) begin
            $dumpfile("td.vcd");
            #(tf);
            $dumpvars(1, tb_ps.dut);
            #(tt - tf);
            $dumpflush;
            $display("TDUMP done %0t", $time);
            $finish;
        end
    end
endmodule
