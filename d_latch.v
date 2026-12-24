`timescale 1ns/1ps
module d_latch(input wire en, rst, d, output reg q);
    
    
    always @* begin
        if(rst) q <= 0;
        else if(en) q <= d;
    end
endmodule
