`timescale 1ns/1ps
module jk_latch(input wire en, rst, j, k, output reg q);
    
    // Hold the previous state while the gate is open (race-around-free).
    reg prior;
    always @* begin
        if(rst) prior <= 0;
        else if(!en) prior <= q;
    end
    always @* begin
        if(rst) q <= 0;
        else if(en) case({j,k}) 2'b00:q<=prior;2'b01:q<=0;2'b10:q<=1;2'b11:q<=~prior;endcase
    end
endmodule
