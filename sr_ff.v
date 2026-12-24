`timescale 1ns/1ps
module sr_ff(input wire clk, rst, s, r, output reg q, output wire invalid);
    assign invalid = s & r;
    always @(posedge clk) begin
        if(rst) q <= 0;
        else case ({s,r}) 2'b01:q<=0; 2'b10:q<=1; default:q<=q; endcase
    end
endmodule
