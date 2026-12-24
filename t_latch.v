`timescale 1ns/1ps
module t_latch(input wire en, rst, t, output reg q);
    
    // Hold the previous state while the gate is open (race-around-free).
    reg prior;
    always @* begin
        if(rst) prior <= 0;
        else if(!en) prior <= q;
    end
    always @* begin
        if(rst) q <= 0;
        else if(en) q <= prior ^ t;
    end
endmodule
