`timescale 1ns/1ps
module decoder4to16(input wire [3:0] code, output wire [15:0] y);
    assign y = 16'b1 << code;
endmodule
