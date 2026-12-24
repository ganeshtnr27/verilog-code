`timescale 1ns/1ps
module mux4to1(input wire [3:0] d, input wire [1:0] sel, output reg y);
    always @* begin
        if(sel==0) y=d[0];
        else if(sel==1) y=d[1];
        else if(sel==2) y=d[2];
        else y=d[3];
    end
endmodule
