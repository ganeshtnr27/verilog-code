`timescale 1ns/1ps
module nand_gate(input wire a, b, output wire y);
    assign y = ~(a & b);
endmodule
