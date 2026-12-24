`timescale 1ps/1ps
// profiling only: every TICK_PS of simulated time, print the process's /proc/self/stat (utime = field 14, in clock ticks);
// +TICK_FROM=ps .. +TICK_TO=ps: +TICK_PS2 (finer) inside that window
module zz_tick;
    integer fd, r, tp, tp2; reg [8*1024-1:0] line; time tf, tt;
    initial begin
        tp = 10000; tp2 = 0; tf = 0; tt = 0;
        if ($value$plusargs("TICK_PS=%d", tp)) ;
        if ($value$plusargs("TICK_PS2=%d", tp2)) ;
        if ($value$plusargs("TICK_FROM=%d", tf)) ;
        if ($value$plusargs("TICK_TO=%d", tt)) ;
        forever begin
            fd = $fopen("/proc/self/stat", "r"); line = 0; r = $fgets(line, fd); $fclose(fd);
            $write("TICK %0t %0s", $time, line);
            $fflush;
            if (tp2 > 0 && $time >= tf && $time < tt) #(tp2); else #(tp);
        end
    end
endmodule
