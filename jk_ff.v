`timescale 1ns/1ps
module jk_ff(input wire clk, rst, j, k, output reg q);
    
    always @(posedge clk) begin
        if(rst) q <= 0;
        else case ({j,k}) 2'b01:q<=0; 2'b10:q<=1; 2'b11:q<=~q; default:q<=q; endcase
    end
endmodule
