`timescale 1ps/1ps
// dump the top-level nets of tb_ps.dut (depth 1) from +DUMP_FROM to +DUMP_TO (ps), then $finish (gs_task.sh's vvp
// side of a net-trace window; the generator's helper used this module for its trace checks)
module zz_dump2;
    time tf, tt;
    initial begin
        tf = 0; tt = 0;
        if ($value$plusargs("DUMP_FROM=%d", tf)) ;
        if ($value$plusargs("DUMP_TO=%d", tt)) ;
        if (tt > tf) begin
            $dumpfile("dump2.vcd");
            #(tf);
            $dumpvars(1, tb_ps.dut);
            #(tt - tf);
            $dumpflush;
            $display("DUMP done %0t", $time);
            $finish;
        end
    end
endmodule
