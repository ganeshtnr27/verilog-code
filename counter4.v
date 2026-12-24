`timescale 1ns/1ps
module counter4(input wire clk,rst,en,up, output reg [3:0] q);
    always @(posedge clk) if(rst) q<=0; else if(en) q<=up ? q+1'b1 : q-1'b1;
endmodule
