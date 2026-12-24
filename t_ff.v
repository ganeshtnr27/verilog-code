`timescale 1ns/1ps
module t_ff(input wire clk, rst, t, output reg q);
    
    always @(posedge clk) begin
        if(rst) q <= 0;
        else if(t) q <= ~q;
    end
endmodule
