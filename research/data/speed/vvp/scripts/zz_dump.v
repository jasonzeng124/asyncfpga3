`timescale 1ps/1ps
// profiling only: dump every signal of tb_ps from +DUMP_FROM to +DUMP_TO (ps) into dump.vcd, then $finish
module zz_dump;
    time tf, tt;
    initial begin
        tf = 0; tt = 0;
        if ($value$plusargs("DUMP_FROM=%d", tf)) ;
        if ($value$plusargs("DUMP_TO=%d", tt)) ;
        if (tt > tf) begin
            #(tf);
            $dumpfile("dump.vcd"); $dumpvars(0, tb_ps);
            #(tt - tf);
            $dumpflush;
            $display("DUMP done %0t", $time);
            $finish;
        end
    end
endmodule
